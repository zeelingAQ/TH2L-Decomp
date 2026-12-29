package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class WeekEditorState {
    // ---- 字段（成员表实证，18 个）----
    public var create:Dynamic;
    public var addEditorBox:Dynamic;
    public var addWeekUI:Dynamic;
    public var addOtherUI:Dynamic;
    public var reloadAllShit:Dynamic;
    public var updateText:Dynamic;
    public var reloadBG:Dynamic;
    public var reloadWeekThing:Dynamic;
    public var update:Dynamic;
    public var recalculateStuffPosition:Dynamic;
    public var loadWeek:Dynamic;
    public var onLoadComplete:Dynamic;
    public var onLoadCancel:Dynamic;
    public var onLoadError:Dynamic;
    public var saveWeek:Dynamic;
    public var onSaveComplete:Dynamic;
    public var onSaveCancel:Dynamic;
    public var onSaveError:Dynamic;

    function addEditorBox() {
    		UI_box = new PsychUIBox(FlxG.width, FlxG.height, 250, 375, ['Other', 'Week']);
    		UI_box.x -= UI_box.width;
    		UI_box.y -= UI_box.height;
    		UI_box.scrollFactor.set();
    		add(UI_box);
    		addOtherUI();
    		addWeekUI();

    		UI_box.selectedName = 'Week';
    		add(UI_box);

    		var loadWeekButton:PsychUIButton = new PsychUIButton(0, 650, "Load Week", function() loadWeek());
    		loadWeekButton.screenCenter(X);
    		loadWeekButton.x -= 120;
    		add(loadWeekButton);

    		var freeplayButton:PsychUIButton = new PsychUIButton(0, 650, "Freeplay", function() MusicBeatState.switchState(new WeekEditorFreeplayState(weekFile)));
    		freeplayButton.screenCenter(X);
    		add(freeplayButton);

    		var saveWeekButton:PsychUIButton = new PsychUIButton(0, 650, "Save Week", function() saveWeek(weekFile));
    		saveWeekButton.screenCenter(X);
    		saveWeekButton.x += 120;
    		add(saveWeekButton);
    	}
    function addOtherUI() {
    		var tab_group = UI_box.getTab('Other').menu;

    		lockedCheckbox = new PsychUICheckBox(10, 30, "Week starts Locked", 100);
    		lockedCheckbox.onClick = function()
    		{
    			weekFile.startUnlocked = !lockedCheckbox.checked;
    			lock.visible = lockedCheckbox.checked;
    			hiddenUntilUnlockCheckbox.alpha = 0.4 + 0.6 * (lockedCheckbox.checked ? 1 : 0);
    			unsavedProgress = true;
    		};

    		hiddenUntilUnlockCheckbox = new PsychUICheckBox(10, lockedCheckbox.y + 25, "Hidden until Unlocked", 110);
    		hiddenUntilUnlockCheckbox.onClick = function()
    		{
    			weekFile.hiddenUntilUnlocked = hiddenUntilUnlockCheckbox.checked;
    			unsavedProgress = true;
    		};
    		hiddenUntilUnlockCheckbox.alpha = 0.4;

    		weekBeforeInputText = new PsychUIInputText(10, hiddenUntilUnlockCheckbox.y + 55, 100, '', 8);
    		difficultiesInputText = new PsychUIInputText(10, weekBeforeInputText.y + 60, 200, '', 8);

    		tab_group.add(new FlxText(weekBeforeInputText.x, weekBeforeInputText.y - 28, 0, 'Week File name of the Week you have\nto finish for Unlocking:'));
    		tab_group.add(new FlxText(difficultiesInputText.x, difficultiesInputText.y - 20, 0, 'Difficulties:'));
    		tab_group.add(new FlxText(difficultiesInputText.x, difficultiesInputText.y + 20, 0, 'Default difficulties are "Easy, Normal, Hard"\nwithout quotes.'));
    		tab_group.add(weekBeforeInputText);
    		tab_group.add(difficultiesInputText);
    		tab_group.add(hiddenUntilUnlockCheckbox);
    		tab_group.add(lockedCheckbox);
    	}
    function addWeekUI() {
    		var tab_group = UI_box.getTab('Week').menu;

    		songsInputText = new PsychUIInputText(10, 30, 200, '', 8);

    		opponentInputText = new PsychUIInputText(10, songsInputText.y + 40, 70, '', 8);
    		boyfriendInputText = new PsychUIInputText(opponentInputText.x + 75, opponentInputText.y, 70, '', 8);
    		girlfriendInputText = new PsychUIInputText(boyfriendInputText.x + 75, opponentInputText.y, 70, '', 8);

    		backgroundInputText = new PsychUIInputText(10, opponentInputText.y + 40, 120, '', 8);
    		displayNameInputText = new PsychUIInputText(10, backgroundInputText.y + 60, 200, '', 8);
    		weekNameInputText = new PsychUIInputText(10, displayNameInputText.y + 60, 150, '', 8);
    		weekFileInputText = new PsychUIInputText(10, weekNameInputText.y + 40, 100, '', 8);
    		reloadWeekThing();

    		hideCheckbox = new PsychUICheckBox(10, weekFileInputText.y + 40, "Hide Week from Story Mode?", 100);
    		hideCheckbox.onClick = function()
    		{
    			weekFile.hideStoryMode = hideCheckbox.checked;
    			unsavedProgress = true;
    		};

    		tab_group.add(new FlxText(songsInputText.x, songsInputText.y - 18, 0, 'Songs:'));
    		tab_group.add(new FlxText(opponentInputText.x, opponentInputText.y - 18, 0, 'Characters:'));
    		tab_group.add(new FlxText(backgroundInputText.x, backgroundInputText.y - 18, 0, 'Background Asset:'));
    		tab_group.add(new FlxText(displayNameInputText.x, displayNameInputText.y - 18, 0, 'Display Name:'));
    		tab_group.add(new FlxText(weekNameInputText.x, weekNameInputText.y - 18, 0, 'Week Name (for Reset Score Menu):'));
    		tab_group.add(new FlxText(weekFileInputText.x, weekFileInputText.y - 18, 0, 'Week File:'));

    		tab_group.add(songsInputText);
    		tab_group.add(opponentInputText);
    		tab_group.add(boyfriendInputText);
    		tab_group.add(girlfriendInputText);
    		tab_group.add(backgroundInputText);

    		tab_group.add(displayNameInputText);
    		tab_group.add(weekNameInputText);
    		tab_group.add(weekFileInputText);
    		tab_group.add(hideCheckbox);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO states.editors.WeekEditorState.boot");
    }
    override function create() {
    		txtWeekTitle = new FlxText(FlxG.width * 0.7, 10, 0, "", 32);
    		txtWeekTitle.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, RIGHT);
    		txtWeekTitle.alpha = 0.7;

    		var ui_tex = Paths.getSparrowAtlas('campaign_menu_UI_assets');
    		var bgYellow:FlxSprite = new FlxSprite(0, 56).makeGraphic(FlxG.width, 386, 0xFFF9CF51);
    		bgSprite = new FlxSprite(0, 56);
    		bgSprite.antialiasing = ClientPrefs.data.antialiasing;

    		weekThing = new MenuItem(0, bgSprite.y + 396, weekFileName);
    		weekThing.y += weekThing.height + 20;
    		weekThing.antialiasing = ClientPrefs.data.antialiasing;
    		add(weekThing);

    		var blackBarThingie:FlxSprite = new FlxSprite().makeGraphic(FlxG.width, 56, FlxColor.BLACK);
    		add(blackBarThingie);

    		grpWeekCharacters = new FlxTypedGroup<MenuCharacter>();

    		lock = new FlxSprite();
    		lock.frames = ui_tex;
    		lock.animation.addByPrefix('lock', 'lock');
    		lock.animation.play('lock');
    		lock.antialiasing = ClientPrefs.data.antialiasing;
    		add(lock);

    		missingFileText = new FlxText(0, 0, FlxG.width, "");
    		missingFileText.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		missingFileText.borderSize = 2;
    		missingFileText.visible = false;
    		add(missingFileText); 

    		var charArray:Array<String> = weekFile.weekCharacters;
    		for (char in 0...3)
    		{
    			var weekCharacterThing:MenuCharacter = new MenuCharacter((FlxG.width * 0.25) * (1 + char) - 150, charArray[char]);
    			weekCharacterThing.y += 70;
    			grpWeekCharacters.add(weekCharacterThing);
    		}

    		add(bgYellow);
    		add(bgSprite);
    		add(grpWeekCharacters);

    		var tracksSprite:FlxSprite = new FlxSprite(FlxG.width * 0.07, bgSprite.y + 435).loadGraphic(Paths.image('Menu_Tracks'));
    		tracksSprite.antialiasing = ClientPrefs.data.antialiasing;
    		add(tracksSprite);

    		txtTracklist = new FlxText(FlxG.width * 0.05, tracksSprite.y + 60, 0, "", 32);
    		txtTracklist.alignment = CENTER;
    		txtTracklist.font = Paths.font("vcr.ttf");
    		txtTracklist.color = 0xFFe55777;
    		add(txtTracklist);
    		add(txtWeekTitle);

    		addEditorBox();
    		reloadAllShit();

    		FlxG.mouse.visible = true;

    		super.create();
    	}
    public static function loadWeek() {
    		var jsonFilter:FileFilter = new FileFilter('JSON', 'json');
    		_file = new FileReference();
    		_file.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.addEventListener(Event.CANCEL, onLoadCancel);
    		_file.addEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file.browse([#if !mac jsonFilter #end]);
    	}
    public function new(weekFile:WeekFile = null)
    	{
    		super();
    		this.weekFile = WeekData.createWeekFile();
    		if(weekFile != null) this.weekFile = weekFile;
    		else weekFileName = 'week1';
    	}
    private static function onLoadCancel(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file = null;
    		trace("Cancelled file loading.");
    	}
    private static function onLoadComplete(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);

    		#if sys
    		var fullPath:String = null;
    		@:privateAccess
    		if(_file.__path != null) fullPath = _file.__path;

    		if(fullPath != null) {
    			var rawJson:String = File.getContent(fullPath);
    			if(rawJson != null) {
    				loadedWeek = cast Json.parse(rawJson);
    				if(loadedWeek.weekCharacters != null && loadedWeek.weekName != null) //Make sure it's really a week
    				{
    					var cutName:String = _file.name.substr(0, _file.name.length - 5);
    					trace("Successfully loaded file: " + cutName);
    					loadError = false;

    					weekFileName = cutName;
    					_file = null;
    					unsavedProgress = false;
    					return;
    				}
    			}
    		}
    		loadError = true;
    		loadedWeek = null;
    		_file = null;
    		#else
    		trace("File couldn't be loaded! You aren't on Desktop, are you?");
    		#end
    	}
    private static function onLoadError(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file = null;
    		trace("Problem loading file");
    	}
    private static function onSaveCancel(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		trace("Cancelled file saving.");
    	}
    private static function onSaveComplete(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		FlxG.log.notice("Successfully saved file.");
    		unsavedProgress = false;
    	}
    private static function onSaveError(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		FlxG.log.error("Problem saving file");
    	}
    function recalculateStuffPosition() {
    		weekThing.screenCenter(X);
    		lock.x = weekThing.width + 10 + weekThing.x;
    	}
    function reloadAllShit() {
    		var weekString:String = weekFile.songs[0][0];
    		for (i in 1...weekFile.songs.length) {
    			weekString += ', ' + weekFile.songs[i][0];
    		}
    		songsInputText.text = weekString;
    		backgroundInputText.text = weekFile.weekBackground;
    		displayNameInputText.text = weekFile.storyName;
    		weekNameInputText.text = weekFile.weekName;
    		weekFileInputText.text = weekFileName;

    		opponentInputText.text = weekFile.weekCharacters[0];
    		boyfriendInputText.text = weekFile.weekCharacters[1];
    		girlfriendInputText.text = weekFile.weekCharacters[2];

    		hideCheckbox.checked = weekFile.hideStoryMode;

    		weekBeforeInputText.text = weekFile.weekBefore;

    		difficultiesInputText.text = '';
    		if(weekFile.difficulties != null) difficultiesInputText.text = weekFile.difficulties;

    		lockedCheckbox.checked = !weekFile.startUnlocked;
    		lock.visible = lockedCheckbox.checked;

    		hiddenUntilUnlockCheckbox.checked = weekFile.hiddenUntilUnlocked;
    		hiddenUntilUnlockCheckbox.alpha = 0.4 + 0.6 * (lockedCheckbox.checked ? 1 : 0);

    		reloadBG();
    		reloadWeekThing();
    		updateText();
    	}
    function reloadBG() {
    		bgSprite.visible = true;
    		var assetName:String = weekFile.weekBackground;

    		var isMissing:Bool = true;
    		if(assetName != null && assetName.length > 0) {
    			if( #if MODS_ALLOWED FileSystem.exists(Paths.modsImages('menubackgrounds/menu_' + assetName)) || #end
    			Assets.exists(Paths.getPath('images/menubackgrounds/menu_' + assetName + '.png', IMAGE), IMAGE)) {
    				bgSprite.loadGraphic(Paths.image('menubackgrounds/menu_' + assetName));
    				isMissing = false;
    			}
    		}

    		if(isMissing) {
    			bgSprite.visible = false;
    		}
    	}
    function reloadWeekThing() {
    		weekThing.visible = true;
    		missingFileText.visible = false;
    		var assetName:String = weekFileInputText.text.trim();

    		var isMissing:Bool = true;
    		if(assetName != null && assetName.length > 0) {
    			if( #if MODS_ALLOWED FileSystem.exists(Paths.modsImages('storymenu/' + assetName)) || #end
    			Assets.exists(Paths.getPath('images/storymenu/' + assetName + '.png', IMAGE), IMAGE)) {
    				weekThing.loadGraphic(Paths.image('storymenu/' + assetName));
    				isMissing = false;
    			}
    		}

    		if(isMissing) {
    			weekThing.visible = false;
    			missingFileText.visible = true;
    			missingFileText.text = 'MISSING FILE: images/storymenu/' + assetName + '.png';
    		}
    		recalculateStuffPosition();

    		#if DISCORD_ALLOWED
    		// Updating Discord Rich Presence
    		DiscordClient.changePresence("Week Editor", "Editting: " + weekFileName);
    		#end
    	}
    public static function saveWeek(weekFile:WeekFile) {
    		var data:String = haxe.Json.stringify(weekFile, "\t");
    		if (data.length > 0)
    		{
    			_file = new FileReference();
    			_file.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    			_file.addEventListener(Event.CANCEL, onSaveCancel);
    			_file.addEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    			_file.save(data, weekFileName + ".json");
    		}
    	}
    override function update(elapsed:Float)
    	{
    		if(loadedWeek != null) {
    			weekFile = loadedWeek;
    			loadedWeek = null;

    			reloadAllShit();
    		}

    		if(PsychUIInputText.focusOn == null)
    		{
    			ClientPrefs.toggleVolumeKeys(true);
    			if(FlxG.keys.justPressed.ESCAPE)
    			{
    				if(!unsavedProgress)
    				{
    					MusicBeatState.switchState(new MasterEditorMenu());
    					FlxG.sound.playMusic(Paths.music('freakyMenu'));
    				}
    				else openSubState(new ExitConfirmationPrompt(function() unsavedProgress = false));
    			}
    		}
    		else ClientPrefs.toggleVolumeKeys(false);

    		super.update(elapsed);

    		lock.y = weekThing.y;
    		missingFileText.y = weekThing.y + 36;
    	}
    function updateText()
    	{
    		for (i in 0...grpWeekCharacters.length) {
    			grpWeekCharacters.members[i].changeCharacter(weekFile.weekCharacters[i]);
    		}

    		var stringThing:Array<String> = [];
    		for (i in 0...weekFile.songs.length) {
    			stringThing.push(weekFile.songs[i][0]);
    		}

    		txtTracklist.text = '';
    		for (i in 0...stringThing.length)
    		{
    			txtTracklist.text += stringThing[i] + '\n';
    		}

    		txtTracklist.text = txtTracklist.text.toUpperCase();

    		txtTracklist.screenCenter(X);
    		txtTracklist.x -= FlxG.width * 0.35;

    		txtWeekTitle.text = weekFile.storyName.toUpperCase();
    		txtWeekTitle.x = FlxG.width - (txtWeekTitle.width + 10);
    	}
}
