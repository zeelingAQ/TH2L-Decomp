package gameplay;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 /home/user/psych-1.0.4/source/states/PlayState.hx 的同名方法（逐字搬运，未做语义改写）。
// 命中 57 / 92，未命中 35（见文件尾 TODO）。

class PlayStateBase {
    	function set_songSpeed(value:Float):Float
    	{
    		if(generatedMusic)
    		{
    			var ratio:Float = value / songSpeed; //funny word huh
    			if(ratio != 1)
    			{
    				for (note in notes.members) note.resizeByRatio(ratio);
    				for (note in unspawnNotes) note.resizeByRatio(ratio);
    			}
    		}
    		songSpeed = value;
    		noteKillOffset = Math.max(Conductor.stepCrochet, 350 / songSpeed * playbackRate);
    		return value;
    	}

    	function set_playbackRate(value:Float):Float
    	{
    		#if FLX_PITCH
    		if(generatedMusic)
    		{
    			vocals.pitch = value;
    			opponentVocals.pitch = value;
    			FlxG.sound.music.pitch = value;
    
    			var ratio:Float = playbackRate / value; //funny word huh
    			if(ratio != 1)
    			{
    				for (note in notes.members) note.resizeByRatio(ratio);
    				for (note in unspawnNotes) note.resizeByRatio(ratio);
    			}
    		}
    		playbackRate = value;
    		FlxG.animationTimeScale = value;
    		Conductor.offset = Reflect.hasField(PlayState.SONG, 'offset') ? (PlayState.SONG.offset / value) : 0;
    		Conductor.safeZoneOffset = (ClientPrefs.data.safeFrames / 60) * 1000 * value;
    		#if VIDEOS_ALLOWED
    		if(videoCutscene != null && videoCutscene.videoSprite != null) videoCutscene.videoSprite.bitmap.rate = value;
    		#end
    		setOnScripts('playbackRate', playbackRate);
    		#else
    		playbackRate = 1.0; // ensuring -Crow
    		#end
    		return playbackRate;
    	}

    	public function addTextToDebug(text:String, color:FlxColor) {
    		var newText:psychlua.DebugLuaText = luaDebugGroup.recycle(psychlua.DebugLuaText);
    		newText.text = text;
    		newText.color = color;
    		newText.disableTime = 6;
    		newText.alpha = 1;
    		newText.setPosition(10, 8 - newText.height);
    
    		luaDebugGroup.forEachAlive(function(spr:psychlua.DebugLuaText) {
    			spr.y += newText.height + 2;
    		});
    		luaDebugGroup.add(newText);
    
    		Sys.println(text);
    	}

    	public function addCharacterToList(newCharacter:String, type:Int) {
    		switch(type) {
    			case 0:
    				if(!boyfriendMap.exists(newCharacter)) {
    					var newBoyfriend:Character = new Character(0, 0, newCharacter, true);
    					boyfriendMap.set(newCharacter, newBoyfriend);
    					boyfriendGroup.add(newBoyfriend);
    					startCharacterPos(newBoyfriend);
    					newBoyfriend.alpha = 0.00001;
    					startCharacterScripts(newBoyfriend.curCharacter);
    				}
    
    			case 1:
    				if(!dadMap.exists(newCharacter)) {
    					var newDad:Character = new Character(0, 0, newCharacter);
    					dadMap.set(newCharacter, newDad);
    					dadGroup.add(newDad);
    					startCharacterPos(newDad, true);
    					newDad.alpha = 0.00001;
    					startCharacterScripts(newDad.curCharacter);
    				}
    
    			case 2:
    				if(gf != null && !gfMap.exists(newCharacter)) {
    					var newGf:Character = new Character(0, 0, newCharacter);
    					newGf.scrollFactor.set(0.95, 0.95);
    					gfMap.set(newCharacter, newGf);
    					gfGroup.add(newGf);
    					startCharacterPos(newGf);
    					newGf.alpha = 0.00001;
    					startCharacterScripts(newGf.curCharacter);
    				}
    		}
    	}

    	function startCharacterScripts(name:String)
    	{
    		// Lua
    		#if LUA_ALLOWED
    		var doPush:Bool = false;
    		var luaFile:String = 'characters/$name.lua';
    		#if MODS_ALLOWED
    		var replacePath:String = Paths.modFolders(luaFile);
    		if(FileSystem.exists(replacePath))
    		{
    			luaFile = replacePath;
    			doPush = true;
    		}
    		else
    		{
    			luaFile = Paths.getSharedPath(luaFile);
    			if(FileSystem.exists(luaFile))
    				doPush = true;
    		}
    		#else
    		luaFile = Paths.getSharedPath(luaFile);
    		if(Assets.exists(luaFile)) doPush = true;
    		#end
    
    		if(doPush)
    		{
    			for (script in luaArray)
    			{
    				if(script.scriptName == luaFile)
    				{
    					doPush = false;
    					break;
    				}
    			}
    			if(doPush) new FunkinLua(luaFile);
    		}
    		#end
    
    		// HScript
    		#if HSCRIPT_ALLOWED
    		var doPush:Bool = false;
    		var scriptFile:String = 'characters/' + name + '.hx';
    		#if MODS_ALLOWED
    		var replacePath:String = Paths.modFolders(scriptFile);
    		if(FileSystem.exists(replacePath))
    		{
    			scriptFile = replacePath;
    			doPush = true;
    		}
    		else
    		#end
    		{
    			scriptFile = Paths.getSharedPath(scriptFile);
    			if(FileSystem.exists(scriptFile))
    				doPush = true;
    		}
    
    		if(doPush)
    		{
    			if(Iris.instances.exists(scriptFile))
    				doPush = false;
    
    			if(doPush) initHScript(scriptFile);
    		}
    		#end
    	}

    	public function getLuaObject(tag:String):Dynamic
    		return variables.get(tag);
    
    	function startCharacterPos(char:Character, ?gfCheck:Bool = false) {
    		if(gfCheck && char.curCharacter.startsWith('gf')) { //IF DAD IS GIRLFRIEND, HE GOES TO HER POSITION
    			char.setPosition(GF_X, GF_Y);
    			char.scrollFactor.set(0.95, 0.95);
    			char.danceEveryNumBeats = 2;
    		}
    		char.x += char.positionArray[0];
    		char.y += char.positionArray[1];
    	}

    	function startCharacterPos(char:Character, ?gfCheck:Bool = false) {
    		if(gfCheck && char.curCharacter.startsWith('gf')) { //IF DAD IS GIRLFRIEND, HE GOES TO HER POSITION
    			char.setPosition(GF_X, GF_Y);
    			char.scrollFactor.set(0.95, 0.95);
    			char.danceEveryNumBeats = 2;
    		}
    		char.x += char.positionArray[0];
    		char.y += char.positionArray[1];
    	}

    	function eventPushed(event:EventNote) {
    		eventPushedUnique(event);
    		if(eventsPushed.contains(event.event)) {
    			return;
    		}
    
    		stagesFunc(function(stage:BaseStage) stage.eventPushed(event));
    		eventsPushed.push(event.event);
    	}

    	function eventEarlyTrigger(event:EventNote):Float {
    		var returnedValue:Null<Float> = callOnScripts('eventEarlyTrigger', [event.event, event.value1, event.value2, event.strumTime], true);
    		if(returnedValue != null && returnedValue != 0) {
    			return returnedValue;
    		}
    
    		switch(event.event) {
    			case 'Kill Henchmen': //Better timing so that the kill sound matches the beat intended
    				return 280; //Plays 280ms before the actual position
    		}
    		return 0;
    	}

    	function makeEvent(event:Array<Dynamic>, i:Int)
    	{
    		var subEvent:EventNote = {
    			strumTime: event[0] + ClientPrefs.data.noteOffset,
    			event: event[1][i][0],
    			value1: event[1][i][1],
    			value2: event[1][i][2]
    		};
    		eventNotes.push(subEvent);
    		eventPushed(subEvent);
    		callOnScripts('onEventPushed', [subEvent.event, subEvent.value1 != null ? subEvent.value1 : '', subEvent.value2 != null ? subEvent.value2 : '', subEvent.strumTime]);
    	}

    	private function generateStaticArrows(player:Int):Void
    	{
    		var strumLineX:Float = ClientPrefs.data.middleScroll ? STRUM_X_MIDDLESCROLL : STRUM_X;
    		var strumLineY:Float = ClientPrefs.data.downScroll ? (FlxG.height - 150) : 50;
    		for (i in 0...4)
    		{
    			// FlxG.log.add(i);
    			var targetAlpha:Float = 1;
    			if (player < 1)
    			{
    				if(!ClientPrefs.data.opponentStrums) targetAlpha = 0;
    				else if(ClientPrefs.data.middleScroll) targetAlpha = 0.35;
    			}
    
    			var babyArrow:StrumNote = new StrumNote(strumLineX, strumLineY, i, player);
    			babyArrow.downScroll = ClientPrefs.data.downScroll;
    			if (!isStoryMode && !skipArrowStartTween)
    			{
    				//babyArrow.y -= 10;
    				babyArrow.alpha = 0;
    				FlxTween.tween(babyArrow, {/*y: babyArrow.y + 10,*/ alpha: targetAlpha}, 1, {ease: FlxEase.circOut, startDelay: 0.5 + (0.2 * i)});
    			}
    			else babyArrow.alpha = targetAlpha;
    
    			if (player == 1)
    				playerStrums.add(babyArrow);
    			else
    			{
    				if(ClientPrefs.data.middleScroll)
    				{
    					babyArrow.x += 310;
    					if(i > 1) { //Up and Right
    						babyArrow.x += FlxG.width / 2 + 25;
    					}
    				}
    				opponentStrums.add(babyArrow);
    			}
    
    			strumLineNotes.add(babyArrow);
    			babyArrow.playerPosition();
    		}
    	}

    	function cacheCountdown()
    	{
    		var introAssets:Map<String, Array<String>> = new Map<String, Array<String>>();
    		var introImagesArray:Array<String> = switch(stageUI) {
    			case "pixel": ['pixelUI/ready-pixel', 'pixelUI/set-pixel', 'pixelUI/date-pixel'];
    			case "normal": ["ready", "set" ,"go"];
    			default: ['${uiPrefix}UI/ready${uiPostfix}', '${uiPrefix}UI/set${uiPostfix}', '${uiPrefix}UI/go${uiPostfix}'];
    		}
    		introAssets.set(stageUI, introImagesArray);
    		var introAlts:Array<String> = introAssets.get(stageUI);
    		for (asset in introAlts) Paths.image(asset);
    
    		Paths.sound('intro3' + introSoundsSuffix);
    		Paths.sound('intro2' + introSoundsSuffix);
    		Paths.sound('intro1' + introSoundsSuffix);
    		Paths.sound('introGo' + introSoundsSuffix);
    	}

    	public function startCountdown()
    	{
    		if(startedCountdown) {
    			callOnScripts('onStartCountdown');
    			return false;
    		}
    
    		seenCutscene = true;
    		inCutscene = false;
    		var ret:Dynamic = callOnScripts('onStartCountdown', null, true);
    		if(ret != LuaUtils.Function_Stop) {
    			if (skipCountdown || startOnTime > 0) skipArrowStartTween = true;
    
    			canPause = true;
    			generateStaticArrows(0);
    			generateStaticArrows(1);
    			for (i in 0...playerStrums.length) {
    				setOnScripts('defaultPlayerStrumX' + i, playerStrums.members[i].x);
    				setOnScripts('defaultPlayerStrumY' + i, playerStrums.members[i].y);
    			}
    			for (i in 0...opponentStrums.length) {
    				setOnScripts('defaultOpponentStrumX' + i, opponentStrums.members[i].x);
    				setOnScripts('defaultOpponentStrumY' + i, opponentStrums.members[i].y);
    				//if(ClientPrefs.data.middleScroll) opponentStrums.members[i].visible = false;
    			}
    
    			startedCountdown = true;
    			Conductor.songPosition = -Conductor.crochet * 5 + Conductor.offset;
    			setOnScripts('startedCountdown', true);
    			callOnScripts('onCountdownStarted');
    
    			var swagCounter:Int = 0;
    			if (startOnTime > 0) {
    				clearNotesBefore(startOnTime);
    				setSongTime(startOnTime - 350);
    				return true;
    			}
    			else if (skipCountdown)
    			{
    				setSongTime(0);
    				return true;
    			}
    			moveCameraSection();
    
    			startTimer = new FlxTimer().start(Conductor.crochet / 1000 / playbackRate, function(tmr:FlxTimer)
    			{
    				characterBopper(tmr.loopsLeft);
    
    				var introAssets:Map<String, Array<String>> = new Map<String, Array<String>>();
    				var introImagesArray:Array<String> = switch(stageUI) {
    					case "pixel": ['pixelUI/ready-pixel', 'pixelUI/set-pixel', 'pixelUI/date-pixel'];
    					case "normal": ["ready", "set" ,"go"];
    					default: ['${uiPrefix}UI/ready${uiPostfix}', '${uiPrefix}UI/set${uiPostfix}', '${uiPrefix}UI/go${uiPostfix}'];
    				}
    				introAssets.set(stageUI, introImagesArray);
    
    				var introAlts:Array<String> = introAssets.get(stageUI);
    				var antialias:Bool = (ClientPrefs.data.antialiasing && !isPixelStage);
    				var tick:Countdown = THREE;
    
    				switch (swagCounter)
    				{
    					case 0:
    						FlxG.sound.play(Paths.sound('intro3' + introSoundsSuffix), 0.6);
    						tick = THREE;
    					case 1:
    						countdownReady = createCountdownSprite(introAlts[0], antialias);
    						FlxG.sound.play(Paths.sound('intro2' + introSoundsSuffix), 0.6);
    						tick = TWO;
    					case 2:
    						countdownSet = createCountdownSprite(introAlts[1], antialias);
    						FlxG.sound.play(Paths.sound('intro1' + introSoundsSuffix), 0.6);
    						tick = ONE;
    					case 3:
    						countdownGo = createCountdownSprite(introAlts[2], antialias);
    						FlxG.sound.play(Paths.sound('introGo' + introSoundsSuffix), 0.6);
    						tick = GO;
    					case 4:
    						tick = START;
    				}
    
    				if(!skipArrowStartTween)
    				{
    					notes.forEachAlive(function(note:Note) {
    						if(ClientPrefs.data.opponentStrums || note.mustPress)
    						{
    							note.copyAlpha = false;
    							note.alpha = note.multAlpha;
    							if(ClientPrefs.data.middleScroll && !note.mustPress)
    								note.alpha *= 0.35;
    						}
    					});
    				}
    
    				stagesFunc(function(stage:BaseStage) stage.countdownTick(tick, swagCounter));
    				callOnLuas('onCountdownTick', [swagCounter]);
    				callOnHScript('onCountdownTick', [tick, swagCounter]);
    
    				swagCounter += 1;
    			}, 5);
    		}
    		return true;
    	}

    	public function addBehindGF(obj:FlxBasic)
    	{
    		insert(members.indexOf(gfGroup), obj);
    	}

    	public function addBehindBF(obj:FlxBasic)
    	{
    		insert(members.indexOf(boyfriendGroup), obj);
    	}

    	public function addBehindDad(obj:FlxBasic)
    	{
    		insert(members.indexOf(dadGroup), obj);
    	}

    	public function clearNotesBefore(time:Float)
    	{
    		var i:Int = unspawnNotes.length - 1;
    		while (i >= 0) {
    			var daNote:Note = unspawnNotes[i];
    			if(daNote.strumTime - 350 < time)
    			{
    				daNote.active = false;
    				daNote.visible = false;
    				daNote.ignoreNote = true;
    
    				daNote.kill();
    				unspawnNotes.remove(daNote);
    				daNote.destroy();
    			}
    			--i;
    		}
    
    		i = notes.length - 1;
    		while (i >= 0) {
    			var daNote:Note = notes.members[i];
    			if(daNote.strumTime - 350 < time)
    			{
    				daNote.active = false;
    				daNote.visible = false;
    				daNote.ignoreNote = true;
    				invalidateNote(daNote);
    			}
    			--i;
    		}
    	}

    	public function setSongTime(time:Float)
    	{
    		FlxG.sound.music.pause();
    		vocals.pause();
    		opponentVocals.pause();
    
    		FlxG.sound.music.time = time - Conductor.offset;
    		#if FLX_PITCH FlxG.sound.music.pitch = playbackRate; #end
    		FlxG.sound.music.play();
    
    		if (Conductor.songPosition < vocals.length)
    		{
    			vocals.time = time - Conductor.offset;
    			#if FLX_PITCH vocals.pitch = playbackRate; #end
    			vocals.play();
    		}
    		else vocals.pause();
    
    		if (Conductor.songPosition < opponentVocals.length)
    		{
    			opponentVocals.time = time - Conductor.offset;
    			#if FLX_PITCH opponentVocals.pitch = playbackRate; #end
    			opponentVocals.play();
    		}
    		else opponentVocals.pause();
    		Conductor.songPosition = time;
    	}

    	function startSong():Void
    	{
    		startingSong = false;
    
    		@:privateAccess
    		FlxG.sound.playMusic(inst._sound, 1, false);
    		#if FLX_PITCH FlxG.sound.music.pitch = playbackRate; #end
    		FlxG.sound.music.onComplete = finishSong.bind();
    		vocals.play();
    		opponentVocals.play();
    
    		setSongTime(Math.max(0, startOnTime - 500) + Conductor.offset);
    		startOnTime = 0;
    
    		if(paused) {
    			//trace('Oopsie doopsie! Paused sound');
    			FlxG.sound.music.pause();
    			vocals.pause();
    			opponentVocals.pause();
    		}
    
    		stagesFunc(function(stage:BaseStage) stage.startSong());
    
    		// Song duration in a float, useful for the time left feature
    		songLength = FlxG.sound.music.length;
    		FlxTween.tween(timeBar, {alpha: 1}, 0.5, {ease: FlxEase.circOut});
    		FlxTween.tween(timeTxt, {alpha: 1}, 0.5, {ease: FlxEase.circOut});
    
    		#if DISCORD_ALLOWED
    		// Updating Discord Rich Presence (with Time Left)
    		if(autoUpdateRPC) DiscordClient.changePresence(detailsText, SONG.song + " (" + storyDifficultyText + ")", iconP2.getCharacter(), true, songLength);
    		#end
    		setOnScripts('songLength', songLength);
    		callOnScripts('onSongStart');
    	}

    	function startAndEnd()
    	{
    		if(endingSong)
    			endSong();
    		else
    			startCountdown();
    	}

    	public function finishSong(?ignoreNoteOffset:Bool = false):Void
    	{
    		updateTime = false;
    		FlxG.sound.music.volume = 0;
    
    		vocals.volume = 0;
    		vocals.pause();
    		opponentVocals.volume = 0;
    		opponentVocals.pause();
    
    		if(ClientPrefs.data.noteOffset <= 0 || ignoreNoteOffset) {
    			endCallback();
    		} else {
    			finishTimer = new FlxTimer().start(ClientPrefs.data.noteOffset / 1000, function(tmr:FlxTimer) {
    				endCallback();
    			});
    		}
    	}

    	public function endSong()
    	{
    		//Should kill you if you tried to cheat
    		if(!startingSong)
    		{
    			notes.forEachAlive(function(daNote:Note)
    			{
    				if(daNote.strumTime < songLength - Conductor.safeZoneOffset)
    					health -= 0.05 * healthLoss;
    			});
    			for (daNote in unspawnNotes)
    			{
    				if(daNote != null && daNote.strumTime < songLength - Conductor.safeZoneOffset)
    					health -= 0.05 * healthLoss;
    			}
    
    			if(doDeathCheck()) {
    				return false;
    			}
    		}
    
    		timeBar.visible = false;
    		timeTxt.visible = false;
    		canPause = false;
    		endingSong = true;
    		camZooming = false;
    		inCutscene = false;
    		updateTime = false;
    
    		deathCounter = 0;
    		seenCutscene = false;
    
    		#if ACHIEVEMENTS_ALLOWED
    		var weekNoMiss:String = WeekData.getWeekFileName() + '_nomiss';
    		checkForAchievement([weekNoMiss, 'ur_bad', 'ur_good', 'hype', 'two_keys', 'toastie' #if BASE_GAME_FILES, 'debugger' #end]);
    		#end
    
    		var ret:Dynamic = callOnScripts('onEndSong', null, true);
    		if(ret != LuaUtils.Function_Stop && !transitioning)
    		{
    			#if !switch
    			var percent:Float = ratingPercent;
    			if(Math.isNaN(percent)) percent = 0;
    			Highscore.saveScore(Song.loadedSongName, songScore, storyDifficulty, percent);
    			#end
    			playbackRate = 1;
    
    			if (chartingMode)
    			{
    				openChartEditor();
    				return false;
    			}
    
    			if (isStoryMode)
    			{
    				campaignScore += songScore;
    				campaignMisses += songMisses;
    
    				storyPlaylist.remove(storyPlaylist[0]);
    
    				if (storyPlaylist.length <= 0)
    				{
    					Mods.loadTopMod();
    					FlxG.sound.playMusic(Paths.music('freakyMenu'));
    					#if DISCORD_ALLOWED DiscordClient.resetClientID(); #end
    
    					canResync = false;
    					MusicBeatState.switchState(new StoryMenuState());
    
    					// if ()
    					if(!ClientPrefs.getGameplaySetting('practice') && !ClientPrefs.getGameplaySetting('botplay')) {
    						StoryMenuState.weekCompleted.set(WeekData.weeksList[storyWeek], true);
    						Highscore.saveWeekScore(WeekData.getWeekFileName(), campaignScore, storyDifficulty);
    
    						FlxG.save.data.weekCompleted = StoryMenuState.weekCompleted;
    						FlxG.save.flush();
    					}
    					changedDifficulty = false;
    				}
    				else
    				{
    					var difficulty:String = Difficulty.getFilePath();
    
    					trace('LOADING NEXT SONG');
    					trace(Paths.formatToSongPath(PlayState.storyPlaylist[0]) + difficulty);
    
    					FlxTransitionableState.skipNextTransIn = true;
    					FlxTransitionableState.skipNextTransOut = true;
    					prevCamFollow = camFollow;
    
    					Song.loadFromJson(PlayState.storyPlaylist[0] + difficulty, PlayState.storyPlaylist[0]);
    					FlxG.sound.music.stop();
    
    					canResync = false;
    					LoadingState.prepareToSong();
    					LoadingState.loadAndSwitchState(new PlayState(), false, false);
    				}
    			}
    			else
    			{
    				trace('WENT BACK TO FREEPLAY??');
    				Mods.loadTopMod();
    				#if DISCORD_ALLOWED DiscordClient.resetClientID(); #end
    
    				canResync = false;
    				MusicBeatState.switchState(new FreeplayState());
    				FlxG.sound.playMusic(Paths.music('freakyMenu'));
    				changedDifficulty = false;
    			}
    			transitioning = true;
    		}
    		return true;
    	}

    	function resyncVocals():Void
    	{
    		if(finishTimer != null) return;
    
    		trace('resynced vocals at ' + Math.floor(Conductor.songPosition));
    
    		FlxG.sound.music.play();
    		#if FLX_PITCH FlxG.sound.music.pitch = playbackRate; #end
    		Conductor.songPosition = FlxG.sound.music.time + Conductor.offset;
    
    		var checkVocals = [vocals, opponentVocals];
    		for (voc in checkVocals)
    		{
    			if (FlxG.sound.music.time < vocals.length)
    			{
    				voc.time = FlxG.sound.music.time;
    				#if FLX_PITCH voc.pitch = playbackRate; #end
    				voc.play();
    			}
    			else voc.pause();
    		}
    	}

    	public function moveCameraSection(?sec:Null<Int>):Void {
    		if(sec == null) sec = curSection;
    		if(sec < 0) sec = 0;
    
    		if(SONG.notes[sec] == null) return;
    
    		if (gf != null && SONG.notes[sec].gfSection)
    		{
    			moveCameraToGirlfriend();
    			callOnScripts('onMoveCamera', ['gf']);
    			return;
    		}
    
    		var isDad:Bool = (SONG.notes[sec].mustHitSection != true);
    		moveCamera(isDad);
    		if (isDad)
    			callOnScripts('onMoveCamera', ['dad']);
    		else
    			callOnScripts('onMoveCamera', ['boyfriend']);
    	}

    	public function moveCameraToGirlfriend()
    	{
    		camFollow.setPosition(gf.getMidpoint().x, gf.getMidpoint().y);
    		camFollow.x += gf.cameraPosition[0] + girlfriendCameraOffset[0];
    		camFollow.y += gf.cameraPosition[1] + girlfriendCameraOffset[1];
    		tweenCamIn();
    	}

    	public function moveCamera(isDad:Bool)
    	{
    		if(isDad)
    		{
    			if(dad == null) return;
    			camFollow.setPosition(dad.getMidpoint().x + 150, dad.getMidpoint().y - 100);
    			camFollow.x += dad.cameraPosition[0] + opponentCameraOffset[0];
    			camFollow.y += dad.cameraPosition[1] + opponentCameraOffset[1];
    			tweenCamIn();
    		}
    		else
    		{
    			if(boyfriend == null) return;
    			camFollow.setPosition(boyfriend.getMidpoint().x - 100, boyfriend.getMidpoint().y - 100);
    			camFollow.x -= boyfriend.cameraPosition[0] - boyfriendCameraOffset[0];
    			camFollow.y += boyfriend.cameraPosition[1] + boyfriendCameraOffset[1];
    
    			if (songName == 'tutorial' && cameraTwn == null && FlxG.camera.zoom != 1)
    			{
    				cameraTwn = FlxTween.tween(FlxG.camera, {zoom: 1}, (Conductor.stepCrochet * 4 / 1000), {ease: FlxEase.elasticInOut, onComplete:
    					function (twn:FlxTween)
    					{
    						cameraTwn = null;
    					}
    				});
    			}
    		}
    	}

    	private function onKeyPress(event:KeyboardEvent):Void
    	{
    
    		var eventKey:FlxKey = event.keyCode;
    		var key:Int = getKeyFromEvent(keysArray, eventKey);
    
    		if (!controls.controllerMode)
    		{
    			#if debug
    			//Prevents crash specifically on debug without needing to try catch shit
    			@:privateAccess if (!FlxG.keys._keyListMap.exists(eventKey)) return;
    			#end
    
    			if(FlxG.keys.checkStatus(eventKey, JUST_PRESSED)) keyPressed(key);
    		}
    	}

    	private function keyPressed(key:Int)
    	{
    		if(cpuControlled || paused || inCutscene || key < 0 || key >= playerStrums.length || !generatedMusic || endingSong || boyfriend.stunned) return;
    
    		var ret:Dynamic = callOnScripts('onKeyPressPre', [key]);
    		if(ret == LuaUtils.Function_Stop) return;
    
    		// more accurate hit time for the ratings?
    		var lastTime:Float = Conductor.songPosition;
    		if(Conductor.songPosition >= 0) Conductor.songPosition = FlxG.sound.music.time + Conductor.offset;
    
    		// obtain notes that the player can hit
    		var plrInputNotes:Array<Note> = notes.members.filter(function(n:Note):Bool {
    			var canHit:Bool = n != null && !strumsBlocked[n.noteData] && n.canBeHit && n.mustPress && !n.tooLate && !n.wasGoodHit && !n.blockHit;
    			return canHit && !n.isSustainNote && n.noteData == key;
    		});
    		plrInputNotes.sort(sortHitNotes);
    
    		if (plrInputNotes.length != 0) { // slightly faster than doing `> 0` lol
    			var funnyNote:Note = plrInputNotes[0]; // front note
    
    			if (plrInputNotes.length > 1) {
    				var doubleNote:Note = plrInputNotes[1];
    
    				if (doubleNote.noteData == funnyNote.noteData) {
    					// if the note has a 0ms distance (is on top of the current note), kill it
    					if (Math.abs(doubleNote.strumTime - funnyNote.strumTime) < 1.0)
    						invalidateNote(doubleNote);
    					else if (doubleNote.strumTime < funnyNote.strumTime)
    					{
    						// replace the note if its ahead of time (or at least ensure "doubleNote" is ahead)
    						funnyNote = doubleNote;
    					}
    				}
    			}
    			goodNoteHit(funnyNote);
    		}
    		else
    		{
    			if (ClientPrefs.data.ghostTapping)
    				callOnScripts('onGhostTap', [key]);
    			else
    				noteMissPress(key);
    		}
    
    		// Needed for the  "Just the Two of Us" achievement.
    		//									- Shadow Mario
    		if(!keysPressed.contains(key)) keysPressed.push(key);
    
    		//more accurate hit time for the ratings? part 2 (Now that the calculations are done, go back to the time it was before for not causing a note stutter)
    		Conductor.songPosition = lastTime;
    
    		var spr:StrumNote = playerStrums.members[key];
    		if(strumsBlocked[key] != true && spr != null && spr.animation.curAnim.name != 'confirm')
    		{
    			spr.playAnim('pressed');
    			spr.resetAnim = 0;
    		}
    		callOnScripts('onKeyPress', [key]);
    	}

    	private function onKeyRelease(event:KeyboardEvent):Void
    	{
    		var eventKey:FlxKey = event.keyCode;
    		var key:Int = getKeyFromEvent(keysArray, eventKey);
    		if(!controls.controllerMode && key > -1) keyReleased(key);
    	}

    	private function keyReleased(key:Int)
    	{
    		if(cpuControlled || !startedCountdown || paused || key < 0 || key >= playerStrums.length) return;
    
    		var ret:Dynamic = callOnScripts('onKeyReleasePre', [key]);
    		if(ret == LuaUtils.Function_Stop) return;
    
    		var spr:StrumNote = playerStrums.members[key];
    		if(spr != null)
    		{
    			spr.playAnim('static');
    			spr.resetAnim = 0;
    		}
    		callOnScripts('onKeyRelease', [key]);
    	}

    	private function keysCheck():Void
    	{
    		// HOLDING
    		var holdArray:Array<Bool> = [];
    		var pressArray:Array<Bool> = [];
    		var releaseArray:Array<Bool> = [];
    		for (key in keysArray)
    		{
    			holdArray.push(controls.pressed(key));
    			pressArray.push(controls.justPressed(key));
    			releaseArray.push(controls.justReleased(key));
    		}
    
    		// TO DO: Find a better way to handle controller inputs, this should work for now
    		if(controls.controllerMode && pressArray.contains(true))
    			for (i in 0...pressArray.length)
    				if(pressArray[i] && strumsBlocked[i] != true)
    					keyPressed(i);
    
    		if (startedCountdown && !inCutscene && !boyfriend.stunned && generatedMusic)
    		{
    			if (notes.length > 0) {
    				for (n in notes) { // I can't do a filter here, that's kinda awesome
    					var canHit:Bool = (n != null && !strumsBlocked[n.noteData] && n.canBeHit
    						&& n.mustPress && !n.tooLate && !n.wasGoodHit && !n.blockHit);
    
    					if (guitarHeroSustains)
    						canHit = canHit && n.parent != null && n.parent.wasGoodHit;
    
    					if (canHit && n.isSustainNote) {
    						var released:Bool = !holdArray[n.noteData];
    
    						if (!released)
    							goodNoteHit(n);
    					}
    				}
    			}
    
    			if (!holdArray.contains(true) || endingSong)
    				playerDance();
    
    			#if ACHIEVEMENTS_ALLOWED
    			else checkForAchievement(['oversinging']);
    			#end
    		}
    
    		// TO DO: Find a better way to handle controller inputs, this should work for now
    		if((controls.controllerMode || strumsBlocked.contains(true)) && releaseArray.contains(true))
    			for (i in 0...releaseArray.length)
    				if(releaseArray[i] || strumsBlocked[i] == true)
    					keyReleased(i);
    	}

    	public function goodNoteHit(note:Note):Void
    	{
    		if(note.wasGoodHit) return;
    		if(cpuControlled && note.ignoreNote) return;
    
    		var isSus:Bool = note.isSustainNote; //GET OUT OF MY HEAD, GET OUT OF MY HEAD, GET OUT OF MY HEAD
    		var leData:Int = Math.round(Math.abs(note.noteData));
    		var leType:String = note.noteType;
    
    		var result:Dynamic = callOnLuas('goodNoteHitPre', [notes.members.indexOf(note), leData, leType, isSus]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) result = callOnHScript('goodNoteHitPre', [note]);
    
    		if(result == LuaUtils.Function_Stop) return;
    
    		note.wasGoodHit = true;
    
    		if (note.hitsoundVolume > 0 && !note.hitsoundDisabled)
    			FlxG.sound.play(Paths.sound(note.hitsound), note.hitsoundVolume);
    
    		if(!note.hitCausesMiss) //Common notes
    		{
    			if(!note.noAnimation)
    			{
    				var animToPlay:String = singAnimations[Std.int(Math.abs(Math.min(singAnimations.length-1, note.noteData)))] + note.animSuffix;
    
    				var char:Character = boyfriend;
    				var animCheck:String = 'hey';
    				if(note.gfNote)
    				{
    					char = gf;
    					animCheck = 'cheer';
    				}
    
    				if(char != null)
    				{
    					var canPlay:Bool = true;
    					if(note.isSustainNote)
    					{
    						var holdAnim:String = animToPlay + '-hold';
    						if(char.animation.exists(holdAnim)) animToPlay = holdAnim;
    						if(char.getAnimationName() == holdAnim || char.getAnimationName() == holdAnim + '-loop') canPlay = false;
    					}
    	
    					if(canPlay) char.playAnim(animToPlay, true);
    					char.holdTimer = 0;
    
    					if(note.noteType == 'Hey!')
    					{
    						if(char.hasAnimation(animCheck))
    						{
    							char.playAnim(animCheck, true);
    							char.specialAnim = true;
    							char.heyTimer = 0.6;
    						}
    					}
    				}
    			}
    
    			if(!cpuControlled)
    			{
    				var spr = playerStrums.members[note.noteData];
    				if(spr != null) spr.playAnim('confirm', true);
    			}
    			else strumPlayAnim(false, Std.int(Math.abs(note.noteData)), Conductor.stepCrochet * 1.25 / 1000 / playbackRate);
    			vocals.volume = 1;
    
    			if (!note.isSustainNote)
    			{
    				combo++;
    				if(combo > 9999) combo = 9999;
    				popUpScore(note);
    			}
    			var gainHealth:Bool = true; // prevent health gain, *if* sustains are treated as a singular note
    			if (guitarHeroSustains && note.isSustainNote) gainHealth = false;
    			if (gainHealth) health += note.hitHealth * healthGain;
    
    		}
    		else //Notes that count as a miss if you hit them (Hurt notes for example)
    		{
    			if(!note.noMissAnimation)
    			{
    				switch(note.noteType)
    				{
    					case 'Hurt Note':
    						if(boyfriend.hasAnimation('hurt'))
    						{
    							boyfriend.playAnim('hurt', true);
    							boyfriend.specialAnim = true;
    						}
    				}
    			}
    
    			noteMiss(note);
    			if(!note.noteSplashData.disabled && !note.isSustainNote) spawnNoteSplashOnNote(note);
    		}
    
    		stagesFunc(function(stage:BaseStage) stage.goodNoteHit(note));
    		var result:Dynamic = callOnLuas('goodNoteHit', [notes.members.indexOf(note), leData, leType, isSus]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) callOnHScript('goodNoteHit', [note]);
    		if(!note.isSustainNote) invalidateNote(note);
    	}

    	function opponentNoteHit(note:Note):Void
    	{
    		var result:Dynamic = callOnLuas('opponentNoteHitPre', [notes.members.indexOf(note), Math.abs(note.noteData), note.noteType, note.isSustainNote]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) result = callOnHScript('opponentNoteHitPre', [note]);
    
    		if(result == LuaUtils.Function_Stop) return;
    
    		if (songName != 'tutorial')
    			camZooming = true;
    
    		if(note.noteType == 'Hey!' && dad.hasAnimation('hey'))
    		{
    			dad.playAnim('hey', true);
    			dad.specialAnim = true;
    			dad.heyTimer = 0.6;
    		}
    		else if(!note.noAnimation)
    		{
    			var char:Character = dad;
    			var animToPlay:String = singAnimations[Std.int(Math.abs(Math.min(singAnimations.length-1, note.noteData)))] + note.animSuffix;
    			if(note.gfNote) char = gf;
    
    			if(char != null)
    			{
    				var canPlay:Bool = true;
    				if(note.isSustainNote)
    				{
    					var holdAnim:String = animToPlay + '-hold';
    					if(char.animation.exists(holdAnim)) animToPlay = holdAnim;
    					if(char.getAnimationName() == holdAnim || char.getAnimationName() == holdAnim + '-loop') canPlay = false;
    				}
    
    				if(canPlay) char.playAnim(animToPlay, true);
    				char.holdTimer = 0;
    			}
    		}
    
    		if(opponentVocals.length <= 0) vocals.volume = 1;
    		strumPlayAnim(true, Std.int(Math.abs(note.noteData)), Conductor.stepCrochet * 1.25 / 1000 / playbackRate);
    		note.hitByOpponent = true;
    		
    		stagesFunc(function(stage:BaseStage) stage.opponentNoteHit(note));
    		var result:Dynamic = callOnLuas('opponentNoteHit', [notes.members.indexOf(note), Math.abs(note.noteData), note.noteType, note.isSustainNote]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) callOnHScript('opponentNoteHit', [note]);
    
    		if (!note.isSustainNote) invalidateNote(note);
    	}

    	function noteMiss(daNote:Note):Void { //You didn't hit the key and let it go offscreen, also used by Hurt Notes
    		//Dupe note remove
    		notes.forEachAlive(function(note:Note) {
    			if (daNote != note && daNote.mustPress && daNote.noteData == note.noteData && daNote.isSustainNote == note.isSustainNote && Math.abs(daNote.strumTime - note.strumTime) < 1)
    				invalidateNote(note);
    		});
    
    		noteMissCommon(daNote.noteData, daNote);
    		stagesFunc(function(stage:BaseStage) stage.noteMiss(daNote));
    		var result:Dynamic = callOnLuas('noteMiss', [notes.members.indexOf(daNote), daNote.noteData, daNote.noteType, daNote.isSustainNote]);
    		if(result != LuaUtils.Function_Stop && result != LuaUtils.Function_StopHScript && result != LuaUtils.Function_StopAll) callOnHScript('noteMiss', [daNote]);
    	}

    	function noteMissPress(direction:Int = 1):Void //You pressed a key when there was no notes to press for this key
    	{
    		if(ClientPrefs.data.ghostTapping) return; //fuck it
    
    		noteMissCommon(direction);
    		FlxG.sound.play(Paths.soundRandom('missnote', 1, 3), FlxG.random.float(0.1, 0.2));
    		stagesFunc(function(stage:BaseStage) stage.noteMissPress(direction));
    		callOnScripts('noteMissPress', [direction]);
    	}

    	function noteMissCommon(direction:Int, note:Note = null)
    	{
    		// score and data
    		var subtract:Float = pressMissDamage;
    		if(note != null) subtract = note.missHealth;
    
    		// GUITAR HERO SUSTAIN CHECK LOL!!!!
    		if (note != null && guitarHeroSustains && note.parent == null) {
    			if(note.tail.length > 0) {
    				note.alpha = 0.35;
    				for(childNote in note.tail) {
    					childNote.alpha = note.alpha;
    					childNote.missed = true;
    					childNote.canBeHit = false;
    					childNote.ignoreNote = true;
    					childNote.tooLate = true;
    				}
    				note.missed = true;
    				note.canBeHit = false;
    
    				//subtract += 0.385; // you take more damage if playing with this gameplay changer enabled.
    				// i mean its fair :p -Crow
    				subtract *= note.tail.length + 1;
    				// i think it would be fair if damage multiplied based on how long the sustain is -[REDACTED]
    			}
    
    			if (note.missed)
    				return;
    		}
    		if (note != null && guitarHeroSustains && note.parent != null && note.isSustainNote) {
    			if (note.missed)
    				return;
    
    			var parentNote:Note = note.parent;
    			if (parentNote.wasGoodHit && parentNote.tail.length > 0) {
    				for (child in parentNote.tail) if (child != note) {
    					child.missed = true;
    					child.canBeHit = false;
    					child.ignoreNote = true;
    					child.tooLate = true;
    				}
    			}
    		}
    
    		if(instakillOnMiss)
    		{
    			vocals.volume = 0;
    			opponentVocals.volume = 0;
    			doDeathCheck(true);
    		}
    
    		var lastCombo:Int = combo;
    		combo = 0;
    
    		health -= subtract * healthLoss;
    		songScore -= 10;
    		if(!endingSong) songMisses++;
    		totalPlayed++;
    		RecalculateRating(true);
    
    		// play character anims
    		var char:Character = boyfriend;
    		if((note != null && note.gfNote) || (SONG.notes[curSection] != null && SONG.notes[curSection].gfSection)) char = gf;
    
    		if(char != null && (note == null || !note.noMissAnimation) && char.hasMissAnimations)
    		{
    			var postfix:String = '';
    			if(note != null) postfix = note.animSuffix;
    
    			var animToPlay:String = singAnimations[Std.int(Math.abs(Math.min(singAnimations.length-1, direction)))] + 'miss' + postfix;
    			char.playAnim(animToPlay, true);
    
    			if(char != gf && lastCombo > 5 && gf != null && gf.hasAnimation('sad'))
    			{
    				gf.playAnim('sad');
    				gf.specialAnim = true;
    			}
    		}
    		vocals.volume = 0;
    	}

    	public function invalidateNote(note:Note):Void {
    		note.kill();
    		notes.remove(note, true);
    		note.destroy();
    	}

    	public function characterBopper(beat:Int):Void
    	{
    		if (gf != null && beat % Math.round(gfSpeed * gf.danceEveryNumBeats) == 0 && !gf.getAnimationName().startsWith('sing') && !gf.stunned)
    			gf.dance();
    		if (boyfriend != null && beat % boyfriend.danceEveryNumBeats == 0 && !boyfriend.getAnimationName().startsWith('sing') && !boyfriend.stunned)
    			boyfriend.dance();
    		if (dad != null && beat % dad.danceEveryNumBeats == 0 && !dad.getAnimationName().startsWith('sing') && !dad.stunned)
    			dad.dance();
    	}

    	public function playerDance():Void
    	{
    		var anim:String = boyfriend.getAnimationName();
    		if(boyfriend.holdTimer > Conductor.stepCrochet * (0.0011 #if FLX_PITCH / FlxG.sound.music.pitch #end) * boyfriend.singDuration && anim.startsWith('sing') && !anim.endsWith('miss'))
    			boyfriend.dance();
    	}

    	function strumPlayAnim(isDad:Bool, id:Int, time:Float) {
    		var spr:StrumNote = null;
    		if(isDad) {
    			spr = opponentStrums.members[id];
    		} else {
    			spr = playerStrums.members[id];
    		}
    
    		if(spr != null) {
    			spr.playAnim('confirm', true);
    			spr.resetAnim = time;
    		}
    	}

    	override function openSubState(SubState:FlxSubState)
    	{
    		stagesFunc(function(stage:BaseStage) stage.openSubState(SubState));
    		if (paused)
    		{
    			if (FlxG.sound.music != null)
    			{
    				FlxG.sound.music.pause();
    				vocals.pause();
    				opponentVocals.pause();
    			}
    			FlxTimer.globalManager.forEach(function(tmr:FlxTimer) if(!tmr.finished) tmr.active = false);
    			FlxTween.globalManager.forEach(function(twn:FlxTween) if(!twn.finished) twn.active = false);
    		}
    
    		super.openSubState(SubState);
    	}

    	override function closeSubState()
    	{
    		super.closeSubState();
    		
    		stagesFunc(function(stage:BaseStage) stage.closeSubState());
    		if (paused)
    		{
    			if (FlxG.sound.music != null && !startingSong && canResync)
    			{
    				resyncVocals();
    			}
    			FlxTimer.globalManager.forEach(function(tmr:FlxTimer) if(!tmr.finished) tmr.active = true);
    			FlxTween.globalManager.forEach(function(twn:FlxTween) if(!twn.finished) twn.active = true);
    
    			paused = false;
    			callOnScripts('onResume');
    			resetRPC(startTimer != null && startTimer.finished);
    		}
    	}

    	public function startLuasNamed(luaFile:String)
    	{
    		#if MODS_ALLOWED
    		var luaToLoad:String = Paths.modFolders(luaFile);
    		if(!FileSystem.exists(luaToLoad))
    			luaToLoad = Paths.getSharedPath(luaFile);
    
    		if(FileSystem.exists(luaToLoad))
    		#elseif sys
    		var luaToLoad:String = Paths.getSharedPath(luaFile);
    		if(OpenFlAssets.exists(luaToLoad))
    		#end
    		{
    			for (script in luaArray)
    				if(script.scriptName == luaToLoad) return false;
    
    			new FunkinLua(luaToLoad);
    			return true;
    		}
    		return false;
    	}

    	public function startHScriptsNamed(scriptFile:String)
    	{
    		#if MODS_ALLOWED
    		var scriptToLoad:String = Paths.modFolders(scriptFile);
    		if(!FileSystem.exists(scriptToLoad))
    			scriptToLoad = Paths.getSharedPath(scriptFile);
    		#else
    		var scriptToLoad:String = Paths.getSharedPath(scriptFile);
    		#end
    
    		if(FileSystem.exists(scriptToLoad))
    		{
    			if (Iris.instances.exists(scriptToLoad)) return false;
    
    			initHScript(scriptToLoad);
    			return true;
    		}
    		return false;
    	}

    	public function initHScript(file:String)
    	{
    		var newScript:HScript = null;
    		try
    		{
    			newScript = new HScript(null, file);
    			if (newScript.exists('onCreate')) newScript.call('onCreate');
    			trace('initialized hscript interp successfully: $file');
    			hscriptArray.push(newScript);
    		}
    		catch(e:IrisError)
    		{
    			var pos:HScriptInfos = cast {fileName: file, showLine: false};
    			Iris.error(Printer.errorToString(e, false), pos);
    			var newScript:HScript = cast (Iris.instances.get(file), HScript);
    			if(newScript != null)
    				newScript.destroy();
    		}
    	}

    	public function callOnScripts(funcToCall:String, args:Array<Dynamic> = null, ignoreStops = false, exclusions:Array<String> = null, excludeValues:Array<Dynamic> = null):Dynamic {
    		var returnVal:Dynamic = LuaUtils.Function_Continue;
    		if(args == null) args = [];
    		if(exclusions == null) exclusions = [];
    		if(excludeValues == null) excludeValues = [LuaUtils.Function_Continue];
    
    		var result:Dynamic = callOnLuas(funcToCall, args, ignoreStops, exclusions, excludeValues);
    		if(result == null || excludeValues.contains(result)) result = callOnHScript(funcToCall, args, ignoreStops, exclusions, excludeValues);
    		return result;
    	}

    	public function callOnLuas(funcToCall:String, args:Array<Dynamic> = null, ignoreStops = false, exclusions:Array<String> = null, excludeValues:Array<Dynamic> = null):Dynamic {
    		var returnVal:Dynamic = LuaUtils.Function_Continue;
    		#if LUA_ALLOWED
    		if(args == null) args = [];
    		if(exclusions == null) exclusions = [];
    		if(excludeValues == null) excludeValues = [LuaUtils.Function_Continue];
    
    		var arr:Array<FunkinLua> = [];
    		for (script in luaArray)
    		{
    			if(script.closed)
    			{
    				arr.push(script);
    				continue;
    			}
    
    			if(exclusions.contains(script.scriptName))
    				continue;
    
    			var myValue:Dynamic = script.call(funcToCall, args);
    			if((myValue == LuaUtils.Function_StopLua || myValue == LuaUtils.Function_StopAll) && !excludeValues.contains(myValue) && !ignoreStops)
    			{
    				returnVal = myValue;
    				break;
    			}
    
    			if(myValue != null && !excludeValues.contains(myValue))
    				returnVal = myValue;
    
    			if(script.closed) arr.push(script);
    		}
    
    		if(arr.length > 0)
    			for (script in arr)
    				luaArray.remove(script);
    		#end
    		return returnVal;
    	}

    	public function callOnHScript(funcToCall:String, args:Array<Dynamic> = null, ?ignoreStops:Bool = false, exclusions:Array<String> = null, excludeValues:Array<Dynamic> = null):Dynamic {
    		var returnVal:Dynamic = LuaUtils.Function_Continue;
    
    		#if HSCRIPT_ALLOWED
    		if(exclusions == null) exclusions = new Array();
    		if(excludeValues == null) excludeValues = new Array();
    		excludeValues.push(LuaUtils.Function_Continue);
    
    		var len:Int = hscriptArray.length;
    		if (len < 1)
    			return returnVal;
    
    		for(script in hscriptArray)
    		{
    			@:privateAccess
    			if(script == null || !script.exists(funcToCall) || exclusions.contains(script.origin))
    				continue;
    
    			var callValue = script.call(funcToCall, args);
    			if(callValue != null)
    			{
    				var myValue:Dynamic = callValue.returnValue;
    
    				if((myValue == LuaUtils.Function_StopHScript || myValue == LuaUtils.Function_StopAll) && !excludeValues.contains(myValue) && !ignoreStops)
    				{
    					returnVal = myValue;
    					break;
    				}
    
    				if(myValue != null && !excludeValues.contains(myValue))
    					returnVal = myValue;
    			}
    		}
    		#end
    
    		return returnVal;
    	}

    	public function setOnScripts(variable:String, arg:Dynamic, exclusions:Array<String> = null) {
    		if(exclusions == null) exclusions = [];
    		setOnLuas(variable, arg, exclusions);
    		setOnHScript(variable, arg, exclusions);
    	}

    	public function setOnLuas(variable:String, arg:Dynamic, exclusions:Array<String> = null) {
    		#if LUA_ALLOWED
    		if(exclusions == null) exclusions = [];
    		for (script in luaArray) {
    			if(exclusions.contains(script.scriptName))
    				continue;
    
    			script.set(variable, arg);
    		}
    		#end
    	}

    	public function setOnHScript(variable:String, arg:Dynamic, exclusions:Array<String> = null) {
    		#if HSCRIPT_ALLOWED
    		if(exclusions == null) exclusions = [];
    		for (script in hscriptArray) {
    			if(exclusions.contains(script.origin))
    				continue;
    
    			script.set(variable, arg);
    		}
    		#end
    	}

    	public function createRuntimeShader(shaderName:String):ErrorHandledRuntimeShader
    	{
    		#if (!flash && sys)
    		if(!ClientPrefs.data.shaders) return new ErrorHandledRuntimeShader(shaderName);
    
    		if(!runtimeShaders.exists(shaderName) && !initLuaShader(shaderName))
    		{
    			FlxG.log.warn('Shader $shaderName is missing!');
    			return new ErrorHandledRuntimeShader(shaderName);
    		}
    
    		var arr:Array<String> = runtimeShaders.get(shaderName);
    		return new ErrorHandledRuntimeShader(shaderName, arr[0], arr[1]);
    		#else
    		FlxG.log.warn("Platform unsupported for Runtime Shaders!");
    		return null;
    		#end
    	}

    	public function initLuaShader(name:String, ?glslVersion:Int = 120)
    	{
    		if(!ClientPrefs.data.shaders) return false;
    
    		#if (!flash && sys)
    		if(runtimeShaders.exists(name))
    		{
    			FlxG.log.warn('Shader $name was already initialized!');
    			return true;
    		}
    
    		for (folder in Mods.directoriesWithFile(Paths.getSharedPath(), 'shaders/'))
    		{
    			var frag:String = folder + name + '.frag';
    			var vert:String = folder + name + '.vert';
    			var found:Bool = false;
    			if(FileSystem.exists(frag))
    			{
    				frag = File.getContent(frag);
    				found = true;
    			}
    			else frag = null;
    
    			if(FileSystem.exists(vert))
    			{
    				vert = File.getContent(vert);
    				found = true;
    			}
    			else vert = null;
    
    			if(found)
    			{
    				runtimeShaders.set(name, [frag, vert]);
    				//trace('Found shader $name!');
    				return true;
    			}
    		}
    			#if (LUA_ALLOWED || HSCRIPT_ALLOWED)
    			addTextToDebug('Missing shader $name .frag AND .vert files!', FlxColor.RED);
    			#else
    			FlxG.log.warn('Missing shader $name .frag AND .vert files!');
    			#end
    		#else
    		FlxG.log.warn('This platform doesn\'t support Runtime Shaders!');
    		#end
    		return false;
    	}

    	override function stepHit()
    	{
    		super.stepHit();
    
    		if(curStep == lastStepHit) {
    			return;
    		}
    
    		lastStepHit = curStep;
    		setOnScripts('curStep', curStep);
    		callOnScripts('onStepHit');
    	}

    	override function beatHit()
    	{
    		if(lastBeatHit >= curBeat) {
    			//trace('BEAT HIT: ' + curBeat + ', LAST HIT: ' + lastBeatHit);
    			return;
    		}
    
    		if (generatedMusic)
    			notes.sort(FlxSort.byY, ClientPrefs.data.downScroll ? FlxSort.ASCENDING : FlxSort.DESCENDING);
    
    		iconP1.scale.set(1.2, 1.2);
    		iconP2.scale.set(1.2, 1.2);
    
    		iconP1.updateHitbox();
    		iconP2.updateHitbox();
    
    		characterBopper(curBeat);
    
    		super.beatHit();
    		lastBeatHit = curBeat;
    
    		setOnScripts('curBeat', curBeat);
    		callOnScripts('onBeatHit');
    	}

    	override function sectionHit()
    	{
    		if (SONG.notes[curSection] != null)
    		{
    			if (generatedMusic && !endingSong && !isCameraOnForcedPos)
    				moveCameraSection();
    
    			if (camZooming && FlxG.camera.zoom < 1.35 && ClientPrefs.data.camZooms)
    			{
    				FlxG.camera.zoom += 0.015 * camZoomingMult;
    				camHUD.zoom += 0.03 * camZoomingMult;
    			}
    
    			if (SONG.notes[curSection].changeBPM)
    			{
    				Conductor.bpm = SONG.notes[curSection].bpm;
    				setOnScripts('curBpm', Conductor.bpm);
    				setOnScripts('crochet', Conductor.crochet);
    				setOnScripts('stepCrochet', Conductor.stepCrochet);
    			}
    			setOnScripts('mustHitSection', SONG.notes[curSection].mustHitSection);
    			setOnScripts('altAnim', SONG.notes[curSection].altAnim);
    			setOnScripts('gfSection', SONG.notes[curSection].gfSection);
    		}
    		super.sectionHit();
    
    		setOnScripts('curSection', curSection);
    		callOnScripts('onSectionHit');
    	}

    	override function destroy() {
    		if (psychlua.CustomSubstate.instance != null)
    		{
    			closeSubState();
    			resetSubState();
    		}
    
    		#if LUA_ALLOWED
    		for (lua in luaArray)
    		{
    			lua.call('onDestroy', []);
    			lua.stop();
    		}
    		luaArray = null;
    		FunkinLua.customFunctions.clear();
    		#end
    
    		#if HSCRIPT_ALLOWED
    		for (script in hscriptArray)
    			if(script != null)
    			{
    				if(script.exists('onDestroy')) script.call('onDestroy');
    				script.destroy();
    			}
    
    		hscriptArray = null;
    		#end
    		stagesFunc(function(stage:BaseStage) stage.destroy());
    
    		#if VIDEOS_ALLOWED
    		if(videoCutscene != null)
    		{
    			videoCutscene.destroy();
    			videoCutscene = null;
    		}
    		#end
    
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_DOWN, onKeyPress);
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_UP, onKeyRelease);
    
    		FlxG.camera.setFilters([]);
    
    		#if FLX_PITCH FlxG.sound.music.pitch = 1; #end
    		FlxG.animationTimeScale = 1;
    
    		Note.globalRgbShaders = [];
    		backend.NoteTypesConfig.clearNoteTypesData();
    
    		NoteSplash.configs.clear();
    		instance = null;
    		super.destroy();
    	}

    public function new():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.new");
    }

    public function set_loopSong():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.set_loopSong");
    }

    public function _triggerSongLoop():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase._triggerSongLoop");
    }

    public function queueBotVirtualRelease():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.queueBotVirtualRelease");
    }

    public function clearBotVirtualReleases():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.clearBotVirtualReleases");
    }

    public function hasBotVirtualKeyRelease():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.hasBotVirtualKeyRelease");
    }

    public function loadStage():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.loadStage");
    }

    public function generateSongSetup():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.generateSongSetup");
    }

    public function generateSongComplete():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.generateSongComplete");
    }

    public function releaseChartRawData():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.releaseChartRawData");
    }

    public function generateSongSyncNotesOnly():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.generateSongSyncNotesOnly");
    }

    public function buildNoteGenTasks():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.buildNoteGenTasks");
    }

    public function processNoteGenBatch():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.processNoteGenBatch");
    }

    public function createNoteFromDesc():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.createNoteFromDesc");
    }

    public function onSongStart():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.onSongStart");
    }

    public function saveOriginalCamPos():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.saveOriginalCamPos");
    }

    public function restartCamPos():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.restartCamPos");
    }

    public function saveOriginalStrumPositions():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.saveOriginalStrumPositions");
    }

    public function shakeStrums():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.shakeStrums");
    }

    public function updateScreenShakeFx():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.updateScreenShakeFx");
    }

    public function updateAttackShakeFx():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.updateAttackShakeFx");
    }

    public function opponentFakeNote():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.opponentFakeNote");
    }

    public function setVideoBasicPaused():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.setVideoBasicPaused");
    }

    public function setAllActiveVideosPaused():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.setAllActiveVideosPaused");
    }

    public function forcePauseAllVideos():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.forcePauseAllVideos");
    }

    public function onResumeFromPause():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.onResumeFromPause");
    }

    public function startLuasNamed_absolute():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.startLuasNamed_absolute");
    }

    public function startHScriptsNamed_absolute():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.startHScriptsNamed_absolute");
    }

    public function onBeatHit():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.onBeatHit");
    }

    public function beginScriptLoadPhase():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.beginScriptLoadPhase");
    }

    public function syncLoadingOverlay():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.syncLoadingOverlay");
    }

    public function makeLoadingOverlay():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.makeLoadingOverlay");
    }

    public function clearLoadingOverlay():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.clearLoadingOverlay");
    }

    public function processScriptQueue():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.processScriptQueue");
    }

    public function boot():Dynamic {
        throw new haxe.Exception("TODO PlayStateBase.boot");
    }

}
