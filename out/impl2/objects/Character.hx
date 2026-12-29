package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Character {
    // ---- 字段（成员表实证，23 个）----
    public var changeCharacter:Dynamic;
    public var loadCharacterFile:Dynamic;
    public var update:Dynamic;
    public var isAnimationNull:Dynamic;
    public var getAnimationName:Dynamic;
    public var isAnimationFinished:Dynamic;
    public var finishAnimation:Dynamic;
    public var hasAnimation:Dynamic;
    public var get_animPaused:Dynamic;
    public var set_animPaused:Dynamic;
    public var dance:Dynamic;
    public var playAnim:Dynamic;
    public var loadMappedAnims:Dynamic;
    public var sortAnims:Dynamic;
    public var recalculateDanceIdle:Dynamic;
    public var addOffset:Dynamic;
    public var addShadowOffset:Dynamic;
    public var addShadowScale:Dynamic;
    public var addShadowSkew:Dynamic;
    public var quickAnimAdd:Dynamic;
    public var draw:Dynamic;
    public var copyAtlasValues:Dynamic;
    public var destroy:Dynamic;

    public function addOffset(name:String, x:Float = 0, y:Float = 0)
    	{
    		animOffsets[name] = [x, y];
    	}
    public function addShadowOffset():Dynamic {
        throw new haxe.Exception("TODO objects.Character.addShadowOffset");
    }
    public function addShadowScale():Dynamic {
        throw new haxe.Exception("TODO objects.Character.addShadowScale");
    }
    public function addShadowSkew():Dynamic {
        throw new haxe.Exception("TODO objects.Character.addShadowSkew");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO objects.Character.boot");
    }
    public function changeCharacter(character:String)
    	{
    		animationsArray = [];
    		animOffsets = [];
    		curCharacter = character;
    		var characterPath:String = 'characters/$character.json';

    		var path:String = Paths.getPath(characterPath, TEXT);
    		#if MODS_ALLOWED
    		if (!FileSystem.exists(path))
    		#else
    		if (!Assets.exists(path))
    		#end
    		{
    			path = Paths.getSharedPath('characters/' + DEFAULT_CHARACTER + '.json'); //If a character couldn't be found, change him to BF just to prevent a crash
    			missingCharacter = true;
    			missingText = new FlxText(0, 0, 300, 'ERROR:\n$character.json', 16);
    			missingText.alignment = CENTER;
    		}

    		try
    		{
    			#if MODS_ALLOWED
    			loadCharacterFile(Json.parse(File.getContent(path)));
    			#else
    			loadCharacterFile(Json.parse(Assets.getText(path)));
    			#end
    		}
    		catch(e:Dynamic)
    		{
    			trace('Error loading character file of "$character": $e');
    		}

    		skipDance = false;
    		hasMissAnimations = hasAnimation('singLEFTmiss') || hasAnimation('singDOWNmiss') || hasAnimation('singUPmiss') || hasAnimation('singRIGHTmiss');
    		recalculateDanceIdle();
    		dance();
    	}
    public function copyAtlasValues()
    	{
    		@:privateAccess
    		{
    			atlas.cameras = cameras;
    			atlas.scrollFactor = scrollFactor;
    			atlas.scale = scale;
    			atlas.offset = offset;
    			atlas.origin = origin;
    			atlas.x = x;
    			atlas.y = y;
    			atlas.angle = angle;
    			atlas.alpha = alpha;
    			atlas.visible = visible;
    			atlas.flipX = flipX;
    			atlas.flipY = flipY;
    			atlas.shader = shader;
    			atlas.antialiasing = antialiasing;
    			atlas.colorTransform = colorTransform;
    			atlas.color = color;
    		}
    	}
    public function dance()
    	{
    		if (!debugMode && !skipDance && !specialAnim)
    		{
    			if(danceIdle)
    			{
    				danced = !danced;

    				if (danced)
    					playAnim('danceRight' + idleSuffix);
    				else
    					playAnim('danceLeft' + idleSuffix);
    			}
    			else if(hasAnimation('idle' + idleSuffix))
    				playAnim('idle' + idleSuffix);
    		}
    	}
    public override function destroy()
    	{
    		atlas = FlxDestroyUtil.destroy(atlas);
    		super.destroy();
    	}
    public override function draw()
    	{
    		var lastAlpha:Float = alpha;
    		var lastColor:FlxColor = color;
    		if(missingCharacter)
    		{
    			alpha *= 0.6;
    			color = FlxColor.BLACK;
    		}

    		if(isAnimateAtlas)
    		{
    			if(atlas.anim.curInstance != null)
    			{
    				copyAtlasValues();
    				atlas.draw();
    				alpha = lastAlpha;
    				color = lastColor;
    				if(missingCharacter && visible)
    				{
    					missingText.x = getMidpoint().x - 150;
    					missingText.y = getMidpoint().y - 10;
    					missingText.draw();
    				}
    			}
    			return;
    		}
    		super.draw();
    		if(missingCharacter && visible)
    		{
    			alpha = lastAlpha;
    			color = lastColor;
    			missingText.x = getMidpoint().x - 150;
    			missingText.y = getMidpoint().y - 10;
    			missingText.draw();
    		}
    	}
    public function finishAnimation():Void
    	{
    		if(isAnimationNull()) return;

    		if(!isAnimateAtlas) animation.curAnim.finish();
    		else atlas.anim.curFrame = atlas.anim.length - 1;
    	}
    inline public function getAnimationName():String
    	{
    		return _lastPlayedAnimation;
    	}
    private function get_animPaused():Bool
    	{
    		if(isAnimationNull()) return false;
    		return !isAnimateAtlas ? animation.curAnim.paused : atlas.anim.isPlaying;
    	}
    public function hasAnimation(anim:String):Bool
    	{
    		return animOffsets.exists(anim);
    	}
    public function isAnimationFinished():Bool
    	{
    		if(isAnimationNull()) return false;
    		return !isAnimateAtlas ? animation.curAnim.finished : atlas.anim.finished;
    	}
    inline public function isAnimationNull():Bool
    	{
    		return !isAnimateAtlas ? (animation.curAnim == null) : (atlas.anim.curInstance == null || atlas.anim.curSymbol == null);
    	}
    public function loadCharacterFile(json:Dynamic)
    	{
    		isAnimateAtlas = false;

    		#if flxanimate
    		var animToFind:String = Paths.getPath('images/' + json.image + '/Animation.json', TEXT);
    		if (#if MODS_ALLOWED FileSystem.exists(animToFind) || #end Assets.exists(animToFind))
    			isAnimateAtlas = true;
    		#end

    		scale.set(1, 1);
    		updateHitbox();

    		if(!isAnimateAtlas)
    		{
    			frames = Paths.getMultiAtlas(json.image.split(','));
    		}
    		#if flxanimate
    		else
    		{
    			atlas = new FlxAnimate();
    			atlas.showPivot = false;
    			try
    			{
    				Paths.loadAnimateAtlas(atlas, json.image);
    			}
    			catch(e:haxe.Exception)
    			{
    				FlxG.log.warn('Could not load atlas ${json.image}: $e');
    				trace(e.stack);
    			}
    		}
    		#end

    		imageFile = json.image;
    		jsonScale = json.scale;
    		if(json.scale != 1) {
    			scale.set(jsonScale, jsonScale);
    			updateHitbox();
    		}

    		// positioning
    		positionArray = json.position;
    		cameraPosition = json.camera_position;

    		// data
    		healthIcon = json.healthicon;
    		singDuration = json.sing_duration;
    		flipX = (json.flip_x != isPlayer);
    		healthColorArray = (json.healthbar_colors != null && json.healthbar_colors.length > 2) ? json.healthbar_colors : [161, 161, 161];
    		vocalsFile = json.vocals_file != null ? json.vocals_file : '';
    		originalFlipX = (json.flip_x == true);
    		editorIsPlayer = json._editor_isPlayer;

    		// antialiasing
    		noAntialiasing = (json.no_antialiasing == true);
    		antialiasing = ClientPrefs.data.antialiasing ? !noAntialiasing : false;

    		// animations
    		animationsArray = json.animations;
    		if(animationsArray != null && animationsArray.length > 0) {
    			for (anim in animationsArray) {
    				var animAnim:String = '' + anim.anim;
    				var animName:String = '' + anim.name;
    				var animFps:Int = anim.fps;
    				var animLoop:Bool = !!anim.loop; //Bruh
    				var animIndices:Array<Int> = anim.indices;

    				if(!isAnimateAtlas)
    				{
    					if(animIndices != null && animIndices.length > 0)
    						animation.addByIndices(animAnim, animName, animIndices, "", animFps, animLoop);
    					else
    						animation.addByPrefix(animAnim, animName, animFps, animLoop);
    				}
    				#if flxanimate
    				else
    				{
    					if(animIndices != null && animIndices.length > 0)
    						atlas.anim.addBySymbolIndices(animAnim, animName, animIndices, animFps, animLoop);
    					else
    						atlas.anim.addBySymbol(animAnim, animName, animFps, animLoop);
    				}
    				#end

    				if(anim.offsets != null && anim.offsets.length > 1) addOffset(anim.anim, anim.offsets[0], anim.offsets[1]);
    				else addOffset(anim.anim, 0, 0);
    			}
    		}
    		#if flxanimate
    		if(isAnimateAtlas) copyAtlasValues();
    		#end
    		//trace('Loaded file to character ' + curCharacter);
    	}
    function loadMappedAnims():Void
    	{
    		try
    		{
    			var songData:SwagSong = Song.getChart('picospeaker', Paths.formatToSongPath(Song.loadedSongName));
    			if(songData != null)
    				for (section in songData.notes)
    					for (songNotes in section.sectionNotes)
    						animationNotes.push(songNotes);

    			TankmenBG.animationNotes = animationNotes;
    			animationNotes.sort(sortAnims);
    		}
    		catch(e:Dynamic) {}
    	}
    public function new(x:Float, y:Float, ?character:String = 'bf', ?isPlayer:Bool = false)
    	{
    		super(x, y);

    		animation = new PsychAnimationController(this);

    		animOffsets = new Map<String, Array<Dynamic>>();
    		this.isPlayer = isPlayer;
    		changeCharacter(character);

    		switch(curCharacter)
    		{
    			case 'pico-speaker':
    				skipDance = true;
    				loadMappedAnims();
    				playAnim("shoot1");
    			case 'pico-blazin', 'darnell-blazin':
    				skipDance = true;
    		}
    	}
    public function playAnim(AnimName:String, Force:Bool = false, Reversed:Bool = false, Frame:Int = 0):Void
    	{
    		specialAnim = false;
    		if(!isAnimateAtlas)
    		{
    			animation.play(AnimName, Force, Reversed, Frame);
    		}
    		else
    		{
    			atlas.anim.play(AnimName, Force, Reversed, Frame);
    			atlas.update(0);
    		}
    		_lastPlayedAnimation = AnimName;

    		if (hasAnimation(AnimName))
    		{
    			var daOffset = animOffsets.get(AnimName);
    			offset.set(daOffset[0], daOffset[1]);
    		}
    		//else offset.set(0, 0);

    		if (curCharacter.startsWith('gf-') || curCharacter == 'gf')
    		{
    			if (AnimName == 'singLEFT')
    				danced = true;

    			else if (AnimName == 'singRIGHT')
    				danced = false;

    			if (AnimName == 'singUP' || AnimName == 'singDOWN')
    				danced = !danced;
    		}
    	}
    public function quickAnimAdd(name:String, anim:String)
    	{
    		animation.addByPrefix(name, anim, 24, false);
    	}
    public function recalculateDanceIdle() {
    		var lastDanceIdle:Bool = danceIdle;
    		danceIdle = (hasAnimation('danceLeft' + idleSuffix) && hasAnimation('danceRight' + idleSuffix));

    		if(settingCharacterUp)
    		{
    			danceEveryNumBeats = (danceIdle ? 1 : 2);
    		}
    		else if(lastDanceIdle != danceIdle)
    		{
    			var calc:Float = danceEveryNumBeats;
    			if(danceIdle)
    				calc /= 2;
    			else
    				calc *= 2;

    			danceEveryNumBeats = Math.round(Math.max(calc, 1));
    		}
    		settingCharacterUp = false;
    	}
    private function set_animPaused(value:Bool):Bool
    	{
    		if(isAnimationNull()) return value;
    		if(!isAnimateAtlas) animation.curAnim.paused = value;
    		else
    		{
    			if(value) atlas.pauseAnimation();
    			else atlas.resumeAnimation();
    		}

    		return value;
    	}
    function sortAnims(Obj1:Array<Dynamic>, Obj2:Array<Dynamic>):Int
    	{
    		return FlxSort.byValues(FlxSort.ASCENDING, Obj1[0], Obj2[0]);
    	}
    override function update(elapsed:Float)
    	{
    		if(isAnimateAtlas) atlas.update(elapsed);

    		if(debugMode || (!isAnimateAtlas && animation.curAnim == null) || (isAnimateAtlas && (atlas.anim.curInstance == null || atlas.anim.curSymbol == null)))
    		{
    			super.update(elapsed);
    			return;
    		}

    		if(heyTimer > 0)
    		{
    			var rate:Float = (PlayState.instance != null ? PlayState.instance.playbackRate : 1.0);
    			heyTimer -= elapsed * rate;
    			if(heyTimer <= 0)
    			{
    				var anim:String = getAnimationName();
    				if(specialAnim && (anim == 'hey' || anim == 'cheer'))
    				{
    					specialAnim = false;
    					dance();
    				}
    				heyTimer = 0;
    			}
    		}
    		else if(specialAnim && isAnimationFinished())
    		{
    			specialAnim = false;
    			dance();
    		}
    		else if (getAnimationName().endsWith('miss') && isAnimationFinished())
    		{
    			dance();
    			finishAnimation();
    		}

    		switch(curCharacter)
    		{
    			case 'pico-speaker':
    				if(animationNotes.length > 0 && Conductor.songPosition > animationNotes[0][0])
    				{
    					var noteData:Int = 1;
    					if(animationNotes[0][1] > 2) noteData = 3;

    					noteData += FlxG.random.int(0, 1);
    					playAnim('shoot' + noteData, true);
    					animationNotes.shift();
    				}
    				if(isAnimationFinished()) playAnim(getAnimationName(), false, false, animation.curAnim.frames.length - 3);
    		}

    		if (getAnimationName().startsWith('sing')) holdTimer += elapsed;
    		else if(isPlayer) holdTimer = 0;

    		if (!isPlayer && holdTimer >= Conductor.stepCrochet * (0.0011 #if FLX_PITCH / (FlxG.sound.music != null ? FlxG.sound.music.pitch : 1) #end) * singDuration)
    		{
    			dance();
    			holdTimer = 0;
    		}

    		var name:String = getAnimationName();
    		if(isAnimationFinished() && hasAnimation('$name-loop'))
    			playAnim('$name-loop');

    		super.update(elapsed);
    	}
}
