package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BaseStage {
    // ---- 字段（成员表实证，66 个）----
    public var create:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var dad:Dynamic;
    public var boyfriend:Dynamic;
    public var gf:Dynamic;
    public var gf:Dynamic;
    public var gfGroup:Dynamic;
    public var dad:Dynamic;
    public var dadGroup:Dynamic;
    public var boyfriend:Dynamic;
    public var boyfriendGroup:Dynamic;
    public var create:Dynamic;
    public var createPost:Dynamic;
    public var countdownTick:Dynamic;
    public var startSong:Dynamic;
    public var beatHit:Dynamic;
    public var stepHit:Dynamic;
    public var sectionHit:Dynamic;
    public var closeSubState:Dynamic;
    public var openSubState:Dynamic;
    public var eventCalled:Dynamic;
    public var eventPushed:Dynamic;
    public var eventPushedUnique:Dynamic;
    public var goodNoteHit:Dynamic;
    public var opponentNoteHit:Dynamic;
    public var noteMiss:Dynamic;
    public var noteMissPress:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var insert:Dynamic;
    public var addBehindGF:Dynamic;
    public var addBehindBF:Dynamic;
    public var addBehindDad:Dynamic;
    public var setDefaultGF:Dynamic;
    public var getStageObject:Dynamic;
    public var setStartCallback:Dynamic;
    public var setEndCallback:Dynamic;
    public var startCountdown:Dynamic;
    public var endSong:Dynamic;
    public var moveCameraSection:Dynamic;
    public var moveCamera:Dynamic;
    public var get_paused:Dynamic;
    public var get_songName:Dynamic;
    public var get_isStoryMode:Dynamic;
    public var get_seenCutscene:Dynamic;
    public var get_inCutscene:Dynamic;
    public var set_inCutscene:Dynamic;
    public var get_canPause:Dynamic;
    public var set_canPause:Dynamic;
    public var get_members:Dynamic;
    public var get_game:Dynamic;
    public var get_onPlayState:Dynamic;
    public var get_boyfriend:Dynamic;
    public var get_dad:Dynamic;
    public var get_gf:Dynamic;
    public var get_boyfriendGroup:Dynamic;
    public var get_dadGroup:Dynamic;
    public var get_gfGroup:Dynamic;
    public var get_unspawnNotes:Dynamic;
    public var get_camGame:Dynamic;
    public var get_camHUD:Dynamic;
    public var get_camOther:Dynamic;
    public var get_defaultCamZoom:Dynamic;
    public var set_defaultCamZoom:Dynamic;
    public var get_camFollow:Dynamic;

    function add(object:FlxBasic) return FlxG.state.add(object);
    	function remove(object:FlxBasic, splice:Bool = false) return FlxG.state.remove(object, splice);
    	function insert(position:Int, object:FlxBasic) return FlxG.state.insert(position, object);

    	public function addBehindGF(obj:FlxBasic) return insert(members.indexOf(game.gfGroup), obj);
    	public function addBehindBF(obj:FlxBasic) return insert(members.indexOf(game.boyfriendGroup), obj);
    	public function addBehindDad(obj:FlxBasic) return insert(members.indexOf(game.dadGroup), obj);
    	public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    public function addBehindBF(obj:FlxBasic) return insert(members.indexOf(game.boyfriendGroup), obj);
    	public function addBehindDad(obj:FlxBasic) return insert(members.indexOf(game.dadGroup), obj);
    	public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    public function addBehindDad(obj:FlxBasic) return insert(members.indexOf(game.dadGroup), obj);
    	public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    public function addBehindGF(obj:FlxBasic) return insert(members.indexOf(game.gfGroup), obj);
    	public function addBehindBF(obj:FlxBasic) return insert(members.indexOf(game.boyfriendGroup), obj);
    	public function addBehindDad(obj:FlxBasic) return insert(members.indexOf(game.dadGroup), obj);
    	public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    public function beatHit():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.beatHit");
    }
    public function closeSubState():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.closeSubState");
    }
    public function countdownTick():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.countdownTick");
    }
    public function create():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.create");
    }
    public function createPost():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.createPost");
    }
    function endSong() if(onPlayState)return PlayState.instance.endSong(); else return false;
    	function moveCameraSection() if(onPlayState) PlayState.instance.moveCameraSection();
    	function moveCamera(isDad:Bool) if(onPlayState) PlayState.instance.moveCamera(isDad);
    	inline private function get_paused() return game.paused;
    	inline private function get_songName() return game.songName;
    	inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    public function eventCalled(eventName:String, value1:String, value2:String, flValue1:Null<Float>, flValue2:Null<Float>, strumTime:Float) {}
    public function eventPushed():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.eventPushed");
    }
    public function eventPushedUnique():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.eventPushedUnique");
    }
    public function getStageObject(name:String) //Objects can only be accessed *after* create(), use createPost() if you want to mess with them on init
    		return game.variables.get(name);

    	//start/end callback functions
    	public function setStartCallback(myfn:Void->Void)
    	{
    		if(!onPlayState) return;
    		PlayState.instance.startCallback = myfn;
    	}
    inline private function get_boyfriend():Character return game.boyfriend;
    	inline private function get_dad():Character return game.dad;
    	inline private function get_gf():Character return game.gf;

    	inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    public function get_camFollow():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.get_camFollow");
    }
    inline private function get_camGame():FlxCamera return game.camGame;
    	inline private function get_camHUD():FlxCamera return game.camHUD;
    	inline private function get_camOther():FlxCamera return game.camOther;

    	inline private function get_defaultCamZoom():Float return game.defaultCamZoom;
    	inline private function set_defaultCamZoom(value:Float):Float
    	{
    		game.defaultCamZoom = value;
    		return game.defaultCamZoom;
    	}
    inline private function get_camHUD():FlxCamera return game.camHUD;
    	inline private function get_camOther():FlxCamera return game.camOther;

    	inline private function get_defaultCamZoom():Float return game.defaultCamZoom;
    	inline private function set_defaultCamZoom(value:Float):Float
    	{
    		game.defaultCamZoom = value;
    		return game.defaultCamZoom;
    	}
    inline private function get_camOther():FlxCamera return game.camOther;

    	inline private function get_defaultCamZoom():Float return game.defaultCamZoom;
    	inline private function set_defaultCamZoom(value:Float):Float
    	{
    		game.defaultCamZoom = value;
    		return game.defaultCamZoom;
    	}
    inline private function get_canPause() return game.canPause;
    	inline private function set_canPause(value:Bool)
    	{
    		game.canPause = value;
    		return value;
    	}
    inline private function get_dad():Character return game.dad;
    	inline private function get_gf():Character return game.gf;

    	inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_defaultCamZoom():Float return game.defaultCamZoom;
    	inline private function set_defaultCamZoom(value:Float):Float
    	{
    		game.defaultCamZoom = value;
    		return game.defaultCamZoom;
    	}
    inline private function get_game() return cast FlxG.state;
    	inline private function get_onPlayState() return (Std.isOfType(FlxG.state, states.PlayState));

    	inline private function get_boyfriend():Character return game.boyfriend;
    	inline private function get_dad():Character return game.dad;
    	inline private function get_gf():Character return game.gf;

    	inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_gf():Character return game.gf;

    	inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    inline private function get_members() return game.members;

    	inline private function get_game() return cast FlxG.state;
    	inline private function get_onPlayState() return (Std.isOfType(FlxG.state, states.PlayState));

    	inline private function get_boyfriend():Character return game.boyfriend;
    	inline private function get_dad():Character return game.dad;
    	inline private function get_gf():Character return game.gf;

    	inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_onPlayState() return (Std.isOfType(FlxG.state, states.PlayState));

    	inline private function get_boyfriend():Character return game.boyfriend;
    	inline private function get_dad():Character return game.dad;
    	inline private function get_gf():Character return game.gf;

    	inline private function get_boyfriendGroup():FlxSpriteGroup return game.boyfriendGroup;
    	inline private function get_dadGroup():FlxSpriteGroup return game.dadGroup;
    	inline private function get_gfGroup():FlxSpriteGroup return game.gfGroup;

    	inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    inline private function get_paused() return game.paused;
    	inline private function get_songName() return game.songName;
    	inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    inline private function get_songName() return game.songName;
    	inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    inline private function get_unspawnNotes():Array<Note>
    	{
    		return cast game.unspawnNotes;
    	}
    public function goodNoteHit():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.goodNoteHit");
    }
    function insert(position:Int, object:FlxBasic) return FlxG.state.insert(position, object);

    	public function addBehindGF(obj:FlxBasic) return insert(members.indexOf(game.gfGroup), obj);
    	public function addBehindBF(obj:FlxBasic) return insert(members.indexOf(game.boyfriendGroup), obj);
    	public function addBehindDad(obj:FlxBasic) return insert(members.indexOf(game.dadGroup), obj);
    	public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    function moveCamera(isDad:Bool) if(onPlayState) PlayState.instance.moveCamera(isDad);
    	inline private function get_paused() return game.paused;
    	inline private function get_songName() return game.songName;
    	inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    function moveCameraSection() if(onPlayState) PlayState.instance.moveCameraSection();
    	function moveCamera(isDad:Bool) if(onPlayState) PlayState.instance.moveCamera(isDad);
    	inline private function get_paused() return game.paused;
    	inline private function get_songName() return game.songName;
    	inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    public function new()
    	{
    		if(game == null)
    		{
    			FlxG.log.error('Invalid state for the stage added!');
    			destroy();
    		}
    		else 
    		{
    			game.stages.push(this);
    			super();
    			create();
    		}
    	}
    public function noteMiss():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.noteMiss");
    }
    public function noteMissPress():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.noteMissPress");
    }
    public function openSubState():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.openSubState");
    }
    public function opponentNoteHit():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.opponentNoteHit");
    }
    function remove(object:FlxBasic, splice:Bool = false) return FlxG.state.remove(object, splice);
    	function insert(position:Int, object:FlxBasic) return FlxG.state.insert(position, object);

    	public function addBehindGF(obj:FlxBasic) return insert(members.indexOf(game.gfGroup), obj);
    	public function addBehindBF(obj:FlxBasic) return insert(members.indexOf(game.boyfriendGroup), obj);
    	public function addBehindDad(obj:FlxBasic) return insert(members.indexOf(game.dadGroup), obj);
    	public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    public function sectionHit():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.sectionHit");
    }
    public function setDefaultGF(name:String) //Fix for the Chart Editor on Base Game stages
    	{
    		var gfVersion:String = PlayState.SONG.gfVersion;
    		if(gfVersion == null || gfVersion.length < 1)
    		{
    			gfVersion = name;
    			PlayState.SONG.gfVersion = gfVersion;
    		}
    	}
    public function setEndCallback(myfn:Void->Void)
    	{
    		if(!onPlayState) return;
    		PlayState.instance.endCallback = myfn;
    	}
    public function setStartCallback(myfn:Void->Void)
    	{
    		if(!onPlayState) return;
    		PlayState.instance.startCallback = myfn;
    	}
    inline private function set_canPause(value:Bool)
    	{
    		game.canPause = value;
    		return value;
    	}
    inline private function set_defaultCamZoom(value:Float):Float
    	{
    		game.defaultCamZoom = value;
    		return game.defaultCamZoom;
    	}
    inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    function startCountdown() if(onPlayState) return PlayState.instance.startCountdown(); else return false;
    	function endSong() if(onPlayState)return PlayState.instance.endSong(); else return false;
    	function moveCameraSection() if(onPlayState) PlayState.instance.moveCameraSection();
    	function moveCamera(isDad:Bool) if(onPlayState) PlayState.instance.moveCamera(isDad);
    	inline private function get_paused() return game.paused;
    	inline private function get_songName() return game.songName;
    	inline private function get_isStoryMode() return PlayState.isStoryMode;
    	inline private function get_seenCutscene() return PlayState.seenCutscene;
    	inline private function get_inCutscene() return game.inCutscene;
    	inline private function set_inCutscene(value:Bool)
    	{
    		game.inCutscene = value;
    		return value;
    	}
    public function startSong():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.startSong");
    }
    public function stepHit():Dynamic {
        throw new haxe.Exception("TODO backend.BaseStage.stepHit");
    }
}
