package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ClientPrefs {
    // ---- 字段（成员表实证，8 个）----
    public var resetKeys:Dynamic;
    public var clearInvalidKeys:Dynamic;
    public var loadDefaultKeys:Dynamic;
    public var saveSettings:Dynamic;
    public var loadPrefs:Dynamic;
    public var getGameplaySetting:Dynamic;
    public var reloadVolumeKeys:Dynamic;
    public var toggleVolumeKeys:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ClientPrefs.boot");
    }
    public static function clearInvalidKeys(key:String)
    	{
    		var keyBind:Array<FlxKey> = keyBinds.get(key);
    		var gamepadBind:Array<FlxGamepadInputID> = gamepadBinds.get(key);
    		while(keyBind != null && keyBind.contains(NONE)) keyBind.remove(NONE);
    		while(gamepadBind != null && gamepadBind.contains(NONE)) gamepadBind.remove(NONE);
    	}
    inline public static function getGameplaySetting(name:String, defaultValue:Dynamic = null, ?customDefaultValue:Bool = false):Dynamic
    	{
    		if(!customDefaultValue) defaultValue = defaultData.gameplaySettings.get(name);
    		return /*PlayState.isStoryMode ? defaultValue : */ (data.gameplaySettings.exists(name) ? data.gameplaySettings.get(name) : defaultValue);
    	}
    public static function loadDefaultKeys()
    	{
    		defaultKeys = keyBinds.copy();
    		defaultButtons = gamepadBinds.copy();
    	}
    public static function loadPrefs() {
    		#if ACHIEVEMENTS_ALLOWED Achievements.load(); #end

    		for (key in Reflect.fields(data))
    			if (key != 'gameplaySettings' && Reflect.hasField(FlxG.save.data, key))
    				Reflect.setField(data, key, Reflect.field(FlxG.save.data, key));

    		if(Main.fpsVar != null)
    			Main.fpsVar.visible = data.showFPS;

    		#if (!html5 && !switch)
    		FlxG.autoPause = ClientPrefs.data.autoPause;

    		if(FlxG.save.data.framerate == null) {
    			final refreshRate:Int = FlxG.stage.application.window.displayMode.refreshRate;
    			data.framerate = Std.int(FlxMath.bound(refreshRate, 60, 240));
    		}
    		#end

    		if(data.framerate > FlxG.drawFramerate)
    		{
    			FlxG.updateFramerate = data.framerate;
    			FlxG.drawFramerate = data.framerate;
    		}
    		else
    		{
    			FlxG.drawFramerate = data.framerate;
    			FlxG.updateFramerate = data.framerate;
    		}

    		if(FlxG.save.data.gameplaySettings != null)
    		{
    			var savedMap:Map<String, Dynamic> = FlxG.save.data.gameplaySettings;
    			for (name => value in savedMap)
    				data.gameplaySettings.set(name, value);
    		}

    		// flixel automatically saves your volume!
    		if(FlxG.save.data.volume != null)
    			FlxG.sound.volume = FlxG.save.data.volume;
    		if (FlxG.save.data.mute != null)
    			FlxG.sound.muted = FlxG.save.data.mute;

    		#if DISCORD_ALLOWED DiscordClient.check(); #end

    		// controls on a separate save file
    		var save:FlxSave = new FlxSave();
    		save.bind('controls_v3', CoolUtil.getSavePath());
    		if(save != null)
    		{
    			if(save.data.keyboard != null)
    			{
    				var loadedControls:Map<String, Array<FlxKey>> = save.data.keyboard;
    				for (control => keys in loadedControls)
    					if(keyBinds.exists(control)) keyBinds.set(control, keys);
    			}
    			if(save.data.gamepad != null)
    			{
    				var loadedControls:Map<String, Array<FlxGamepadInputID>> = save.data.gamepad;
    				for (control => keys in loadedControls)
    					if(gamepadBinds.exists(control)) gamepadBinds.set(control, keys);
    			}
    			reloadVolumeKeys();
    		}
    	}
    public static function reloadVolumeKeys()
    	{
    		TitleState.muteKeys = keyBinds.get('volume_mute').copy();
    		TitleState.volumeDownKeys = keyBinds.get('volume_down').copy();
    		TitleState.volumeUpKeys = keyBinds.get('volume_up').copy();
    		toggleVolumeKeys(true);
    	}
    public static function resetKeys(controller:Null<Bool> = null) //Null = both, False = Keyboard, True = Controller
    	{
    		if(controller != true)
    			for (key in keyBinds.keys())
    				if(defaultKeys.exists(key))
    					keyBinds.set(key, defaultKeys.get(key).copy());

    		if(controller != false)
    			for (button in gamepadBinds.keys())
    				if(defaultButtons.exists(button))
    					gamepadBinds.set(button, defaultButtons.get(button).copy());
    	}
    public static function saveSettings() {
    		for (key in Reflect.fields(data))
    			Reflect.setField(FlxG.save.data, key, Reflect.field(data, key));

    		#if ACHIEVEMENTS_ALLOWED Achievements.save(); #end
    		FlxG.save.flush();

    		//Placing this in a separate save so that it can be manually deleted without removing your Score and stuff
    		var save:FlxSave = new FlxSave();
    		save.bind('controls_v3', CoolUtil.getSavePath());
    		save.data.keyboard = keyBinds;
    		save.data.gamepad = gamepadBinds;
    		save.flush();
    		FlxG.log.add("Settings saved!");
    	}
    public static function toggleVolumeKeys(?turnOn:Bool = true)
    	{
    		final emptyArray = [];
    		FlxG.sound.muteKeys = turnOn ? TitleState.muteKeys : emptyArray;
    		FlxG.sound.volumeDownKeys = turnOn ? TitleState.volumeDownKeys : emptyArray;
    		FlxG.sound.volumeUpKeys = turnOn ? TitleState.volumeUpKeys : emptyArray;
    	}
}
