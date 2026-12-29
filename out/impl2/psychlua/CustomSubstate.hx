package psychlua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CustomSubstate {
    // ---- 字段（成员表实证，4 个）----
    public var implement:Dynamic;
    public var openCustomSubstate:Dynamic;
    public var closeCustomSubstate:Dynamic;
    public var insertToCustomSubstate:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO psychlua.CustomSubstate.boot");
    }
    public static function closeCustomSubstate()
    	{
    		if(instance != null)
    		{
    			PlayState.instance.closeSubState();
    			return true;
    		}
    		return false;
    	}
    override function create()
    	{
    		instance = this;
    		PlayState.instance.setOnHScript('customSubstate', instance);


    		PlayState.instance.callOnScripts('onCustomSubstateCreate', [name]);
    		super.create();
    		PlayState.instance.callOnScripts('onCustomSubstateCreatePost', [name]);
    	}
    override function destroy()
    	{
    		PlayState.instance.callOnScripts('onCustomSubstateDestroy', [name]);
    		instance = null;
    		name = 'unnamed';

    		PlayState.instance.setOnHScript('customSubstate', null);
    		PlayState.instance.setOnHScript('customSubstateName', name);
    		super.destroy();
    	}
    public static function implement(funk:FunkinLua)
    	{
    		var lua = funk.lua;
    		Lua_helper.add_callback(lua, "openCustomSubstate", openCustomSubstate);
    		Lua_helper.add_callback(lua, "closeCustomSubstate", closeCustomSubstate);
    		Lua_helper.add_callback(lua, "insertToCustomSubstate", insertToCustomSubstate);
    	}
    public static function insertToCustomSubstate(tag:String, ?pos:Int = -1)
    	{
    		if(instance != null)
    		{
    			var tagObject:FlxObject = cast (MusicBeatState.getVariables().get(tag), FlxObject);

    			if(tagObject != null)
    			{
    				if(pos < 0) instance.add(tagObject);
    				else instance.insert(pos, tagObject);
    				return true;
    			}
    		}
    		return false;
    	}
    public function new(name:String)
    	{
    		CustomSubstate.name = name;
    		PlayState.instance.setOnHScript('customSubstateName', name);
    		super();
    		cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];
    	}
    public static function openCustomSubstate(name:String, ?pauseGame:Bool = false)
    	{
    		if(pauseGame)
    		{
    			FlxG.camera.followLerp = 0;
    			PlayState.instance.persistentUpdate = false;
    			PlayState.instance.persistentDraw = true;
    			PlayState.instance.paused = true;
    			if(FlxG.sound.music != null) {
    				FlxG.sound.music.pause();
    				PlayState.instance.vocals.pause();
    			}
    		}
    		PlayState.instance.openSubState(new CustomSubstate(name));
    	}
    override function update(elapsed:Float)
    	{
    		PlayState.instance.callOnScripts('onCustomSubstateUpdate', [name, elapsed]);
    		super.update(elapsed);
    		PlayState.instance.callOnScripts('onCustomSubstateUpdatePost', [name, elapsed]);
    	}
}
