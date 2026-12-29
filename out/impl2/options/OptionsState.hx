package options;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OptionsState {
    // ---- 字段（成员表实证，6 个）----
    public var openSelectedSubstate:Dynamic;
    public var create:Dynamic;
    public var closeSubState:Dynamic;
    public var update:Dynamic;
    public var changeSelection:Dynamic;
    public var destroy:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO options.OptionsState.boot");
    }
    function changeSelection(change:Int = 0)
    	{
    		curSelected = FlxMath.wrap(curSelected + change, 0, options.length - 1);

    		for (num => item in grpOptions.members)
    		{
    			item.targetY = num - curSelected;
    			item.alpha = 0.6;
    			if (item.targetY == 0)
    			{
    				item.alpha = 1;
    				selectorLeft.x = item.x - 63;
    				selectorLeft.y = item.y;
    				selectorRight.x = item.x + item.width + 15;
    				selectorRight.y = item.y;
    			}
    		}
    		FlxG.sound.play(Paths.sound('scrollMenu'));
    	}
    override function closeSubState()
    	{
    		super.closeSubState();
    		ClientPrefs.saveSettings();
    		#if DISCORD_ALLOWED
    		DiscordClient.changePresence("Options Menu", null);
    		#end
    	}
    override function create()
    	{
    		#if DISCORD_ALLOWED
    		DiscordClient.changePresence("Options Menu", null);
    		#end

    		var bg:FlxSprite = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
    		bg.antialiasing = ClientPrefs.data.antialiasing;
    		bg.color = 0xFFea71fd;
    		bg.updateHitbox();

    		bg.screenCenter();
    		add(bg);

    		grpOptions = new FlxTypedGroup<Alphabet>();
    		add(grpOptions);

    		for (num => option in options)
    		{
    			var optionText:Alphabet = new Alphabet(0, 0, Language.getPhrase('options_$option', option), true);
    			optionText.screenCenter();
    			optionText.y += (92 * (num - (options.length / 2))) + 45;
    			grpOptions.add(optionText);
    		}

    		selectorLeft = new Alphabet(0, 0, '>', true);
    		add(selectorLeft);
    		selectorRight = new Alphabet(0, 0, '<', true);
    		add(selectorRight);

    		changeSelection();
    		ClientPrefs.saveSettings();

    		super.create();
    	}
    override function destroy()
    	{
    		ClientPrefs.loadPrefs();
    		super.destroy();
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO options.OptionsState.new");
    }
    function openSelectedSubstate(label:String) {
    		switch(label)
    		{
    			case 'Note Colors':
    				openSubState(new options.NotesColorSubState());
    			case 'Controls':
    				openSubState(new options.ControlsSubState());
    			case 'Graphics':
    				openSubState(new options.GraphicsSettingsSubState());
    			case 'Visuals':
    				openSubState(new options.VisualsSettingsSubState());
    			case 'Gameplay':
    				openSubState(new options.GameplaySettingsSubState());
    			case 'Adjust Delay and Combo':
    				MusicBeatState.switchState(new options.NoteOffsetState());
    			case 'Language':
    				openSubState(new options.LanguageSubState());
    		}
    	}
    override function update(elapsed:Float) {
    		super.update(elapsed);

    		if (controls.UI_UP_P)
    			changeSelection(-1);
    		if (controls.UI_DOWN_P)
    			changeSelection(1);

    		if (controls.BACK)
    		{
    			FlxG.sound.play(Paths.sound('cancelMenu'));
    			if(onPlayState)
    			{
    				StageData.loadDirectory(PlayState.SONG);
    				LoadingState.loadAndSwitchState(new PlayState());
    				FlxG.sound.music.volume = 0;
    			}
    			else MusicBeatState.switchState(new MainMenuState());
    		}
    		else if (controls.ACCEPT) openSelectedSubstate(options[curSelected]);
    	}
}
