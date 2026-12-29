package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class WeekData {
    // ---- 字段（成员表实证，7 个）----
    public var createWeekFile:Dynamic;
    public var reloadWeekFiles:Dynamic;
    public var addWeek:Dynamic;
    public var getWeekFile:Dynamic;
    public var getWeekFileName:Dynamic;
    public var getCurrentWeek:Dynamic;
    public var setDirectoryFromWeek:Dynamic;

    private static function addWeek(weekToCheck:String, path:String, directory:String, i:Int, originalLength:Int)
    	{
    		if(!weeksLoaded.exists(weekToCheck))
    		{
    			var week:WeekFile = getWeekFile(path);
    			if(week != null)
    			{
    				var weekFile:WeekData = new WeekData(week, weekToCheck);
    				if(i >= originalLength)
    				{
    					#if MODS_ALLOWED
    					weekFile.folder = directory.substring(Paths.mods().length, directory.length-1);
    					#end
    				}
    				if((PlayState.isStoryMode && !weekFile.hideStoryMode) || (!PlayState.isStoryMode && !weekFile.hideFreeplay))
    				{
    					weeksLoaded.set(weekToCheck, weekFile);
    					weeksList.push(weekToCheck);
    				}
    			}
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.WeekData.boot");
    }
    public static function createWeekFile():WeekFile {
    		var weekFile:WeekFile = {
    			songs: [["Bopeebo", "face", [146, 113, 253]], ["Fresh", "face", [146, 113, 253]], ["Dad Battle", "face", [146, 113, 253]]],
    			#if BASE_GAME_FILES
    			weekCharacters: ['dad', 'bf', 'gf'],
    			#else
    			weekCharacters: ['bf', 'bf', 'gf'],
    			#end
    			weekBackground: 'stage',
    			weekBefore: 'tutorial',
    			storyName: 'Your New Week',
    			weekName: 'Custom Week',
    			startUnlocked: true,
    			hiddenUntilUnlocked: false,
    			hideStoryMode: false,
    			hideFreeplay: false,
    			difficulties: ''
    		};
    		return weekFile;
    	}
    public static function getCurrentWeek():WeekData {
    		return weeksLoaded.get(weeksList[PlayState.storyWeek]);
    	}
    private static function getWeekFile(path:String):WeekFile {
    		var rawJson:String = null;
    		#if MODS_ALLOWED
    		if(FileSystem.exists(path)) {
    			rawJson = File.getContent(path);
    		}
    		#else
    		if(OpenFlAssets.exists(path)) {
    			rawJson = Assets.getText(path);
    		}
    		#end

    		if(rawJson != null && rawJson.length > 0) {
    			return cast tjson.TJSON.parse(rawJson);
    		}
    		return null;
    	}
    public static function getWeekFileName():String {
    		return weeksList[PlayState.storyWeek];
    	}
    public function new(weekFile:WeekFile, fileName:String) {
    		// here ya go - MiguelItsOut
    		for (field in Reflect.fields(weekFile))
    			if(Reflect.fields(this).contains(field)) // Reflect.hasField() won't fucking work :/
    				Reflect.setProperty(this, field, Reflect.getProperty(weekFile, field));

    		this.fileName = fileName;
    	}
    public static function reloadWeekFiles(isStoryMode:Null<Bool> = false)
    	{
    		weeksList = [];
    		weeksLoaded.clear();
    		#if MODS_ALLOWED
    		var directories:Array<String> = [Paths.mods(), Paths.getSharedPath()];
    		var originalLength:Int = directories.length;

    		for (mod in Mods.parseList().enabled)
    			directories.push(Paths.mods(mod + '/'));
    		#else
    		var directories:Array<String> = [Paths.getSharedPath()];
    		var originalLength:Int = directories.length;
    		#end

    		var sexList:Array<String> = CoolUtil.coolTextFile(Paths.getSharedPath('weeks/weekList.txt'));
    		for (i in 0...sexList.length) {
    			for (j in 0...directories.length) {
    				var fileToCheck:String = directories[j] + 'weeks/' + sexList[i] + '.json';
    				if(!weeksLoaded.exists(sexList[i])) {
    					var week:WeekFile = getWeekFile(fileToCheck);
    					if(week != null) {
    						var weekFile:WeekData = new WeekData(week, sexList[i]);

    						#if MODS_ALLOWED
    						if(j >= originalLength) {
    							weekFile.folder = directories[j].substring(Paths.mods().length, directories[j].length-1);
    						}
    						#end

    						if(weekFile != null && (isStoryMode == null || (isStoryMode && !weekFile.hideStoryMode) || (!isStoryMode && !weekFile.hideFreeplay))) {
    							weeksLoaded.set(sexList[i], weekFile);
    							weeksList.push(sexList[i]);
    						}
    					}
    				}
    			}
    		}

    		#if MODS_ALLOWED
    		for (i in 0...directories.length) {
    			var directory:String = directories[i] + 'weeks/';
    			if(FileSystem.exists(directory)) {
    				var listOfWeeks:Array<String> = CoolUtil.coolTextFile(directory + 'weekList.txt');
    				for (daWeek in listOfWeeks)
    				{
    					var path:String = directory + daWeek + '.json';
    					if(FileSystem.exists(path))
    					{
    						addWeek(daWeek, path, directories[i], i, originalLength);
    					}
    				}

    				for (file in FileSystem.readDirectory(directory))
    				{
    					var path = haxe.io.Path.join([directory, file]);
    					if (!FileSystem.isDirectory(path) && file.endsWith('.json'))
    					{
    						addWeek(file.substr(0, file.length - 5), path, directories[i], i, originalLength);
    					}
    				}
    			}
    		}
    		#end
    	}
    public static function setDirectoryFromWeek(?data:WeekData = null) {
    		Mods.currentModDirectory = '';
    		if(data != null && data.folder != null && data.folder.length > 0) {
    			Mods.currentModDirectory = data.folder;
    		}
    	}
}
