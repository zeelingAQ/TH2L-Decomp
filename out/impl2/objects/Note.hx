package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Note {
    // ---- 字段（成员表实证，24 个）----
    public var noteType:Dynamic;
    public var multSpeed:Dynamic;
    public var texture:Dynamic;
    public var hitsoundVolume:Dynamic;
    public var get_hitsoundVolume:Dynamic;
    public var set_multSpeed:Dynamic;
    public var resizeByRatio:Dynamic;
    public var set_texture:Dynamic;
    public var defaultRGB:Dynamic;
    public var set_noteType:Dynamic;
    public var __apply:Dynamic;
    public var isEndCap:Dynamic;
    public var reloadNote:Dynamic;
    public var loadNoteAnims:Dynamic;
    public var loadPixelNoteAnims:Dynamic;
    public var attemptToAddAnimationByPrefix:Dynamic;
    public var update:Dynamic;
    public var destroy:Dynamic;
    public var followStrumNote:Dynamic;
    public var clipToStrumNote:Dynamic;
    public var set_clipRect:Dynamic;
    public var clearSkinConfigCache:Dynamic;
    public var initializeGlobalRGBShader:Dynamic;
    public var getNoteSkinPostfix:Dynamic;

    public function __apply():Dynamic {
        throw new haxe.Exception("TODO objects.Note.__apply");
    }
    function attemptToAddAnimationByPrefix(name:String, prefix:String, framerate:Float = 24, doLoop:Bool = true)
    	{
    		var animFrames = [];
    		@:privateAccess
    		animation.findByPrefix(animFrames, prefix); // adds valid frames to animFrames
    		if(animFrames.length < 1) return;

    		animation.addByPrefix(name, prefix, framerate, doLoop);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO objects.Note.boot");
    }
    public function clearSkinConfigCache():Dynamic {
        throw new haxe.Exception("TODO objects.Note.clearSkinConfigCache");
    }
    public function clipToStrumNote(myStrum:StrumNote)
    	{
    		var center:Float = myStrum.y + offsetY + Note.swagWidth / 2;
    		if((mustPress || !ignoreNote) && (wasGoodHit || (prevNote.wasGoodHit && !canBeHit)))
    		{
    			var swagRect:FlxRect = clipRect;
    			if(swagRect == null) swagRect = new FlxRect(0, 0, frameWidth, frameHeight);

    			if (myStrum.downScroll)
    			{
    				if(y - offset.y * scale.y + height >= center)
    				{
    					swagRect.width = frameWidth;
    					swagRect.height = (center - y) / scale.y;
    					swagRect.y = frameHeight - swagRect.height;
    				}
    			}
    			else if (y + offset.y * scale.y <= center)
    			{
    				swagRect.y = (center - y) / scale.y;
    				swagRect.width = width / scale.x;
    				swagRect.height = (height / scale.y) - swagRect.y;
    			}
    			clipRect = swagRect;
    		}
    	}
    public function defaultRGB()
    	{
    		var arr:Array<FlxColor> = ClientPrefs.data.arrowRGB[noteData];
    		if(PlayState.isPixelStage) arr = ClientPrefs.data.arrowRGBPixel[noteData];

    		if (arr != null && noteData > -1 && noteData <= arr.length)
    		{
    			rgbShader.r = arr[0];
    			rgbShader.g = arr[1];
    			rgbShader.b = arr[2];
    		}
    		else
    		{
    			rgbShader.r = 0xFFFF0000;
    			rgbShader.g = 0xFF00FF00;
    			rgbShader.b = 0xFF0000FF;
    		}
    	}
    override public function destroy()
    	{
    		super.destroy();
    		_lastValidChecked = '';
    	}
    public function followStrumNote(myStrum:StrumNote, fakeCrochet:Float, songSpeed:Float = 1)
    	{
    		var strumX:Float = myStrum.x;
    		var strumY:Float = myStrum.y;
    		var strumAngle:Float = myStrum.angle;
    		var strumAlpha:Float = myStrum.alpha;
    		var strumDirection:Float = myStrum.direction;

    		distance = (0.45 * (Conductor.songPosition - strumTime) * songSpeed * multSpeed);
    		if (!myStrum.downScroll) distance *= -1;

    		var angleDir = strumDirection * Math.PI / 180;
    		if (copyAngle)
    			angle = strumDirection - 90 + strumAngle + offsetAngle;

    		if(copyAlpha)
    			alpha = strumAlpha * multAlpha;

    		if(copyX)
    			x = strumX + offsetX + Math.cos(angleDir) * distance;

    		if(copyY)
    		{
    			y = strumY + offsetY + correctionOffset + Math.sin(angleDir) * distance;
    			if(myStrum.downScroll && isSustainNote)
    			{
    				if(PlayState.isPixelStage)
    				{
    					y -= PlayState.daPixelZoom * 9.5;
    				}
    				y -= (frameHeight * scale.y) - (Note.swagWidth / 2);
    			}
    		}
    	}
    public static function getNoteSkinPostfix()
    	{
    		var skin:String = '';
    		if(ClientPrefs.data.noteSkin != ClientPrefs.defaultData.noteSkin)
    			skin = '-' + ClientPrefs.data.noteSkin.trim().toLowerCase().replace(' ', '_');
    		return skin;
    	}
    function get_hitsoundVolume():Float {
    		if(ClientPrefs.data.hitsoundVolume > 0)
    			return ClientPrefs.data.hitsoundVolume;
    		return hitsoundForce ? hitsoundVolume : 0.0;
    	}
    public static function initializeGlobalRGBShader(noteData:Int)
    	{
    		if(globalRgbShaders[noteData] == null)
    		{
    			var newRGB:RGBPalette = new RGBPalette();
    			var arr:Array<FlxColor> = (!PlayState.isPixelStage) ? ClientPrefs.data.arrowRGB[noteData] : ClientPrefs.data.arrowRGBPixel[noteData];

    			if (arr != null && noteData > -1 && noteData <= arr.length)
    			{
    				newRGB.r = arr[0];
    				newRGB.g = arr[1];
    				newRGB.b = arr[2];
    			}
    			else
    			{
    				newRGB.r = 0xFFFF0000;
    				newRGB.g = 0xFF00FF00;
    				newRGB.b = 0xFF0000FF;
    			}

    			globalRgbShaders[noteData] = newRGB;
    		}
    		return globalRgbShaders[noteData];
    	}
    public function isEndCap():Dynamic {
        throw new haxe.Exception("TODO objects.Note.isEndCap");
    }
    function loadNoteAnims() {
    		if (colArray[noteData] == null)
    			return;

    		if (isSustainNote)
    		{
    			attemptToAddAnimationByPrefix('purpleholdend', 'pruple end hold', 24, true); // this fixes some retarded typo from the original note .FLA
    			animation.addByPrefix(colArray[noteData] + 'holdend', colArray[noteData] + ' hold end', 24, true);
    			animation.addByPrefix(colArray[noteData] + 'hold', colArray[noteData] + ' hold piece', 24, true);
    		}
    		else animation.addByPrefix(colArray[noteData] + 'Scroll', colArray[noteData] + '0');

    		setGraphicSize(Std.int(width * 0.7));
    		updateHitbox();
    	}
    function loadPixelNoteAnims() {
    		if (colArray[noteData] == null)
    			return;

    		if(isSustainNote)
    		{
    			animation.add(colArray[noteData] + 'holdend', [noteData + 4], 24, true);
    			animation.add(colArray[noteData] + 'hold', [noteData], 24, true);
    		} else animation.add(colArray[noteData] + 'Scroll', [noteData + 4], 24, true);
    	}
    public function new(strumTime:Float, noteData:Int, ?prevNote:Note, ?sustainNote:Bool = false, ?inEditor:Bool = false, ?createdFrom:Dynamic = null)
    	{
    		super();

    		animation = new PsychAnimationController(this);

    		antialiasing = ClientPrefs.data.antialiasing;
    		if(createdFrom == null) createdFrom = PlayState.instance;

    		if (prevNote == null)
    			prevNote = this;

    		this.prevNote = prevNote;
    		isSustainNote = sustainNote;
    		this.inEditor = inEditor;
    		this.moves = false;

    		x += (ClientPrefs.data.middleScroll ? PlayState.STRUM_X_MIDDLESCROLL : PlayState.STRUM_X) + 50;
    		// MAKE SURE ITS DEFINITELY OFF SCREEN?
    		y -= 2000;
    		this.strumTime = strumTime;
    		if(!inEditor) this.strumTime += ClientPrefs.data.noteOffset;

    		this.noteData = noteData;

    		if(noteData > -1)
    		{
    			rgbShader = new RGBShaderReference(this, initializeGlobalRGBShader(noteData));
    			if(PlayState.SONG != null && PlayState.SONG.disableNoteRGB) rgbShader.enabled = false;
    			texture = '';

    			x += swagWidth * (noteData);
    			if(!isSustainNote && noteData < colArray.length) { //Doing this 'if' check to fix the warnings on Senpai songs
    				var animToPlay:String = '';
    				animToPlay = colArray[noteData % colArray.length];
    				animation.play(animToPlay + 'Scroll');
    			}
    		}

    		// trace(prevNote);

    		if(prevNote != null)
    			prevNote.nextNote = this;

    		if (isSustainNote && prevNote != null)
    		{
    			alpha = 0.6;
    			multAlpha = 0.6;
    			hitsoundDisabled = true;
    			if(ClientPrefs.data.downScroll) flipY = true;

    			offsetX += width / 2;
    			copyAngle = false;

    			animation.play(colArray[noteData % colArray.length] + 'holdend');

    			updateHitbox();

    			offsetX -= width / 2;

    			if (PlayState.isPixelStage)
    				offsetX += 30;

    			if (prevNote.isSustainNote)
    			{
    				prevNote.animation.play(colArray[prevNote.noteData % colArray.length] + 'hold');

    				prevNote.scale.y *= Conductor.stepCrochet / 100 * 1.05;
    				if(createdFrom != null && createdFrom.songSpeed != null) prevNote.scale.y *= createdFrom.songSpeed;

    				if(PlayState.isPixelStage) {
    					prevNote.scale.y *= 1.19;
    					prevNote.scale.y *= (6 / height); //Auto adjust note size
    				}
    				prevNote.updateHitbox();
    				// prevNote.setGraphicSize();
    			}

    			if(PlayState.isPixelStage)
    			{
    				scale.y *= PlayState.daPixelZoom;
    				updateHitbox();
    			}
    			earlyHitMult = 0;
    		}
    		else if(!isSustainNote)
    		{
    			centerOffsets();
    			centerOrigin();
    		}
    		x += offsetX;
    	}
    public function reloadNote(texture:String = '', postfix:String = '') {
    		if(texture == null) texture = '';
    		if(postfix == null) postfix = '';

    		var skin:String = texture + postfix;
    		if(texture.length < 1)
    		{
    			skin = PlayState.SONG != null ? PlayState.SONG.arrowSkin : null;
    			if(skin == null || skin.length < 1)
    				skin = defaultNoteSkin + postfix;
    		}
    		else rgbShader.enabled = false;

    		var animName:String = null;
    		if(animation.curAnim != null) {
    			animName = animation.curAnim.name;
    		}

    		var skinPixel:String = skin;
    		var lastScaleY:Float = scale.y;
    		var skinPostfix:String = getNoteSkinPostfix();
    		var customSkin:String = skin + skinPostfix;
    		var path:String = PlayState.isPixelStage ? 'pixelUI/' : '';
    		if(customSkin == _lastValidChecked || Paths.fileExists('images/' + path + customSkin + '.png', IMAGE))
    		{
    			skin = customSkin;
    			_lastValidChecked = customSkin;
    		}
    		else skinPostfix = '';

    		if(PlayState.isPixelStage) {
    			if(isSustainNote) {
    				var graphic = Paths.image('pixelUI/' + skinPixel + 'ENDS' + skinPostfix);
    				loadGraphic(graphic, true, Math.floor(graphic.width / 4), Math.floor(graphic.height / 2));
    				originalHeight = graphic.height / 2;
    			} else {
    				var graphic = Paths.image('pixelUI/' + skinPixel + skinPostfix);
    				loadGraphic(graphic, true, Math.floor(graphic.width / 4), Math.floor(graphic.height / 5));
    			}
    			setGraphicSize(Std.int(width * PlayState.daPixelZoom));
    			loadPixelNoteAnims();
    			antialiasing = false;

    			if(isSustainNote) {
    				offsetX += _lastNoteOffX;
    				_lastNoteOffX = (width - 7) * (PlayState.daPixelZoom / 2);
    				offsetX -= _lastNoteOffX;
    			}
    		} else {
    			frames = Paths.getSparrowAtlas(skin);
    			loadNoteAnims();
    			if(!isSustainNote)
    			{
    				centerOffsets();
    				centerOrigin();
    			}
    		}

    		if(isSustainNote) {
    			scale.y = lastScaleY;
    		}
    		updateHitbox();

    		if(animName != null)
    			animation.play(animName, true);
    	}
    public function resizeByRatio(ratio:Float) //haha funny twitter shit
    	{
    		if(isSustainNote && animation.curAnim != null && !animation.curAnim.name.endsWith('end'))
    		{
    			scale.y *= ratio;
    			updateHitbox();
    		}
    	}
    override function set_clipRect(rect:FlxRect):FlxRect
    	{
    		clipRect = rect;

    		if (frames != null)
    			frame = frames.frames[animation.frameIndex];

    		return rect;
    	}
    private function set_multSpeed(value:Float):Float {
    		resizeByRatio(value / multSpeed);
    		multSpeed = value;
    		//trace('fuck cock');
    		return value;
    	}
    private function set_noteType(value:String):String {
    		noteSplashData.texture = PlayState.SONG != null ? PlayState.SONG.splashSkin : 'noteSplashes/noteSplashes';
    		defaultRGB();

    		if(noteData > -1 && noteType != value) {
    			switch(value) {
    				case 'Hurt Note':
    					ignoreNote = mustPress;
    					//reloadNote('HURTNOTE_assets');
    					//this used to change the note texture to HURTNOTE_assets.png,
    					//but i've changed it to something more optimized with the implementation of RGBPalette:

    					// note colors
    					rgbShader.r = 0xFF101010;
    					rgbShader.g = 0xFFFF0000;
    					rgbShader.b = 0xFF990022;

    					// splash data and colors
    					noteSplashData.r = 0xFFFF0000;
    					noteSplashData.g = 0xFF101010;
    					noteSplashData.texture = 'noteSplashes/noteSplashes-electric';

    					// gameplay data
    					lowPriority = true;
    					missHealth = isSustainNote ? 0.25 : 0.1;
    					hitCausesMiss = true;
    					hitsound = 'cancelMenu';
    					hitsoundChartEditor = false;
    				case 'Alt Animation':
    					animSuffix = '-alt';
    				case 'No Animation':
    					noAnimation = true;
    					noMissAnimation = true;
    				case 'GF Sing':
    					gfNote = true;
    			}
    			if (value != null && value.length > 1) NoteTypesConfig.applyNoteTypeData(this, value);
    			if (hitsound != 'hitsound' && hitsoundVolume > 0) Paths.sound(hitsound); //precache new sound for being idiot-proof
    			noteType = value;
    		}
    		return value;
    	}
    private function set_texture(value:String):String {
    		if(texture != value) reloadNote(value);

    		texture = value;
    		return value;
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if (mustPress)
    		{
    			canBeHit = (strumTime > Conductor.songPosition - (Conductor.safeZoneOffset * lateHitMult) &&
    						strumTime < Conductor.songPosition + (Conductor.safeZoneOffset * earlyHitMult));

    			if (strumTime < Conductor.songPosition - Conductor.safeZoneOffset && !wasGoodHit)
    				tooLate = true;
    		}
    		else
    		{
    			canBeHit = false;

    			if (!wasGoodHit && strumTime <= Conductor.songPosition)
    			{
    				if(!isSustainNote || (prevNote.wasGoodHit && !ignoreNote))
    					wasGoodHit = true;
    			}
    		}

    		if (tooLate && !inEditor)
    		{
    			if (alpha > 0.3)
    				alpha = 0.3;
    		}
    	}
}
