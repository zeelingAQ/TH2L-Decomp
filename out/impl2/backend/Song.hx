package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Song {
    // ---- 字段（成员表实证，4 个）----
    public var convert:Dynamic;
    public var loadFromJson:Dynamic;
    public var getChart:Dynamic;
    public var parseJSON:Dynamic;

    public static function convert(songJson:Dynamic) // Convert old charts to psych_v1 format
    	{
    		if(songJson.gfVersion == null)
    		{
    			songJson.gfVersion = songJson.player3;
    			if(Reflect.hasField(songJson, 'player3')) Reflect.deleteField(songJson, 'player3');
    		}

    		if(songJson.events == null)
    		{
    			songJson.events = [];
    			for (secNum in 0...songJson.notes.length)
    			{
    				var sec:SwagSection = songJson.notes[secNum];

    				var i:Int = 0;
    				var notes:Array<Dynamic> = sec.sectionNotes;
    				var len:Int = notes.length;
    				while(i < len)
    				{
    					var note:Array<Dynamic> = notes[i];
    					if(note[1] < 0)
    					{
    						songJson.events.push([note[0], [[note[2], note[3], note[4]]]]);
    						notes.remove(note);
    						len = notes.length;
    					}
    					else i++;
    				}
    			}
    		}

    		var sectionsData:Array<SwagSection> = songJson.notes;
    		if(sectionsData == null) return;

    		for (section in sectionsData)
    		{
    			var beats:Null<Float> = cast section.sectionBeats;
    			if (beats == null || Math.isNaN(beats))
    			{
    				section.sectionBeats = 4;
    				if(Reflect.hasField(section, 'lengthInSteps')) Reflect.deleteField(section, 'lengthInSteps');
    			}

    			for (note in section.sectionNotes)
    			{
    				var gottaHitNote:Bool = (note[1] < 4) ? section.mustHitSection : !section.mustHitSection;
    				note[1] = (note[1] % 4) + (gottaHitNote ? 0 : 4);

    				if(!Std.isOfType(note[3], String))
    					note[3] = Note.defaultNoteTypes[note[3]]; //compatibility with Week 7 and 0.1-0.3 psych charts
    			}
    		}
    	}
    public static function getChart(jsonInput:String, ?folder:String):SwagSong
    	{
    		if(folder == null) folder = jsonInput;
    		var rawData:String = null;

    		var formattedFolder:String = Paths.formatToSongPath(folder);
    		var formattedSong:String = Paths.formatToSongPath(jsonInput);
    		_lastPath = Paths.json('$formattedFolder/$formattedSong');

    		#if MODS_ALLOWED
    		if(FileSystem.exists(_lastPath))
    			rawData = File.getContent(_lastPath);
    		else
    		#end
    			rawData = Assets.getText(_lastPath);

    		return rawData != null ? parseJSON(rawData, jsonInput) : null;
    	}
    public static function loadFromJson(jsonInput:String, ?folder:String):SwagSong
    	{
    		if(folder == null) folder = jsonInput;
    		PlayState.SONG = getChart(jsonInput, folder);
    		loadedSongName = folder;
    		chartPath = _lastPath;
    		#if windows
    		// prevent any saving errors by fixing the path on Windows (being the only OS to ever use backslashes instead of forward slashes for paths)
    		chartPath = chartPath.replace('/', '\\');
    		#end
    		StageData.loadDirectory(PlayState.SONG);
    		return PlayState.SONG;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO backend.Song.new");
    }
    public static function parseJSON(rawData:String, ?nameForError:String = null, ?convertTo:String = 'psych_v1'):SwagSong
    	{
    		var songJson:SwagSong = cast Json.parse(rawData);
    		if(Reflect.hasField(songJson, 'song'))
    		{
    			var subSong:SwagSong = Reflect.field(songJson, 'song');
    			if(subSong != null && Type.typeof(subSong) == TObject)
    				songJson = subSong;
    		}

    		if(convertTo != null && convertTo.length > 0)
    		{
    			var fmt:String = songJson.format;
    			if(fmt == null) fmt = songJson.format = 'unknown';

    			switch(convertTo)
    			{
    				case 'psych_v1':
    					if(!fmt.startsWith('psych_v1')) //Convert to Psych 1.0 format
    					{
    						trace('converting chart $nameForError with format $fmt to psych_v1 format...');
    						songJson.format = 'psych_v1_convert';
    						convert(songJson);
    					}
    			}
    		}
    		return songJson;
    	}
}
