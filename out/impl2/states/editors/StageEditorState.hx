package states.editors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class StageEditorState {
    // ---- 字段（成员表实证，41 个）----
    public var create:Dynamic;
    public var loadJsonAssetDirectory:Dynamic;
    public var addHelpScreen:Dynamic;
    public var updateSpriteList:Dynamic;
    public var screenUI:Dynamic;
    public var addSpriteListBox:Dynamic;
    public var showOutput:Dynamic;
    public var findUnoccupiedName:Dynamic;
    public var insertMeta:Dynamic;
    public var spriteCreatePopup:Dynamic;
    public var updateSpriteListRadio:Dynamic;
    public var editorUI:Dynamic;
    public var addDataTab:Dynamic;
    public var _updateCamera:Dynamic;
    public var getSelected:Dynamic;
    public var addObjectTab:Dynamic;
    public var addMetaTab:Dynamic;
    public var addStageTab:Dynamic;
    public var updateStageDataUI:Dynamic;
    public var updateSelectedUI:Dynamic;
    public var reloadCharacters:Dynamic;
    public var reloadStageDropDown:Dynamic;
    public var checkUIOnObject:Dynamic;
    public var update:Dynamic;
    public var draw:Dynamic;
    public var focusOnTarget:Dynamic;
    public var repositionGirlfriend:Dynamic;
    public var repositionDad:Dynamic;
    public var repositionBoyfriend:Dynamic;
    public var drawDebugOnCamera:Dynamic;
    public var saveObjectsToJson:Dynamic;
    public var saveData:Dynamic;
    public var onSaveComplete:Dynamic;
    public var onSaveCancel:Dynamic;
    public var onSaveError:Dynamic;
    public var loadImage:Dynamic;
    public var onLoadComplete:Dynamic;
    public var tryLoadImage:Dynamic;
    public var onLoadCancel:Dynamic;
    public var onLoadError:Dynamic;
    public var destroy:Dynamic;

    function _updateCamera()
    	{
    		if(focusRadioGroup.checked > -1)
    		{
    			var point = focusOnTarget(focusRadioGroup.labels[focusRadioGroup.checked]);
    			camFollow.setPosition(point.x, point.y);
    		}
    	}
    function addDataTab()
    	{
    		var tab_group = UI_box.getTab('Data').menu;

    		var objX = 10;
    		var objY = 20;
    		tab_group.add(new FlxText(objX, objY - 18, 150, 'Compiled Assets:'));

    		var folderList:Array<String> = [''];
    		#if sys
    		for (folder in FileSystem.readDirectory('assets/'))
    			if(FileSystem.isDirectory('assets/$folder') && folder != 'shared' && !Mods.ignoreModFolders.contains(folder))
    				folderList.push(folder);
    		#end

    		var saveButton:PsychUIButton = new PsychUIButton(UI_box.width - 90, UI_box.height - 50, 'Save', function() {
    			saveData();
    		});
    		tab_group.add(saveButton);

    		directoryDropDown = new PsychUIDropDownMenu(objX, objY, folderList, function(sel:Int, selected:String) {
    			stageJson.directory = selected;
    			saveObjectsToJson();
    			FlxTransitionableState.skipNextTransIn = FlxTransitionableState.skipNextTransOut = true;
    			MusicBeatState.switchState(new StageEditorState(lastLoadedStage, stageJson));
    		});
    		directoryDropDown.selectedLabel = stageJson.directory;

    		objY += 50;
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'UI Style:'));
    		uiInputText = new PsychUIInputText(objX, objY, 100, stageJson.stageUI != null ? stageJson.stageUI : '', 8);
    		uiInputText.onChange = function(old:String, cur:String) stageJson.stageUI = uiInputText.text;

    		objY += 30;
    		hideGirlfriendCheckbox = new PsychUICheckBox(objX, objY, 'Hide Girlfriend?', 100);
    		hideGirlfriendCheckbox.onClick = function()
    		{
    			stageJson.hide_girlfriend = hideGirlfriendCheckbox.checked;
    			gf.visible = !hideGirlfriendCheckbox.checked;
    			if(focusRadioGroup.checked > -1)
    			{
    				var point = focusOnTarget(focusRadioGroup.labels[focusRadioGroup.checked]);
    				camFollow.setPosition(point.x, point.y);
    			}
    		};
    		hideGirlfriendCheckbox.checked = !gf.visible;

    		objY += 50;
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Camera Offsets:'));

    		objY += 20;
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Opponent:'));

    		var cx:Float = 0;
    		var cy:Float = 0;
    		if(stageJson.camera_opponent != null && stageJson.camera_opponent.length > 1)
    		{
    			cx = stageJson.camera_opponent[0];
    			cy = stageJson.camera_opponent[0];
    		}
    		camDadStepperX = new PsychUINumericStepper(objX, objY, 50, cx, -10000, 10000, 0);
    		camDadStepperY = new PsychUINumericStepper(objX + 80, objY, 50, cy, -10000, 10000, 0);
    		camDadStepperX.onValueChange = camDadStepperY.onValueChange = function() {
    			if(stageJson.camera_opponent == null) stageJson.camera_opponent = [0, 0];
    			stageJson.camera_opponent[0] = camDadStepperX.value;
    			stageJson.camera_opponent[1] = camDadStepperY.value;
    			_updateCamera();
    		};

    		objY += 40;
    		var cx:Float = 0;
    		var cy:Float = 0;
    		if(stageJson.camera_girlfriend != null && stageJson.camera_girlfriend.length > 1)
    		{
    			cx = stageJson.camera_girlfriend[0];
    			cy = stageJson.camera_girlfriend[0];
    		}
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Girlfriend:'));
    		camGfStepperX = new PsychUINumericStepper(objX, objY, 50, cx, -10000, 10000, 0);
    		camGfStepperY = new PsychUINumericStepper(objX + 80, objY, 50, cy, -10000, 10000, 0);
    		camGfStepperX.onValueChange = camGfStepperY.onValueChange = function() {
    			if(stageJson.camera_girlfriend == null) stageJson.camera_girlfriend = [0, 0];
    			stageJson.camera_girlfriend[0] = camGfStepperX.value;
    			stageJson.camera_girlfriend[1] = camGfStepperY.value;
    			_updateCamera();
    		};

    		objY += 40;
    		var cx:Float = 0;
    		var cy:Float = 0;
    		if(stageJson.camera_boyfriend != null && stageJson.camera_boyfriend.length > 1)
    		{
    			cx = stageJson.camera_boyfriend[0];
    			cy = stageJson.camera_boyfriend[0];
    		}
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Boyfriend:'));
    		camBfStepperX = new PsychUINumericStepper(objX, objY, 50, cx, -10000, 10000, 0);
    		camBfStepperY = new PsychUINumericStepper(objX + 80, objY, 50, cy, -10000, 10000, 0);
    		camBfStepperX.onValueChange = camBfStepperY.onValueChange = function() {
    			if(stageJson.camera_boyfriend == null) stageJson.camera_boyfriend = [0, 0];
    			stageJson.camera_boyfriend[0] = camBfStepperX.value;
    			stageJson.camera_boyfriend[1] = camBfStepperY.value;
    			_updateCamera();
    		};

    		objY += 50;
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Camera Data:'));
    		objY += 20;
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Zoom:'));
    		zoomStepper = new PsychUINumericStepper(objX, objY, 0.05, stageJson.defaultZoom, minZoom, maxZoom, 2);
    		zoomStepper.onValueChange = function() {
    			stageJson.defaultZoom = zoomStepper.value;
    			FlxG.camera.zoom = stageJson.defaultZoom;
    		};

    		tab_group.add(new FlxText(objX + 80, objY - 18, 100, 'Speed:'));
    		cameraSpeedStepper = new PsychUINumericStepper(objX + 80, objY, 0.1, stageJson.camera_speed != null ? stageJson.camera_speed : 1, 0, 10, 2);
    		cameraSpeedStepper.onValueChange = function() {
    			stageJson.camera_speed = cameraSpeedStepper.value;
    			FlxG.camera.followLerp = 0.04 * stageJson.camera_speed;
    		};
    		FlxG.camera.followLerp = 0.04 * cameraSpeedStepper.value;

    		tab_group.add(hideGirlfriendCheckbox);
    		tab_group.add(camDadStepperX);
    		tab_group.add(camDadStepperY);
    		tab_group.add(camGfStepperX);
    		tab_group.add(camGfStepperY);
    		tab_group.add(camBfStepperX);
    		tab_group.add(camBfStepperY);
    		tab_group.add(zoomStepper);
    		tab_group.add(cameraSpeedStepper);

    		tab_group.add(uiInputText);
    		tab_group.add(directoryDropDown);
    	}
    function addHelpScreen()
    	{
    		#if FLX_DEBUG
    		var btn = 'F3';
    		#else
    		var btn = 'F2';
    		#end

    		var str:Array<String> = ["E/Q - Camera Zoom In/Out",
    			"J/K/L/I - Move Camera",
    			"R - Reset Camera Zoom",
    			"Arrow Keys/Mouse & Right Click - Move Object",
    			"",
    			'$btn - Toggle HUD',
    			"F12 - Toggle Selection Rectangle",
    			"Hold Shift - Move Objects and Camera 4x faster",
    			"Hold Control - Move Objects pixel-by-pixel and Camera 4x slower"
    		];

    		helpBg = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
    		helpBg.scale.set(FlxG.width, FlxG.height);
    		helpBg.updateHitbox();
    		helpBg.alpha = 0.6;
    		helpBg.cameras = [camHUD];
    		helpBg.active = helpBg.visible = false;
    		add(helpBg);

    		helpTexts = new FlxSpriteGroup();
    		helpTexts.cameras = [camHUD];
    		for (i => txt in str)
    		{
    			if(txt.length < 1) continue;

    			var helpText:FlxText = new FlxText(0, 0, 680, txt, 16);
    			helpText.setFormat(null, 16, FlxColor.WHITE, CENTER, OUTLINE_FAST, FlxColor.BLACK);
    			helpText.borderColor = FlxColor.BLACK;
    			helpText.scrollFactor.set();
    			helpText.borderSize = 1;
    			helpText.screenCenter();
    			add(helpText);
    			helpText.y += ((i - str.length/2) * 32) + 16;
    			helpText.active = false;
    			helpTexts.add(helpText);
    		}
    		helpTexts.active = helpTexts.visible = false;
    		add(helpTexts);
    	}
    function addMetaTab()
    	{
    		var tab_group = UI_box.getTab('Meta').menu;

    		var characterList = Mods.mergeAllTextsNamed('data/characterList.txt');
    		var foldersToCheck:Array<String> = Mods.directoriesWithFile(Paths.getSharedPath(), 'characters/');
    		for (folder in foldersToCheck)
    			for (file in FileSystem.readDirectory(folder))
    				if(file.toLowerCase().endsWith('.json'))
    				{
    					var charToCheck:String = file.substr(0, file.length - 5);
    					if(!characterList.contains(charToCheck))
    						characterList.push(charToCheck);
    				}

    		if(characterList.length < 1) characterList.push(''); //Prevents crash

    		var objX = 10;
    		var objY = 20;

    		var openPreloadButton:PsychUIButton = new PsychUIButton(objX, objY, 'Preload List', function() {
    			var lockedList:Array<String> = [];
    			var currentMap:Map<String, LoadFilters> = [];
    			for (spr in stageSprites)
    			{
    				if(spr == null || StageData.reservedNames.contains(spr.type)) continue;

    				switch(spr.type)
    				{
    					case 'sprite', 'animatedSprite':
    						if(spr.image != null && spr.image.length > 0 && !lockedList.contains(spr.image))
    							lockedList.push(spr.image);
    				}
    			}

    			if(stageJson.preload != null)
    			{
    				for (field in Reflect.fields(stageJson.preload))
    				{
    					if(!currentMap.exists(field) && !lockedList.contains(field))
    						currentMap.set(field, Reflect.field(stageJson.preload, field));
    				}
    			}

    			destroySubStates = true;
    			openSubState(new PreloadListSubState(function(newSave:Map<String, LoadFilters>)
    			{
    				var len:Int = 0;
    				for (name in newSave.keys())
    					len++;

    				stageJson.preload = {};
    				for (key => value in newSave)
    				{
    					Reflect.setField(stageJson.preload, key, value);
    				}
    				unsavedProgress = true;
    				showOutput('Saved new Preload List with $len files/folders!');
    			}, lockedList, currentMap));
    		});

    		function setMetaData(data:String, char:String)
    		{
    			if(stageJson._editorMeta == null) stageJson._editorMeta = {dad: 'dad', gf: 'gf', boyfriend: 'bf'};
    			Reflect.setField(stageJson._editorMeta, data, char);
    		}

    		objY += 60;
    		oppDropdown = new PsychUIDropDownMenu(objX, objY, characterList, function(sel:Int, selected:String)
    		{
    			if(selected == null || selected.length < 1) return;
    			dad.changeCharacter(selected);
    			setMetaData('dad', selected);
    			repositionDad();
    		});
    		oppDropdown.selectedLabel = dad.curCharacter;

    		objY += 60;
    		gfDropdown = new PsychUIDropDownMenu(objX, objY, characterList, function(sel:Int, selected:String)
    		{
    			if(selected == null || selected.length < 1) return;
    			gf.changeCharacter(selected);
    			setMetaData('gf', selected);
    			repositionGirlfriend();
    		});
    		gfDropdown.selectedLabel = gf.curCharacter;

    		objY += 60;
    		plDropdown = new PsychUIDropDownMenu(objX, objY, characterList, function(sel:Int, selected:String)
    		{
    			if(selected == null || selected.length < 1) return;
    			boyfriend.changeCharacter(selected);
    			setMetaData('boyfriend', selected);
    			repositionBoyfriend();
    		});
    		plDropdown.selectedLabel = boyfriend.curCharacter;

    		tab_group.add(openPreloadButton);
    		tab_group.add(new FlxText(plDropdown.x, plDropdown.y - 18, 100, 'Player:'));
    		tab_group.add(plDropdown);
    		tab_group.add(new FlxText(gfDropdown.x, gfDropdown.y - 18, 100, 'Girlfriend:'));
    		tab_group.add(gfDropdown);
    		tab_group.add(new FlxText(oppDropdown.x, oppDropdown.y - 18, 100, 'Opponent:'));
    		tab_group.add(oppDropdown);
    	}
    function addObjectTab()
    	{
    		var tab_group = UI_box.getTab('Object').menu;

    		var objX = 10;
    		var objY = 30;
    		tab_group.add(new FlxText(objX, objY - 18, 150, 'Name (for Lua/HScript):'));
    		nameInputText = new PsychUIInputText(objX, objY, 120, '', 8);
    		nameInputText.customFilterPattern = ~/[^a-zA-Z0-9_\-]*/g;
    		nameInputText.onChange = function(old:String, cur:String) {
    			// change name
    			var selected = getSelected();
    			if(selected != null)
    			{
    				var changedName:String = nameInputText.text;
    				if(changedName.length < 1)
    				{
    					showOutput('Sprite name cannot be empty!', true);
    					return;
    				}

    				if(StageData.reservedNames.contains(changedName))
    				{
    					showOutput('To avoid conflicts, this name cannot be used!', true);
    					return;
    				}

    				for (basic in stageSprites)
    				{
    					if (selected != basic && basic.name == changedName)
    					{
    						showOutput('Name "$changedName" is already in use!', true);
    						return;
    					}
    				}

    				selected.name = changedName;
    				spriteListRadioGroup.checkedRadio.label = selected.name;
    				outputTime = 0;
    				outputTxt.alpha = 0;
    			}
    		};
    		tab_group.add(nameInputText);

    		objY += 35;
    		imgTxt = new FlxText(objX, objY - 15, 200, 'Image: ', 8);
    		var imgButton:PsychUIButton = new PsychUIButton(objX, objY, 'Change Image', function() {
    			trace('attempt to load image');
    			loadImage();
    		});
    		tab_group.add(imgButton);
    		tab_group.add(imgTxt);

    		var animationsButton:PsychUIButton = new PsychUIButton(objX + 90, objY, 'Animations', function() {
    			var selected = getSelected();
    			if(selected == null)
    				return;

    			if(selected.type != 'animatedSprite')
    			{
    				showOutput('Only Animated Sprites can hold Animation data.', true);
    				return;
    			}

    			destroySubStates = false;
    			persistentDraw = false;
    			animationEditor.target = selected;
    			unsavedProgress = true;
    			openSubState(animationEditor);
    		});
    		tab_group.add(animationsButton);

    		objY += 45;
    		tab_group.add(new FlxText(objX, objY - 18, 80, 'Color:'));
    		colorInputText = new PsychUIInputText(objX, objY, 80, 'FFFFFF', 8);
    		colorInputText.filterMode = ONLY_ALPHANUMERIC;
    		colorInputText.onChange = function(old:String, cur:String) {
    			// change color
    			var selected = getSelected();
    			if(selected != null)
    				selected.color = colorInputText.text;
    		};
    		tab_group.add(colorInputText);

    		function updateScale()
    		{
    			// scale
    			var selected = getSelected();
    			if(selected != null)
    				selected.setScale(scaleStepperX.value, scaleStepperY.value);
    		}

    		objY += 45;
    		tab_group.add(new FlxText(objX, objY - 18, 100, 'Scale (X/Y):'));
    		scaleStepperX = new PsychUINumericStepper(objX, objY, 0.05, 1, 0.05, 10, 2);
    		scaleStepperY = new PsychUINumericStepper(objX + 70, objY, 0.05, 1, 0.05, 10, 2);
    		scaleStepperX.onValueChange = scaleStepperY.onValueChange = updateScale;
    		tab_group.add(scaleStepperX);
    		tab_group.add(scaleStepperY);

    		function updateScroll()
    		{
    			// scroll factor
    			var selected = getSelected();
    			if(selected != null)
    				selected.setScrollFactor(scrollStepperX.value, scrollStepperY.value);
    		}

    		objY += 40;
    		tab_group.add(new FlxText(objX, objY - 18, 150, 'Scroll Factor (X/Y):'));
    		scrollStepperX = new PsychUINumericStepper(objX, objY, 0.05, 1, 0, 10, 2);
    		scrollStepperY = new PsychUINumericStepper(objX + 70, objY, 0.05, 1, 0, 10, 2);
    		scrollStepperX.onValueChange = scrollStepperY.onValueChange = updateScroll;
    		tab_group.add(scrollStepperX);
    		tab_group.add(scrollStepperY);

    		objY += 40;
    		tab_group.add(new FlxText(objX, objY - 18, 80, 'Opacity:'));
    		alphaStepper = new PsychUINumericStepper(objX, objY, 0.1, 1, 0, 1, 2, true);
    		alphaStepper.onValueChange = function() {
    			// alpha/opacity
    			var selected = getSelected();
    			if(selected != null)
    				selected.alpha = alphaStepper.value;
    		};
    		tab_group.add(alphaStepper);

    		antialiasingCheckbox = new PsychUICheckBox(objX + 90, objY, 'Anti-Aliasing', 80);
    		antialiasingCheckbox.onClick = function()
    		{
    			// antialiasing
    			var selected = getSelected();
    			if(selected != null)
    			{
    				if(selected.type != 'square')
    					selected.antialiasing = antialiasingCheckbox.checked;
    				else
    				{
    					antialiasingCheckbox.checked = false;
    					selected.antialiasing = false;
    				}
    			}
    		};
    		tab_group.add(antialiasingCheckbox);

    		objY += 40;
    		tab_group.add(new FlxText(objX, objY - 18, 80, 'Angle:'));
    		angleStepper = new PsychUINumericStepper(objX, objY, 10, 0, 0, 360, 0);
    		angleStepper.onValueChange = function() {
    			// alpha/opacity
    			var selected = getSelected();
    			if(selected != null)
    				selected.angle = angleStepper.value;
    		};
    		tab_group.add(angleStepper);

    		function updateFlip()
    		{
    			//flip X and flip Y
    			var selected = getSelected();
    			if(selected != null)
    			{
    				if(selected.type != 'square')
    				{
    					selected.flipX = flipXCheckBox.checked;
    					selected.flipY = flipYCheckBox.checked;
    				}
    				else
    				{
    					flipXCheckBox.checked = flipYCheckBox.checked = false;
    					selected.flipX = selected.flipY = false;
    				}
    			}
    		}

    		objY += 25;
    		flipXCheckBox = new PsychUICheckBox(objX, objY, 'Flip X', 60);
    		flipXCheckBox.onClick = updateFlip;
    		flipYCheckBox = new PsychUICheckBox(objX + 90, objY, 'Flip Y', 60);
    		flipYCheckBox.onClick = updateFlip;
    		tab_group.add(flipXCheckBox);
    		tab_group.add(flipYCheckBox);

    		objY += 45;
    		function recalcFilter()
    		{
    			// low and/or high quality
    			var selected = getSelected();
    			if(selected != null)
    			{
    				var filt = 0;
    				if(lowQualityCheckbox.checked) filt |= LOW_QUALITY;
    				if(highQualityCheckbox.checked) filt |= HIGH_QUALITY;
    				selected.filters = filt;
    			}
    		};
    		tab_group.add(new FlxText(objX + 60, objY - 18, 100, 'Visible in:'));
    		lowQualityCheckbox = new PsychUICheckBox(objX, objY, 'Low Quality', 70);
    		highQualityCheckbox = new PsychUICheckBox(objX + 90, objY, 'High Quality', 70);
    		lowQualityCheckbox.onClick = recalcFilter;
    		highQualityCheckbox.onClick = recalcFilter;
    		tab_group.add(lowQualityCheckbox);
    		tab_group.add(highQualityCheckbox);
    	}
    function addSpriteListBox()
    	{
    		var tab_group = spriteList_box.getTab('Sprite List').menu;
    		spriteListRadioGroup = new PsychUIRadioGroup(10, 10, [], 25, 18, false, 200);
    		spriteListRadioGroup.cameras = [camHUD];
    		spriteListRadioGroup.onClick = function() {
    			trace('Selected sprite: ${spriteListRadioGroup.checkedRadio.label}');
    			updateSelectedUI();
    		}
    		tab_group.add(spriteListRadioGroup);

    		var buttonX = spriteList_box.x + spriteList_box.width - 10;
    		var buttonY = spriteListRadioGroup.y - 30;
    		var buttonMoveUp:PsychUIButton = new PsychUIButton(buttonX, buttonY, 'Move Up', function()
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var selected:Int = spriteListRadioGroup.labels.length - selected - 1;
    			var spr = stageSprites[selected];
    			if(spr == null) return;

    			var newSel:Int = Std.int(Math.min(stageSprites.length-1, selected + 1));
    			stageSprites.remove(spr);
    			stageSprites.insert(newSel, spr);

    			updateSpriteListRadio();
    		});
    		buttonMoveUp.cameras = [camHUD];
    		tab_group.add(buttonMoveUp);

    		var buttonMoveDown:PsychUIButton = new PsychUIButton(buttonX, buttonY + 30, 'Move Down', function()
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var selected:Int = spriteListRadioGroup.labels.length - selected - 1;
    			var spr = stageSprites[selected];
    			if(spr == null) return;

    			var newSel:Int = Std.int(Math.max(0, selected - 1));
    			stageSprites.remove(spr);
    			stageSprites.insert(newSel, spr);

    			updateSpriteListRadio();
    		});
    		buttonMoveDown.cameras = [camHUD];
    		tab_group.add(buttonMoveDown);

    		var buttonCreate:PsychUIButton = new PsychUIButton(buttonX, buttonY + 60, 'New', function() createPopup.visible = createPopup.active = true);
    		buttonCreate.cameras = [camHUD];
    		buttonCreate.normalStyle.bgColor = FlxColor.GREEN;
    		buttonCreate.normalStyle.textColor = FlxColor.WHITE;
    		tab_group.add(buttonCreate);

    		var buttonDuplicate:PsychUIButton = new PsychUIButton(buttonX, buttonY + 90, 'Duplicate', function()
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var selected:Int = spriteListRadioGroup.labels.length - selected - 1;
    			var spr = stageSprites[selected];
    			if(spr == null || StageData.reservedNames.contains(spr.type)) return;

    			var copiedSpr = new ModchartSprite();
    			var copiedMeta:StageEditorMetaSprite = new StageEditorMetaSprite(null, copiedSpr);
    			for (field in Reflect.fields(spr))
    			{
    				if(field == 'sprite') continue; //do NOT copy sprite or it might get messy

    				try
    				{
    					var fld:Dynamic = Reflect.getProperty(spr, field);
    					if(fld is Array)
    					{
    						var arr:Array<Dynamic> = fld;
    						arr = arr.copy();
    						if(arr != null)
    						{
    							for (k => v in arr)
    							{
    								var indices:Array<Int> = v.indices;
    								if(indices != null) indices = indices.copy();

    								var offs:Array<Int> = v.offsets;
    								if(offs != null) offs = offs.copy();

    								fld[k] = {
    									anim: v.anim,
    									name: v.name,
    									fps: v.fps,
    									loop: v.loop,
    									indices: indices,
    									offsets: offs
    								}
    							}
    						}
    						fld = arr;
    					}

    					Reflect.setProperty(copiedMeta, field, fld);
    					//trace('success? $field');
    				}
    				catch(e:Dynamic)
    				{
    					//trace('failed: $field');
    				}
    			}

    			if(copiedMeta.animations != null)
    			{
    				for (num => anim in copiedMeta.animations)
    				{
    					if(anim == null || anim.anim == null) continue;

    					if(anim.indices != null && anim.indices.length > 0)
    						copiedSpr.animation.addByIndices(anim.anim, anim.name, anim.indices, '', anim.fps, anim.loop);
    					else
    						copiedSpr.animation.addByPrefix(anim.anim, anim.name, anim.fps, anim.loop);

    					if(anim.offsets != null && anim.offsets.length > 1)
    						copiedSpr.addOffset(anim.anim, anim.offsets[0], anim.offsets[1]);

    					if(copiedSpr.animation.curAnim == null || copiedMeta.firstAnimation == anim.anim)
    						copiedSpr.playAnim(anim.anim, true);
    				}
    			}
    			copiedMeta.setScale(copiedMeta.scale[0], copiedMeta.scale[1]);
    			copiedMeta.setScrollFactor(copiedMeta.scroll[0], copiedMeta.scroll[1]);
    			copiedMeta.name = findUnoccupiedName('${copiedMeta.name}_copy');
    			insertMeta(copiedMeta, 1);
    		});
    		buttonDuplicate.cameras = [camHUD];
    		buttonDuplicate.normalStyle.bgColor = FlxColor.BLUE;
    		buttonDuplicate.normalStyle.textColor = FlxColor.WHITE;
    		tab_group.add(buttonDuplicate);

    		var buttonDelete:PsychUIButton = new PsychUIButton(buttonX, buttonY + 120, 'Delete', function()
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var selected:Int = spriteListRadioGroup.labels.length - selected - 1;
    			var spr = stageSprites[selected];
    			if(spr == null || StageData.reservedNames.contains(spr.type)) return;

    			stageSprites.remove(spr);
    			spr.sprite = FlxDestroyUtil.destroy(spr.sprite);

    			updateSpriteListRadio();
    		});
    		buttonDelete.cameras = [camHUD];
    		buttonDelete.normalStyle.bgColor = FlxColor.RED;
    		buttonDelete.normalStyle.textColor = FlxColor.WHITE;
    		tab_group.add(buttonDelete);
    	}
    function addStageTab()
    	{
    		var tab_group = UI_stagebox.getTab('Stage').menu;
    		var reloadStage:PsychUIButton = new PsychUIButton(140, 10, 'Reload', function()
    		{
    			#if DISCORD_ALLOWED
    			DiscordClient.changePresence('Stage Editor', 'Stage: ' + lastLoadedStage);
    			#end

    			stageJson = StageData.getStageFile(lastLoadedStage);
    			updateSpriteList();
    			updateStageDataUI();
    			reloadCharacters();
    			reloadStageDropDown();
    		});

    		var dummyStage:PsychUIButton = new PsychUIButton(140, 40, 'Load Template', function()
    		{
    			#if DISCORD_ALLOWED
    			DiscordClient.changePresence('Stage Editor', 'New Stage');
    			#end

    			stageJson = StageData.dummy();
    			updateSpriteList();
    			updateStageDataUI();
    			reloadCharacters();
    		});
    		dummyStage.normalStyle.bgColor = FlxColor.RED;
    		dummyStage.normalStyle.textColor = FlxColor.WHITE;

    		stageDropDown = new PsychUIDropDownMenu(10, 30, [''], function(sel:Int, selected:String)
    		{
    			var characterPath:String = 'stages/$selected.json';
    			var path:String = Paths.getPath(characterPath, TEXT, null, true);
    			#if MODS_ALLOWED
    			if (FileSystem.exists(path))
    			#else
    			if (Assets.exists(path))
    			#end
    			{
    				stageJson = StageData.getStageFile(selected);
    				lastLoadedStage = selected;
    				#if DISCORD_ALLOWED
    				DiscordClient.changePresence('Stage Editor', 'Stage: ' + lastLoadedStage);
    				#end
    				updateSpriteList();
    				updateStageDataUI();
    				reloadCharacters();
    				reloadStageDropDown();
    			}
    			else
    			{
    				FlxG.sound.play(Paths.sound('cancelMenu'));
    				reloadStageDropDown();
    			}
    		});
    		reloadStageDropDown();

    		tab_group.add(new FlxText(stageDropDown.x, stageDropDown.y - 18, 60, 'Stage:'));
    		tab_group.add(reloadStage);
    		tab_group.add(dummyStage);
    		tab_group.add(stageDropDown);
    	}
    function checkUIOnObject()
    	{
    		if(UI_box.selectedName == 'Object')
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected >= 0)
    			{
    				var spr = stageSprites[spriteListRadioGroup.labels.length - selected - 1];
    				if(spr != null && StageData.reservedNames.contains(spr.type))
    					UI_box.selectedName = 'Data';
    			}
    			else UI_box.selectedName = 'Data';
    		}
    	}
    override function create()
    	{
    		Paths.clearStoredMemory();
    		Paths.clearUnusedMemory();

    		camGame = initPsychCamera();
    		camHUD = new FlxCamera();
    		camHUD.bgColor.alpha = 0;
    		FlxG.cameras.add(camHUD, false);

    		#if DISCORD_ALLOWED
    		DiscordClient.changePresence('Stage Editor', 'Stage: ' + lastLoadedStage);
    		#end

    		if(stageJson == null) stageJson = StageData.getStageFile(lastLoadedStage);
    		FlxG.camera.follow(null, LOCKON, 0);

    		loadJsonAssetDirectory();
    		gf = new Character(0, 0, stageJson._editorMeta != null ? stageJson._editorMeta.gf : 'gf');
    		gf.visible = !(stageJson.hide_girlfriend);
    		gf.scrollFactor.set(0.95, 0.95);
    		dad = new Character(0, 0, stageJson._editorMeta != null ? stageJson._editorMeta.dad : 'dad');
    		boyfriend = new Character(0, 0, stageJson._editorMeta != null ? stageJson._editorMeta.boyfriend : 'bf', true);

    		for (i in 0...4)
    		{
    			var spr:FlxSprite = new FlxSprite().makeGraphic(1, 1, FlxColor.LIME);
    			spr.alpha = 0.8;
    			selectionSprites.add(spr);
    		}

    		FlxG.camera.zoom = stageJson.defaultZoom;
    		repositionGirlfriend();
    		repositionDad();
    		repositionBoyfriend();
    		var point = focusOnTarget('boyfriend');
    		FlxG.camera.scroll.set(point.x - FlxG.width/2, point.y - FlxG.height/2);

    		screenUI();
    		spriteCreatePopup();
    		editorUI();

    		add(camFollow);
    		updateSpriteList();

    		addHelpScreen();
    		FlxG.mouse.visible = true;
    		animationEditor = new StageEditorAnimationSubstate();

    		super.create();
    	}
    override function destroy()
    	{
    		destroySubStates = true;
    		animationEditor.destroy();
    		super.destroy();
    	}
    override function draw()
    	{
    		if(persistentDraw || subState == null)
    		{

    			for (basic in stageSprites)
    				if(basic.visible)
    					basic.draw(curFilters);

    			if(showSelectionQuad && spriteListRadioGroup.checkedRadio != null)
    			{
    				var spr = stageSprites[spriteListRadioGroup.labels.length - spriteListRadioGroup.checked - 1];
    				if(spr != null) drawDebugOnCamera(spr.sprite);
    			}
    		}

    		super.draw();
    	}
    public function drawDebugOnCamera(spr:FlxSprite):Void
    	{
    		if (spr == null || !spr.isOnScreen(FlxG.camera))
    			return;

    		@:privateAccess
    		var lineSize:Int = Std.int(Math.max(2, Math.floor(3 / FlxG.camera.zoom)));

    		var sprX:Float = spr.x - spr.offset.x;
    		var sprY:Float = spr.y - spr.offset.y;
    		var sprWidth:Int = Std.int(spr.frameWidth * spr.scale.x);
    		var sprHeight:Int = Std.int(spr.frameHeight * spr.scale.y);
    		for (num => sel in selectionSprites.members)
    		{
    			sel.x = sprX;
    			sel.y = sprY;
    			switch(num)
    			{
    				case 0: //Top
    					sel.setGraphicSize(sprWidth, lineSize);
    				case 1: //Bottom
    					sel.setGraphicSize(sprWidth, lineSize);
    					sel.y += sprHeight - lineSize;
    				case 2: //Left
    					sel.setGraphicSize(lineSize, sprHeight);
    				case 3: //Right
    					sel.setGraphicSize(lineSize, sprHeight);
    					sel.x += sprWidth - lineSize;
    			}
    			sel.updateHitbox();
    			sel.scrollFactor.set(spr.scrollFactor.x, spr.scrollFactor.y);
    		}
    		selectionSprites.draw();
    	}
    function editorUI()
    	{
    		UI_box = new PsychUIBox(FlxG.width - 225, 10, 200, 400, ['Meta', 'Data', 'Object']);
    		UI_box.cameras = [camHUD];
    		UI_box.scrollFactor.set();
    		add(UI_box);
    		UI_box.selectedName = 'Data';

    		UI_stagebox = new PsychUIBox(FlxG.width - 275, 25, 250, 100, ['Stage']);
    		UI_stagebox.cameras = [camHUD];
    		UI_stagebox.scrollFactor.set();
    		add(UI_stagebox);
    		UI_box.y += UI_stagebox.y + UI_stagebox.height;

    		addDataTab();
    		addObjectTab();
    		addMetaTab();
    		addStageTab();
    	}
    function findUnoccupiedName(prefix = 'sprite')
    	{
    		var num:Int = 1;
    		var name:String = 'unnamed';
    		while(true)
    		{
    			var cantUseName:Bool = false;

    			name = prefix + num;
    			for (basic in stageSprites)
    			{
    				if(basic.name == name)
    				{
    					cantUseName = true;
    					break;
    				}
    			}

    			if(cantUseName)
    			{
    				num++;
    				continue;
    			}
    			break;
    		}
    		return name;
    	}
    function focusOnTarget(target:String)
    	{
    		var focusPoint:FlxPoint = FlxPoint.weak(0, 0);
    		switch(target)
    		{
    			case 'boyfriend':
    				focusPoint.x += boyfriend.getMidpoint().x - boyfriend.cameraPosition[0] - 100;
    				focusPoint.y += boyfriend.getMidpoint().y + boyfriend.cameraPosition[1] - 100;
    				if(stageJson.camera_boyfriend != null && stageJson.camera_boyfriend.length > 1)
    				{
    					focusPoint.x += stageJson.camera_boyfriend[0];
    					focusPoint.y += stageJson.camera_boyfriend[1];
    				}
    			case 'dad':
    				focusPoint.x += dad.getMidpoint().x + dad.cameraPosition[0] + 150;
    				focusPoint.y += dad.getMidpoint().y + dad.cameraPosition[1] - 100;
    				if(stageJson.camera_opponent != null && stageJson.camera_opponent.length > 1)
    				{
    					focusPoint.x += stageJson.camera_opponent[0];
    					focusPoint.y += stageJson.camera_opponent[1];
    				}
    			case 'gf':
    				if(gf.visible)
    				{
    					focusPoint.x += gf.getMidpoint().x + gf.cameraPosition[0];
    					focusPoint.y += gf.getMidpoint().y + gf.cameraPosition[1];
    				}

    				if(stageJson.camera_girlfriend != null && stageJson.camera_girlfriend.length > 1)
    				{
    					focusPoint.x += stageJson.camera_girlfriend[0];
    					focusPoint.y += stageJson.camera_girlfriend[1];
    				}
    		}
    		return focusPoint;
    	}
    function getSelected(blockReserved:Bool = true)
    	{
    		var selected:Int = spriteListRadioGroup.checked;
    		if(selected >= 0)
    		{
    			var spr = stageSprites[spriteListRadioGroup.labels.length - selected - 1];
    			if(spr != null && (!blockReserved || !StageData.reservedNames.contains(spr.type)))
    				return spr;
    		}
    		return null;
    	}
    function insertMeta(meta, insertOffset:Int = 0)
    	{
    		var num:Int = Std.int(Math.max(0, Math.min(spriteListRadioGroup.labels.length, spriteListRadioGroup.labels.length - spriteListRadioGroup.checked - 1 + insertOffset)));
    		stageSprites.insert(num, meta);
    		updateSpriteListRadio();
    		createPopup.visible = createPopup.active = false;
    		spriteListRadioGroup.checked = spriteListRadioGroup.labels.length - num - 1;
    		updateSelectedUI();
    		unsavedProgress = true;
    	}
    public function loadImage(onNewSprite:String = null) {
    		if(_file != null) return;

    		_makeNewSprite = onNewSprite;
    		_file = new FileReference();
    		_file.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.addEventListener(Event.CANCEL, onLoadCancel);
    		_file.addEventListener(IOErrorEvent.IO_ERROR, onLoadError);

    		final filters = [new FileFilter('PNG (Image)', '*.png'), new FileFilter('XML (Sparrow)', '*.xml'), new FileFilter('JSON (Aseprite)', '*.json'), new FileFilter('TXT (Packer)', '*.txt')];
    		_file.browse(#if !mac filters #else [] #end);
    	}
    function loadJsonAssetDirectory()
    	{
    		var directory:String = 'shared';
    		var weekDir:String = stageJson.directory;
    		if (weekDir != null && weekDir.length > 0 && weekDir != '') directory = weekDir;

    		Paths.setCurrentLevel(directory);
    		trace('Setting asset folder to ' + directory);
    	}
    public function new(stageToLoad:String = 'stage', cachedJson:StageFile = null)
    	{
    		lastLoadedStage = stageToLoad;
    		stageJson = cachedJson;
    		super();
    	}
    private function onLoadCancel(_):Void
    	{
    		if(_file == null) return;
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file = null;

    		if(_makeNewSprite != null)
    		{
    			createPopup.visible = createPopup.active = false;
    			_makeNewSprite = null;
    		}
    		trace('Cancelled file loading.');
    	}
    private function onLoadComplete(_):Void
    	{
    		if(_file == null) return;
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);

    		#if sys
    		var fullPath:String = null;
    		@:privateAccess
    		if(_file.__path != null) fullPath = _file.__path;

    		function loadSprite(imageToLoad:String)
    		{
    			if(_makeNewSprite != null)
    			{
    				if(_makeNewSprite == 'animatedSprite' && !Paths.fileExists('images/$imageToLoad.xml', TEXT) &&
    					!Paths.fileExists('images/$imageToLoad.json', TEXT) && !Paths.fileExists('images/$imageToLoad.txt', TEXT))
    				{
    					showOutput('No Animation file found with the same name of the image!', true);
    					_makeNewSprite = null;
    					_file = null;
    					return;
    				}
    				insertMeta(new StageEditorMetaSprite({type: _makeNewSprite, name: findUnoccupiedName()}, new ModchartSprite()));
    			}
    			var selected = getSelected();
    			tryLoadImage(selected, imageToLoad);

    			if(_makeNewSprite != null)
    			{
    				selected.sprite.x = Math.round(FlxG.camera.scroll.x + FlxG.width/2 - selected.sprite.width/2);
    				selected.sprite.y = Math.round(FlxG.camera.scroll.y + FlxG.height/2 - selected.sprite.height/2);
    				posTxt.visible = true;
    				posTxt.text = 'X: ${selected.sprite.x}\nY: ${selected.sprite.y}';
    			}
    			_makeNewSprite = null;
    		}
    		_file = null;

    		if(fullPath != null)
    		{
    			fullPath = fullPath.replace('\\', '/');
    			var exePath = Sys.getCwd().replace('\\', '/');
    			if(fullPath.startsWith(exePath))
    			{
    				fullPath = fullPath.substr(exePath.length);
    				if((fullPath.startsWith('assets/') #if MODS_ALLOWED || fullPath.startsWith('mods/') #end) && fullPath.contains('/images/'))
    				{
    					loadSprite(fullPath.substring(fullPath.indexOf('/images/') + '/images/'.length, fullPath.lastIndexOf('.')));
    					//trace('Inside Psych Engine Folder');
    					return;
    				}
    			}

    			createPopup.visible = createPopup.active = false;
    			#if MODS_ALLOWED
    			var modFolder:String = (Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0) ? Paths.mods('${Mods.currentModDirectory}/images/') : Paths.mods('images/');
    			openSubState(new BasePrompt(480, 160, 'This file is not inside Psych Engine.', function(state:BasePrompt)
    			{
    				var txt:FlxText = new FlxText(0, state.bg.y + 60, 460, 'Copy to: "$modFolder"?', 11);
    				txt.alignment = CENTER;
    				txt.screenCenter(X);
    				txt.cameras = state.cameras;
    				state.add(txt);

    				var btnY = 390;
    				var btn:PsychUIButton = new PsychUIButton(0, btnY, 'OK', function() {
    					var fileName:String = fullPath.substring(fullPath.lastIndexOf('/') + 1, fullPath.lastIndexOf('.'));
    					var pathNoExt:String = fullPath.substring(0, fullPath.lastIndexOf('.'));
    					function saveFile(ext:String)
    					{
    						var p1:String = '$pathNoExt.$ext';
    						var p2:String = modFolder + '$fileName.$ext';
    						trace(p1, p2);
    						if(FileSystem.exists(p1))
    							File.saveBytes(p2, File.getBytes(p1));
    					}

    					FileSystem.createDirectory(modFolder);
    					saveFile('png');
    					saveFile('xml');
    					saveFile('txt');
    					saveFile('json');
    					loadSprite(fileName);
    					state.close();
    				});
    				btn.normalStyle.bgColor = FlxColor.GREEN;
    				btn.normalStyle.textColor = FlxColor.WHITE;
    				btn.screenCenter(X);
    				btn.x -= 100;
    				btn.cameras = state.cameras;
    				state.add(btn);

    				var btn:PsychUIButton = new PsychUIButton(0, btnY, 'Cancel', function()
    				{
    					_makeNewSprite = null;
    					state.close();
    				});
    				btn.screenCenter(X);
    				btn.x += 100;
    				btn.cameras = state.cameras;
    				state.add(btn);
    			}));
    			#else
    			showOutput('ERROR! File cannot be used, move it to "assets" and recompile.', true);
    			#end
    		}
    		_file = null;
    		#else
    		trace('File couldn\'t be loaded! You aren\'t on Desktop, are you?');
    		#end
    	}
    private function onLoadError(_):Void
    	{
    		if(_file == null) return;
    		_file.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onLoadComplete);
    		_file.removeEventListener(Event.CANCEL, onLoadCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onLoadError);
    		_file = null;

    		if(_makeNewSprite != null)
    		{
    			createPopup.visible = createPopup.active = false;
    			_makeNewSprite = null;
    		}
    		trace('Problem loading file');
    	}
    function onSaveCancel(_):Void
    	{
    		if(_file == null) return;
    		_file.removeEventListener(Event.COMPLETE, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    	}
    function onSaveComplete(_):Void
    	{
    		if(_file == null) return;
    		_file.removeEventListener(Event.COMPLETE, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		FlxG.log.notice('Successfully saved file.');
    	}
    function onSaveError(_):Void
    	{
    		if(_file == null) return;
    		_file.removeEventListener(Event.COMPLETE, onSaveComplete);
    		_file.removeEventListener(Event.CANCEL, onSaveCancel);
    		_file.removeEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    		_file = null;
    		FlxG.log.error('Problem saving file');
    	}
    function reloadCharacters()
    	{
    		if(stageJson._editorMeta != null)
    		{
    			gf.changeCharacter(stageJson._editorMeta.gf);
    			dad.changeCharacter(stageJson._editorMeta.dad);
    			boyfriend.changeCharacter(stageJson._editorMeta.boyfriend);
    		}
    		repositionGirlfriend();
    		repositionDad();
    		repositionBoyfriend();

    		focusRadioGroup.checked = -1;
    		FlxG.camera.target = null;
    		var point = focusOnTarget('boyfriend');
    		FlxG.camera.scroll.set(point.x - FlxG.width/2, point.y - FlxG.height/2);
    		FlxG.camera.zoom = stageJson.defaultZoom;
    		oppDropdown.selectedLabel = dad.curCharacter;
    		gfDropdown.selectedLabel = gf.curCharacter;
    		plDropdown.selectedLabel = boyfriend.curCharacter;
    	}
    function reloadStageDropDown()
    	{
    		var stageList:Array<String> = [];
    		var foldersToCheck:Array<String> = Mods.directoriesWithFile(Paths.getSharedPath(), 'stages/');
    		for (folder in foldersToCheck)
    			for (file in FileSystem.readDirectory(folder))
    				if(file.toLowerCase().endsWith('.json'))
    				{
    					var stageToCheck:String = file.substr(0, file.length - '.json'.length);
    					if(!stageList.contains(stageToCheck))
    						stageList.push(stageToCheck);
    				}

    		if(stageList.length < 1) stageList.push('');
    		stageDropDown.list = stageList;
    		stageDropDown.selectedLabel = lastLoadedStage;
    		directoryDropDown.selectedLabel = stageJson.directory;
    	}
    function repositionBoyfriend()
    	{
    		boyfriend.setPosition(stageJson.boyfriend[0], stageJson.boyfriend[1]);
    		boyfriend.x += boyfriend.positionArray[0];
    		boyfriend.y += boyfriend.positionArray[1];
    	}
    function repositionDad()
    	{
    		dad.setPosition(stageJson.opponent[0], stageJson.opponent[1]);
    		dad.x += dad.positionArray[0];
    		dad.y += dad.positionArray[1];
    	}
    function repositionGirlfriend()
    	{
    		gf.setPosition(stageJson.girlfriend[0], stageJson.girlfriend[1]);
    		gf.x += gf.positionArray[0];
    		gf.y += gf.positionArray[1];
    	}
    function saveData()
    	{
    		if(_file != null) return;

    		saveObjectsToJson();
    		var data = haxe.Json.stringify(stageJson, '\t');
    		if (data.length > 0)
    		{
    			_file = new FileReference();
    			_file.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, onSaveComplete);
    			_file.addEventListener(Event.CANCEL, onSaveCancel);
    			_file.addEventListener(IOErrorEvent.IO_ERROR, onSaveError);
    			_file.save(data, '$lastLoadedStage.json');
    		}
    	}
    function saveObjectsToJson()
    	{
    		stageJson.objects = [];
    		for (basic in stageSprites)
    			stageJson.objects.push(basic.formatToJson());
    	}
    function screenUI()
    	{
    		var lowQualityCheckbox:PsychUICheckBox = null;
    		var highQualityCheckbox:PsychUICheckBox = null;
    		function visibilityFilterUpdate()
    		{
    			curFilters = 0;
    			if(lowQualityCheckbox.checked) curFilters |= LOW_QUALITY;
    			if(highQualityCheckbox.checked) curFilters |= HIGH_QUALITY;
    		}

    		spriteList_box = new PsychUIBox(25, 40, 250, 200, ['Sprite List']);
    		spriteList_box.scrollFactor.set();
    		spriteList_box.cameras = [camHUD];
    		add(spriteList_box);
    		addSpriteListBox();

    		var bg:FlxSprite = new FlxSprite(0, FlxG.height - 60).makeGraphic(1, 1, FlxColor.BLACK);
    		bg.cameras = [camHUD];
    		bg.alpha = 0.4;
    		bg.scale.set(FlxG.width, FlxG.height - bg.y);
    		bg.updateHitbox();
    		add(bg);

    		var tipText:FlxText = new FlxText(0, FlxG.height - 44, 300, 'Press F1 for Help', 20);
    		tipText.alignment = CENTER;
    		tipText.cameras = [camHUD];
    		tipText.scrollFactor.set();
    		tipText.screenCenter(X);
    		tipText.active = false;
    		add(tipText);

    		var targetTxt:FlxText = new FlxText(30, FlxG.height - 52, 300, 'Camera Target', 16);
    		targetTxt.alignment = CENTER;
    		targetTxt.cameras = [camHUD];
    		targetTxt.scrollFactor.set();
    		targetTxt.active = false;
    		add(targetTxt);

    		focusRadioGroup = new PsychUIRadioGroup(targetTxt.x, FlxG.height - 24, ['dad', 'boyfriend', 'gf'], 10, 0, true);
    		focusRadioGroup.onClick = function() {
    			//trace('Changed focus to $target');
    			var point = focusOnTarget(focusRadioGroup.labels[focusRadioGroup.checked]);
    			camFollow.setPosition(point.x, point.y);
    			FlxG.camera.target = camFollow;
    		}
    		focusRadioGroup.radios[0].label = 'Opponent';
    		focusRadioGroup.radios[1].label = 'Boyfriend';
    		focusRadioGroup.radios[2].label = 'Girlfriend';

    		for (radio in focusRadioGroup.radios)
    			radio.text.size = 11;

    		focusRadioGroup.cameras = [camHUD];
    		add(focusRadioGroup);

    		lowQualityCheckbox = new PsychUICheckBox(FlxG.width - 240, FlxG.height - 36, 'Can see Low Quality Sprites?', 90);
    		lowQualityCheckbox.cameras = [camHUD];
    		lowQualityCheckbox.onClick = visibilityFilterUpdate;
    		lowQualityCheckbox.checked = false;
    		add(lowQualityCheckbox);

    		highQualityCheckbox = new PsychUICheckBox(FlxG.width - 120, FlxG.height - 36, 'Can see High Quality Sprites?', 90);
    		highQualityCheckbox.cameras = [camHUD];
    		highQualityCheckbox.onClick = visibilityFilterUpdate;
    		highQualityCheckbox.checked = true;
    		add(highQualityCheckbox);
    		visibilityFilterUpdate();

    		posTxt = new FlxText(0, 50, 500, 'X: 0\nY: 0', 24);
    		posTxt.setFormat(Paths.font('vcr.ttf'), 24, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		posTxt.borderSize = 2;
    		posTxt.cameras = [camHUD];
    		posTxt.screenCenter(X);
    		posTxt.visible = false;
    		add(posTxt);

    		outputTxt = new FlxText(0, 0, 800, '', 24);
    		outputTxt.alignment = CENTER;
    		outputTxt.borderStyle = OUTLINE_FAST;
    		outputTxt.borderSize = 1;
    		outputTxt.cameras = [camHUD];
    		outputTxt.screenCenter();
    		outputTxt.alpha = 0;
    		add(outputTxt);
    	}
    function showOutput(txt:String, isError:Bool = false)
    	{
    		outputTxt.color = isError ? FlxColor.RED : FlxColor.WHITE;
    		outputTxt.text = txt;
    		outputTime = 3;

    		if(isError) FlxG.sound.play(Paths.sound('cancelMenu'), 0.4);
    		else FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
    	}
    function spriteCreatePopup()
    	{
    		createPopup = new FlxSpriteGroup();
    		createPopup.cameras = [camHUD];

    		var bg:FlxSprite = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
    		bg.alpha = 0.6;
    		bg.scale.set(300, 240);
    		bg.updateHitbox();
    		bg.screenCenter();
    		createPopup.add(bg);

    		var txt:FlxText = new FlxText(0, bg.y + 10, 180, 'New Sprite', 24);
    		txt.screenCenter(X);
    		txt.alignment = CENTER;
    		createPopup.add(txt);

    		var btnY = 320;
    		var btn:PsychUIButton = new PsychUIButton(0, btnY, 'No Animation', function() loadImage('sprite'));
    		btn.screenCenter(X);
    		createPopup.add(btn);

    		btnY += 50;
    		var btn:PsychUIButton = new PsychUIButton(0, btnY, 'Animated', function() loadImage('animatedSprite'));
    		btn.screenCenter(X);
    		createPopup.add(btn);

    		btnY += 50;
    		var btn:PsychUIButton = new PsychUIButton(0, btnY, 'Solid Color', function() {
    			var meta:StageEditorMetaSprite = new StageEditorMetaSprite({type: 'square', scale: [200, 200], name: findUnoccupiedName()}, new ModchartSprite());
    			meta.sprite.makeGraphic(1, 1, FlxColor.WHITE);
    			meta.sprite.scale.set(200, 200);
    			meta.sprite.updateHitbox();
    			meta.sprite.screenCenter();
    			insertMeta(meta);
    		});
    		btn.screenCenter(X);
    		createPopup.add(btn);
    		add(createPopup);
    		createPopup.visible = createPopup.active = false;
    	}
    function tryLoadImage(spr:StageEditorMetaSprite, imgPath:String)
    	{
    		if(spr == null || StageData.reservedNames.contains(spr.type) || spr.type == 'square' || imgPath == null) return;

    		spr.image = imgPath;
    		updateSelectedUI();
    	}
    override function update(elapsed:Float)
    	{
    		if(createPopup.visible && (FlxG.mouse.justPressedRight || (FlxG.mouse.justPressed && !FlxG.mouse.overlaps(createPopup, camHUD))))
    			createPopup.visible = createPopup.active = false;

    		for (basic in stageSprites)
    			basic.update(curFilters, elapsed);

    		super.update(elapsed);

    		outputTime = Math.max(0, outputTime - elapsed);
    		outputTxt.alpha = outputTime;

    		if(PsychUIInputText.focusOn != null) return;

    		if(FlxG.keys.justPressed.ESCAPE)
    		{
    			if(!unsavedProgress)
    			{
    				MusicBeatState.switchState(new states.editors.MasterEditorMenu());
    				FlxG.sound.playMusic(Paths.music('freakyMenu'));
    			}
    			else openSubState(new ExitConfirmationPrompt());
    			return;
    		}

    		if(FlxG.keys.justPressed.W)
    		{
    			spriteListRadioGroup.checked = FlxMath.wrap(spriteListRadioGroup.checked - 1, 0, spriteListRadioGroup.labels.length-1);
    			trace(spriteListRadioGroup.checked);
    			checkUIOnObject();
    			updateSelectedUI();
    		}
    		else if(FlxG.keys.justPressed.S)
    		{
    			spriteListRadioGroup.checked = FlxMath.wrap(spriteListRadioGroup.checked + 1, 0, spriteListRadioGroup.labels.length-1);
    			trace(spriteListRadioGroup.checked);
    			checkUIOnObject();
    			updateSelectedUI();
    		}

    		if(FlxG.keys.justPressed.F1 || (helpBg.visible && FlxG.keys.justPressed.ESCAPE))
    		{
    			helpBg.visible = !helpBg.visible;
    			helpTexts.visible = helpBg.visible;
    		}

    		#if FLX_DEBUG
    		if(FlxG.keys.justPressed.F3)
    		#else
    		if(FlxG.keys.justPressed.F2)
    		#end
    		{
    			UI_box.visible = !UI_box.visible;
    			UI_box.active = !UI_box.active;

    			var objs = [UI_stagebox, spriteListRadioGroup, spriteList_box];
    			for (obj in objs)
    			{
    				obj.visible = UI_box.visible;
    				if(!(obj is FlxText)) obj.active = UI_box.active;
    			}
    			spriteListRadioGroup.updateRadioItems();
    		}

    		if(FlxG.keys.justPressed.F12)
    			showSelectionQuad = !showSelectionQuad;

    		var shiftMult:Float = 1;
    		var ctrlMult:Float = 1;
    		if(FlxG.keys.pressed.SHIFT) shiftMult = 4;
    		if(FlxG.keys.pressed.CONTROL) ctrlMult = 0.25;

    		// CAMERA CONTROLS
    		var camX:Float = 0;
    		var camY:Float = 0;
    		var camMove:Float = elapsed * 500 * shiftMult * ctrlMult;
    		if (FlxG.keys.pressed.J) camX -= camMove;
    		if (FlxG.keys.pressed.K) camY += camMove;
    		if (FlxG.keys.pressed.L) camX += camMove;
    		if (FlxG.keys.pressed.I) camY -= camMove;

    		if(camX != 0 || camY != 0)
    		{
    			FlxG.camera.scroll.x += camX;
    			FlxG.camera.scroll.y += camY;
    			if(FlxG.camera.target != null) FlxG.camera.target = null;
    			if(focusRadioGroup.checked > -1) focusRadioGroup.checked = -1;
    		}

    		var lastZoom = FlxG.camera.zoom;
    		if(FlxG.keys.justPressed.R && !FlxG.keys.pressed.CONTROL)
    			FlxG.camera.zoom = stageJson.defaultZoom;
    		else if (FlxG.keys.pressed.E && FlxG.camera.zoom < maxZoom)
    			FlxG.camera.zoom = Math.min(maxZoom, FlxG.camera.zoom + elapsed * FlxG.camera.zoom * shiftMult * ctrlMult);
    		else if (FlxG.keys.pressed.Q && FlxG.camera.zoom > minZoom)
    			FlxG.camera.zoom = Math.max(minZoom, FlxG.camera.zoom - elapsed * FlxG.camera.zoom * shiftMult * ctrlMult);

    		// SPRITE X/Y
    		var shiftMult:Float = 1;
    		var ctrlMult:Float = 1;
    		if(FlxG.keys.pressed.SHIFT) shiftMult = 4;
    		if(FlxG.keys.pressed.CONTROL) ctrlMult = 0.2;

    		var moveX:Float = 0;
    		var moveY:Float = 0;
    		if (FlxG.keys.justPressed.LEFT) moveX -= 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.RIGHT) moveX += 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.UP) moveY -= 5 * shiftMult * ctrlMult;
    		if (FlxG.keys.justPressed.DOWN) moveY += 5 * shiftMult * ctrlMult;

    		if(FlxG.mouse.pressedRight && (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0))
    		{
    			moveX += FlxG.mouse.deltaScreenX * ctrlMult;
    			moveY += FlxG.mouse.deltaScreenY * ctrlMult;
    			_updateCamera();
    		}

    		if(moveX != 0 || moveY != 0)
    		{
    			var selected:Int = spriteListRadioGroup.checked;
    			if(selected < 0) return;

    			var spr = stageSprites[spriteListRadioGroup.labels.length - selected - 1];
    			if(spr != null)
    			{
    				var displayX:Float, displayY:Float;
    				spr.x = displayX = Math.round(spr.x + moveX);
    				spr.y = displayY = Math.round(spr.y + moveY);
    				var char:Character = cast spr.sprite;
    				switch(spr.type)
    				{
    					case 'boyfriend':
    						stageJson.boyfriend[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.boyfriend[1] = displayY = spr.y - char.positionArray[1];
    					case 'gf':
    						stageJson.girlfriend[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.girlfriend[1] = displayY = spr.y - char.positionArray[1];
    					case 'dad':
    						stageJson.opponent[0] = displayX = spr.x - char.positionArray[0];
    						stageJson.opponent[1] = displayY = spr.y - char.positionArray[1];
    				}
    				posTxt.text = 'X: $displayX\nY: $displayY';
    			}
    		}
    	}
    function updateSelectedUI()
    	{
    		posTxt.visible = false;
    		var selected = getSelected(false);
    		if(selected == null) return;

    		var displayX:Float = Math.round(selected.x);
    		var displayY:Float = Math.round(selected.y);

    		var char:Character = cast selected.sprite;
    		if(char != null)
    		{
    			displayX -= char.positionArray[0];
    			displayY -= char.positionArray[1];
    		}

    		posTxt.text = 'X: $displayX\nY: $displayY';
    		posTxt.visible = true;

    		var selected = getSelected();
    		if(selected == null) return;

    		// Texts/Input Texts
    		colorInputText.text = selected.color;
    		nameInputText.text = selected.name;
    		imgTxt.text = 'Image: ' + selected.image;

    		// Steppers
    		if (selected.type != 'square')
    		{
    			scaleStepperX.decimals = scaleStepperY.decimals = 2;
    			scaleStepperX.max = scaleStepperY.max = 10;
    			scaleStepperX.min = scaleStepperY.min = 0.05;
    			scaleStepperX.step = scaleStepperY.step = 0.05;
    		}
    		else
    		{
    			scaleStepperX.decimals = scaleStepperY.decimals = 0;
    			scaleStepperX.max = scaleStepperY.max = 10000;
    			scaleStepperX.min = scaleStepperY.min = 50;
    			scaleStepperX.step = scaleStepperY.step = 50;
    		}
    		scaleStepperX.value = selected.scale[0];
    		scaleStepperY.value = selected.scale[1];
    		scrollStepperX.value = selected.scroll[0];
    		scrollStepperY.value = selected.scroll[1];
    		angleStepper.value = selected.angle;
    		alphaStepper.value = selected.alpha;

    		// Checkboxes
    		antialiasingCheckbox.checked = selected.antialiasing;
    		flipXCheckBox.checked = selected.flipX;
    		flipYCheckBox.checked = selected.flipY;
    		lowQualityCheckbox.checked = (selected.filters & LOW_QUALITY) == LOW_QUALITY;
    		highQualityCheckbox.checked = (selected.filters & HIGH_QUALITY) == HIGH_QUALITY;
    	}
    function updateSpriteList()
    	{
    		for (spr in stageSprites)
    			if(spr != null && !StageData.reservedNames.contains(spr.type))
    				spr.sprite = FlxDestroyUtil.destroy(spr.sprite);

    		stageSprites = [];
    		var list:Map<String, FlxSprite> = [];
    		if(stageJson.objects != null && stageJson.objects.length > 0)
    		{
    			list = StageData.addObjectsToState(stageJson.objects, gf, dad, boyfriend, null, true);
    			for (key => spr in list)
    				stageSprites[spr.ID] = new StageEditorMetaSprite(stageJson.objects[spr.ID], spr);

    			/*for (num => spr in stageSprites)
    				trace('$num: ${spr.type}, ${spr.name}');*/
    		}

    		for (character in ['gf', 'dad', 'boyfriend'])
    			if(!list.exists(character))
    				stageSprites.push(new StageEditorMetaSprite({type: character}, Reflect.field(this, character)));

    		updateSpriteListRadio();
    	}
    function updateSpriteListRadio()
    	{
    		var _sel:String = (spriteListRadioGroup.checkedRadio != null ? spriteListRadioGroup.checkedRadio.label : null);
    		var nameList:Array<String> = [];
    		for (spr in stageSprites)
    		{
    			if(spr == null) continue;

    			switch(spr.type)
    			{
    				case 'gf':
    					nameList.push('- Girlfriend -');
    				case 'boyfriend':
    					nameList.push('- Boyfriend -');
    				case 'dad':
    					nameList.push('- Opponent -');
    				default:
    					nameList.push(spr.name);
    			}
    		}
    		nameList.reverse();

    		spriteListRadioGroup.labels = nameList;
    		for (radio in spriteListRadioGroup.radios)
    		{
    			if(radio.label == _sel)
    			{
    				spriteListRadioGroup.checkedRadio = radio;
    				break;
    			}
    		}

    		final maxNum:Int = 19;
    		spriteList_box.resize(250, Std.int(Math.min(maxNum, spriteListRadioGroup.labels.length) * 25 + 35));
    	}
    function updateStageDataUI()
    	{
    		//input texts
    		uiInputText.text = (stageJson.stageUI != null ? stageJson.stageUI : '');
    		//checkboxes
    		hideGirlfriendCheckbox.checked = (stageJson.hide_girlfriend);
    		gf.visible = !hideGirlfriendCheckbox.checked;
    		//steppers
    		zoomStepper.value = FlxG.camera.zoom = stageJson.defaultZoom;

    		if(stageJson.camera_speed != null) cameraSpeedStepper.value = stageJson.camera_speed;
    		else cameraSpeedStepper.value = 1;
    		FlxG.camera.followLerp = 0.04 * cameraSpeedStepper.value;

    		if(stageJson.camera_opponent != null && stageJson.camera_opponent.length > 1)
    		{
    			camDadStepperX.value = stageJson.camera_opponent[0];
    			camDadStepperY.value = stageJson.camera_opponent[1];
    		}
    		else camDadStepperX.value = camDadStepperY.value = 0;

    		if(stageJson.camera_girlfriend != null && stageJson.camera_girlfriend.length > 1)
    		{
    			camGfStepperX.value = stageJson.camera_girlfriend[0];
    			camGfStepperY.value = stageJson.camera_girlfriend[1];
    		}
    		else camGfStepperX.value = camGfStepperY.value = 0;

    		if(stageJson.camera_boyfriend != null && stageJson.camera_boyfriend.length > 1)
    		{
    			camBfStepperX.value = stageJson.camera_boyfriend[0];
    			camBfStepperY.value = stageJson.camera_boyfriend[1];
    		}
    		else camBfStepperX.value = camBfStepperY.value = 0;

    		if(focusRadioGroup.checked > -1)
    		{
    			var point = focusOnTarget(focusRadioGroup.labels[focusRadioGroup.checked]);
    			camFollow.setPosition(point.x, point.y);
    		}
    		loadJsonAssetDirectory();
    	}
}
