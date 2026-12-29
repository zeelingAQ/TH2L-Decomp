package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DialogueEditorState {
    // ---- 字段（成员表实证，18 个）----
    public var create:Dynamic;
    public var addEditorBox:Dynamic;
    public var addDialogueLineUI:Dynamic;
    public var copyDefaultLine:Dynamic;
    public var updateTextBox:Dynamic;
    public var reloadCharacter:Dynamic;
    public var reloadText:Dynamic;
    public var update:Dynamic;
    public var changeText:Dynamic;
    public var characterAnimSpeed:Dynamic;
    public var loadDialogue:Dynamic;
    public var onLoadComplete:Dynamic;
    public var onLoadCancel:Dynamic;
    public var onLoadError:Dynamic;
    public var saveDialogue:Dynamic;
    public var onSaveComplete:Dynamic;
    public var onSaveCancel:Dynamic;
    public var onSaveError:Dynamic;

    function addDialogueLineUI() {
    		var tab_group = UI_box.getTab('Dialogue Line').menu;

    		characterInputText = new PsychUIInputText(10, 20, 80, DialogueCharacter.DEFAULT_CHARACTER, 8);
    		speedStepper = new PsychUINumericStepper(10, characterInputText.y + 40, 0.005, 0.05, 0, 0.5, 3);

    		angryCheckbox = new PsychUICheckBox(speedStepper.x + 120, speedStepper.y, "Angry Textbox", 200);
    		angryCheckbox.onClick = function()
    		{
    			updateTextBox();
    			dialogueFile.dialogue[curSelected].boxState = (angryCheckbox.checked ? 'angry' : 'normal');
    		};

    		soundInputText = new PsychUIInputText(10, speedStepper.y + 40, 150, '', 8);
    		lineInputText = new PsychUIInputText(10, soundInputText.y + 35, 200, DEFAULT_TEXT, 8);
    		lineInputText.onPressEnter = function(e)
    		{
    			if(e.shiftKey)
    			{
    				lineInputText.text += '\n';
    				lineInputText.caretIndex++;
    			}
    			else PsychUIInputText.focusOn = null;
    		};

    		var loadButton:PsychUIButton = new PsychUIButton(20, lineInputText.y + 25, "Load Dialogue", function() {
    			loadDialogue();
    		});
    		var saveButton:PsychUIButton = new PsychUIButton(loadButton.x + 120, loadButton.y, "Save Dialogue", function() {
    			saveDialogue();
    		});

    		tab_group.add(new FlxText(10, speedStepper.y - 18, 0, 'Interval/Speed (ms):'));
    		tab_group.add(new FlxText(10, characterInputText.y - 18, 0, 'Character:'));
    		tab_group.add(new FlxText(10, soundInputText.y - 18, 0, 'Sound file name:'));
    		tab_group.add(new FlxText(10, lineInputText.y - 18, 0, 'Text:'));
    		tab_group.add(characterInputText);
    		tab_group.add(angryCheckbox);
    		tab_group.add(speedStepper);
    		tab_group.add(soundInputText);
    		tab_group.add(lineInputText);
    		tab_group.add(loadButton);
    		tab_group.add(saveButton);
    	}
    function addEditorBox()
    	{
    		UI_box = new PsychUIBox(FlxG.width - 260, 10, 250, 210, ['Dialogue Line']);
    		UI_box.scrollFactor.set();
    		addDialogueLineUI();
    		add(UI_box);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO states.editors.DialogueEditorState.boot");
    }
    function changeText(add:Int = 0) {
    		curSelected = FlxMath.wrap(curSelected + add, 0, dialogueFile.dialogue.length - 1);

    		var curDialogue:DialogueLine = dialogueFile.dialogue[curSelected];
    		characterInputText.text = curDialogue.portrait;
    		lineInputText.text = curDialogue.text;
    		angryCheckbox.checked = (curDialogue.boxState == 'angry');
    		speedStepper.value = curDialogue.speed;

    		if (curDialogue.sound == null) curDialogue.sound = '';
    		soundInputText.text = curDialogue.sound;

    		daText.delay = speedStepper.value;
    		daText.sound = soundInputText.text;
    		if(daText.sound != null && daText.sound.trim() == '') daText.sound = 'dialogue';

    		curAnim = 0;
    		character.reloadCharacterJson(characterInputText.text);
    		reloadCharacter();
    		reloadText(false);
    		updateTextBox();

    		if(character.jsonFile.animations.length > 0)
    		{
    			for (num => animData in character.jsonFile.animations)
    			{
    				if(animData != null && animData.anim == curDialogue.expression)
    				{
    					curAnim = num;
    					break;
    				}
    			}

    			var selectedAnim:String = character.jsonFile.animations[curAnim].anim;
    			character.playAnim(selectedAnim, daText.finishedText);
    			animText.text = 'Animation: $selectedAnim (${curAnim + 1} / ${character.jsonFile.animations.length} ) - Press W or S to scroll';
    		}
    		else animText.text = 'ERROR! NO ANIMATIONS FOUND';
    		characterAnimSpeed();

    		selectedText.text = 'Line: (' + (curSelected + 1) + ' / ' + dialogueFile.dialogue.length + ') - Press A or D to scroll';
    	}
    function characterAnimSpeed() {
    		if(character.animation.curAnim != null) {
    			var speed:Float = speedStepper.value;
    			var rate:Float = 24 - (((speed - 0.05) / 5) * 480);
    			if(rate < 12) rate = 12;
    			else if(rate > 48) rate = 48;
    			character.animation.curAnim.frameRate = rate;
    		}
    	}
    function copyDefaultLine():DialogueLine {
    		var copyLine:DialogueLine = {
    			portrait: defaultLine.portrait,
    			expression: defaultLine.expression,
    			text: defaultLine.text,
    			boxState: defaultLine.boxState,
    			speed: defaultLine.speed,
    			sound: ''
    		};
    		return copyLine;
    	}
    override function create() {
    		persistentUpdate = persistentDraw = true;
    		FlxG.camera.bgColor = FlxColor.fromHSL(0, 0, 0.5);

    		defaultLine = {
    			portrait: DialogueCharacter.DEFAULT_CHARACTER,
    			expression: 'talk',
    			text: DEFAULT_TEXT,
    			boxState: DEFAULT_BUBBLETYPE,
    			speed: 0.05,
    			sound: ''
    		};

    		dialogueFile = {
    			dialogue: [
    				copyDefaultLine()
    			]
    		};

    		character = new DialogueCharacter();
    		character.scrollFactor.set();
    		add(character);

    		box = new FlxSprite(70, 370);
    		box.antialiasing = ClientPrefs.data.antialiasing;
    		box.frames = Paths.getSparrowAtlas('speech_bubble');
    		box.scrollFactor.set();
    		box.animation.addByPrefix('normal', 'speech bubble normal', 24);
    		box.animation.addByPrefix('angry', 'AHH speech bubble', 24);
    		box.animation.addByPrefix('center', 'speech bubble middle', 24);
    		box.animation.addByPrefix('center-angry', 'AHH Speech Bubble middle', 24);
    		box.animation.play('normal', true);
    		box.setGraphicSize(Std.int(box.width * 0.9));
    		box.updateHitbox();
    		add(box);

    		addEditorBox();
    		FlxG.mouse.visible = true;

    		var addLineText:FlxText = new FlxText(10, 10, FlxG.width - 20, 'Press O to remove the current dialogue line, Press P to add another line after the current one.', 8);
    		addLineText.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		addLineText.scrollFactor.set();
    		add(addLineText);

    		selectedText = new FlxText(10, 32, FlxG.width - 20, '', 8);
    		selectedText.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		selectedText.scrollFactor.set();
    		add(selectedText);

    		animText = new FlxText(10, 62, FlxG.width - 20, '', 8);
    		animText.setFormat(Paths.font("vcr.ttf"), 24, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		animText.scrollFactor.set();
    		add(animText);

    		daText = new TypedAlphabet(DialogueBoxPsych.DEFAULT_TEXT_X, DialogueBoxPsych.DEFAULT_TEXT_Y, DEFAULT_TEXT);
    		daText.setScale(0.7);
    		add(daText);
    		changeText();
    		super.create();
    	}
    function loadDialogue() {
    		var jsonFilter:FileFilter = new FileFilter('JSON', 'json');
    		_file = new FileReference();
    		_file.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.addEventListener(Event.CANCEL, onLoadCancel);
    		_file.addEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file.browse([#if !mac jsonFilter #end]);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO states.editors.DialogueEditorState.new");
    }
    function onLoadCancel(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file = null;
    		trace("Cancelled file loading.");
    	}
    function onLoadComplete(_):Void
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
    				var loadedDialog:DialogueFile = cast Json.parse(rawJson);
    				if(loadedDialog.dialogue != null && loadedDialog.dialogue.length > 0) //Make sure it's really a dialogue file
    				{
    					var cutName:String = _file.name.substr(0, _file.name.length - 5);
    					trace("Successfully loaded file: " + cutName);
    					dialogueFile = loadedDialog;
    					changeText();
    					_file = null;
    					return;
    				}
    			}
    		}
    		_file = null;
    		#else
    		trace("File couldn't be loaded! You aren't on Desktop, are you?");
    		#end
    	}
    function onLoadError(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file = null;
    		trace("Problem loading file");
    	}
    function onSaveCancel(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    	}
    function onSaveComplete(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		FlxG.log.notice("Successfully saved file.");
    	}
    function onSaveError(_):Void
    	{
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		FlxG.log.error("Problem saving file");
    	}
    function reloadCharacter() {
    		character.frames = Paths.getSparrowAtlas('dialogue/' + character.jsonFile.image);
    		character.jsonFile = character.jsonFile;
    		character.reloadAnimations();
    		character.setGraphicSize(Std.int(character.width * DialogueCharacter.DEFAULT_SCALE * character.jsonFile.scale));
    		character.updateHitbox();
    		character.x = DialogueBoxPsych.LEFT_CHAR_X;
    		character.y = DialogueBoxPsych.DEFAULT_CHAR_Y;

    		switch(character.jsonFile.dialogue_pos) {
    			case 'right':
    				character.x = FlxG.width - character.width + DialogueBoxPsych.RIGHT_CHAR_X;

    			case 'center':
    				character.x = FlxG.width / 2;
    				character.x -= character.width / 2;
    		}
    		character.x += character.jsonFile.position[0];
    		character.y += character.jsonFile.position[1];
    		character.playAnim(); //Plays random animation
    		characterAnimSpeed();

    		if(character.animation.curAnim != null && character.jsonFile.animations != null) {
    			animText.text = 'Animation: ' + character.jsonFile.animations[curAnim].anim + ' (' + (curAnim + 1) +' / ' + character.jsonFile.animations.length + ') - Press W or S to scroll';
    		} else {
    			animText.text = 'ERROR! NO ANIMATIONS FOUND';
    		}
    	}
    function reloadText(skipDialogue:Bool) {
    		var textToType:String = lineInputText.text;
    		if(textToType == null || textToType.length < 1) textToType = ' ';

    		daText.text = textToType;

    		if(skipDialogue) 
    			daText.finishText();
    		else if(daText.delay > 0)
    		{
    			if(character.jsonFile.animations.length > curAnim && character.jsonFile.animations[curAnim] != null) {
    				character.playAnim(character.jsonFile.animations[curAnim].anim);
    			}
    			characterAnimSpeed();
    		}

    		daText.y = DialogueBoxPsych.DEFAULT_TEXT_Y;
    		if(daText.rows > 2) daText.y -= DialogueBoxPsych.LONG_TEXT_ADD;

    		#if DISCORD_ALLOWED
    		// Updating Discord Rich Presence
    		var rpcText:String = lineInputText.text;
    		if(rpcText == null || rpcText.length < 1) rpcText = '(Empty)';
    		if(rpcText.length < 3) rpcText += '   '; //Fixes a bug on RPC that triggers an error when the text is too short
    		DiscordClient.changePresence("Dialogue Editor", rpcText);
    		#end
    	}
    function saveDialogue() {
    		var data:String = haxe.Json.stringify(dialogueFile, "\t");
    		if (data.length > 0)
    		{
    			_file = new FileReference();
    			_file.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    			_file.addEventListener(Event.CANCEL, onSaveCancel);
    			_file.addEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    			_file.save(data, "dialogue.json");
    		}
    	}
    override function update(elapsed:Float) {
    		if(transitioning) {
    			super.update(elapsed);
    			return;
    		}

    		if(character.animation.curAnim != null) {
    			if(daText.finishedText) {
    				if(character.animationIsLoop() && character.animation.curAnim.finished) {
    					character.playAnim(character.animation.curAnim.name, true);
    				}
    			} else if(character.animation.curAnim.finished) {
    				character.animation.curAnim.restart();
    			}
    		}

    		if(PsychUIInputText.focusOn == null)
    		{
    			ClientPrefs.toggleVolumeKeys(true);
    			if(FlxG.keys.justPressed.SPACE) {
    				reloadText(false);
    			}
    			if(FlxG.keys.justPressed.ESCAPE) {
    				if(!unsavedProgress)
    				{
    					MusicBeatState.switchState(new states.editors.MasterEditorMenu());
    					FlxG.sound.playMusic(Paths.music('freakyMenu'));
    					transitioning = true;
    				}
    				else openSubState(new ExitConfirmationPrompt(function() transitioning = true));
    				return;
    			}
    			var negaMult:Array<Int> = [1, -1];
    			var controlAnim:Array<Bool> = [FlxG.keys.justPressed.W, FlxG.keys.justPressed.S];
    			var controlText:Array<Bool> = [FlxG.keys.justPressed.D, FlxG.keys.justPressed.A];
    			for (i in 0...controlAnim.length) {
    				if(controlAnim[i] && character.jsonFile.animations.length > 0) {
    					curAnim -= negaMult[i];
    					if(curAnim < 0) curAnim = character.jsonFile.animations.length - 1;
    					else if(curAnim >= character.jsonFile.animations.length) curAnim = 0;

    					var animToPlay:String = character.jsonFile.animations[curAnim].anim;
    					if(character.dialogueAnimations.exists(animToPlay)) {
    						character.playAnim(animToPlay, daText.finishedText);
    						dialogueFile.dialogue[curSelected].expression = animToPlay;
    					}
    					animText.text = 'Animation: ' + animToPlay + ' (' + (curAnim + 1) +' / ' + character.jsonFile.animations.length + ') - Press W or S to scroll';
    				}
    				if(controlText[i]) {
    					changeText(negaMult[i]);
    				}
    			}

    			if(FlxG.keys.justPressed.O) {
    				dialogueFile.dialogue.remove(dialogueFile.dialogue[curSelected]);
    				if(dialogueFile.dialogue.length < 1) //You deleted everything, dumbo!
    				{
    					dialogueFile.dialogue = [
    						copyDefaultLine()
    					];
    				}
    				changeText();
    			} else if(FlxG.keys.justPressed.P) {
    				dialogueFile.dialogue.insert(curSelected + 1, copyDefaultLine());
    				changeText(1);
    			}
    		}
    		else ClientPrefs.toggleVolumeKeys(false);
    		super.update(elapsed);
    	}
    function updateTextBox() {
    		box.flipX = false;
    		var isAngry:Bool = angryCheckbox.checked;
    		var anim:String = isAngry ? 'angry' : 'normal';

    		switch(character.jsonFile.dialogue_pos) {
    			case 'left':
    				box.flipX = true;
    			case 'center':
    				if(isAngry) {
    					anim = 'center-angry';
    				} else {
    					anim = 'center';
    				}
    		}
    		box.animation.play(anim, true);
    		DialogueBoxPsych.updateBoxOffsets(box);
    	}
}
