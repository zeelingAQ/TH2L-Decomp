package flxanimate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAnimate {
    // ---- 字段（成员表实证，1 个）----
    public var showPivot:Dynamic;

    function atlasSetting(directoryPath:String)
    	{
    		var jsontxt:String = null;
    		if (haxe.io.Path.extension(directoryPath) == "zip")
    		{
    			var thing = Zip.readZip(Assets.getBytes(directoryPath));

    			for (list in Zip.unzip(thing))
    			{
    				if (list.fileName.indexOf("Animation.json") != -1)
    				{
    					jsontxt = list.data.toString();
    					thing.remove(list);
    					continue;
    				}
    			}
    			@:privateAccess
    			FlxAnimateFrames.zip = thing;
    		}
    		else
    			jsontxt = openfl.Assets.getText('$directoryPath/Animation.json');

    		return jsontxt;
    	}
    override function destroy()
    	{
    		anim = FlxDestroyUtil.destroy(anim);

    		_mat = null;
    		_tmpMat = null;
    		_col = null;

    		_camArr = null;
    		_elemObj = null;

    		// #if FLX_SOUND_SYSTEM
    		// if (audio != null)
    		// 	audio.destroy();
    		// #end
    		super.destroy();
    	}
    public override function draw():Void
    	{

        if( alpha <= 0) return;
    		_matrix.identity();
    		if (flipX)
    		{
    			_matrix.a *= -1;

    			//_matrix.tx += width;

    		}
    		if (flipY)
    		{
    			_matrix.d *= -1;
    			//_matrix.ty += height;
    		}

    		_flashRect.setEmpty();


    		parseElement(anim.curInstance, _matrix, colorTransform, cameras, scrollFactor);

    		width = _flashRect.width;
    		height = _flashRect.height;
    		frameWidth = Math.round(width);
    		frameHeight = Math.round(height);

    		relativeX = _flashRect.x - x;
    		relativeY = _flashRect.y - y;

    		if (showPivot)
    		{
    			_tmpMat.setTo(1, 0, 0, 1, origin.x - _pivot.frame.width * 0.5, origin.y - _pivot.frame.height * 0.5);
    			drawLimb(_pivot, _tmpMat, cameras);

    			_tmpMat.setTo(1, 0, 0, 1, -_indicator.frame.width * 0.5, -_indicator.frame.height * 0.5);
    			drawLimb(_indicator, _tmpMat, cameras);
    		}
    	}
    function drawLimb(limb:FlxFrame, _matrix:FlxMatrix, ?colorTransform:ColorTransform = null, filterin:Bool = false, ?blendMode:BlendMode, ?scrollFactor:FlxPoint = null, cameras:Array<FlxCamera> = null)
    	{
    		if (colorTransform != null && (colorTransform.alphaMultiplier == 0 || colorTransform.alphaOffset == -255) || limb == null || limb.type == EMPTY)
    			return;

    		if (blendMode == null)
    			blendMode = BlendMode.NORMAL;

    		if (cameras == null)
    			cameras = this.cameras;

    		for (camera in cameras)
    		{
    			var matrix = _mat;
    			matrix.identity();
    			limb.prepareMatrix(matrix);
    			matrix.concat(_matrix);

    			if (camera == null || !camera.visible || !camera.exists)
    				return;


    			if (!filterin)
    			{
    				getScreenPosition(_point, camera).subtractPoint(offset);
    				if (limb != _pivot && limb != _indicator)
    				{
    					matrix.translate(-origin.x, -origin.y);

    					matrix.scale(scale.x, scale.y);

    					if (bakedRotationAngle <= 0)
    					{
    						updateTrig();

    						if (angle != 0)
    							matrix.rotateWithTrig(_cosAngle, _sinAngle);
    					}

    					_point.addPoint(origin);
    				}
    				else
    				{
    					matrix.scale(0.9, 0.9);

    					matrix.a /= camera.zoom;
    					matrix.d /= camera.zoom;
    					matrix.tx /= camera.zoom;
    					matrix.ty /= camera.zoom;
    				}

    				//if (limb.name == "0003")
    				//{
    				//	// matrix.tx = 50;
    				//	// matrix.ty = -100;
    				//}


    				if (isPixelPerfectRender(camera))
    				{
    					_point.floor();
    				}

    				matrix.translate(_point.x, _point.y);

    				if (!limbOnScreen(limb, matrix, camera))
    					continue;
    			}
    			camera.drawPixels(limb, null, matrix, colorTransform, blendMode, (!filterin) ? antialiasing : true, this.shader);
    		}

    		width = rect.width;
    		height = rect.height;
    		frameWidth = Std.int(width);
    		frameHeight = Std.int(height);

    		#if FLX_DEBUG
    		if (FlxG.debugger.drawDebug && limb != _pivot && limb != _indicator)
    		{
    			var oldX = x;
    			var oldY = y;

    			x = rect.x;
    			y = rect.y;
    			drawDebug();
    			x = oldX;
    			y = oldY;
    		}
    		#end
    		#if FLX_DEBUG
    		FlxBasic.visibleCount++;
    		#end
    	}
    public function fromSettings():Dynamic {
        throw new haxe.Exception("TODO flxanimate.FlxAnimate.fromSettings");
    }
    function limbOnScreen(limb:FlxFrame, m:FlxMatrix, ?Camera:FlxCamera = null)
    	{
    		if (Camera == null)
    			Camera = FlxG.camera;

    		limb.frame.copyToFlash(rect);

    		rect.offset(-rect.x, -rect.y);

    		rect.__transform(rect, m);

    		_point.copyFromFlash(rect.topLeft);

    		//if ([_indicator, _pivot].indexOf(limb) == -1)
    		if (_indicator != limb && _pivot != limb)
    			_flashRect = _flashRect.union(rect);

    		return Camera.containsPoint(_point, rect.width, rect.height);
    	}
    public function loadAtlas(atlasDirectory:String)
    	{
    		var p = haxe.io.Path.removeTrailingSlashes(haxe.io.Path.normalize(atlasDirectory));
    		if (!Assets.exists('$atlasDirectory/Animation.json') && haxe.io.Path.extension(atlasDirectory) != "zip")
    		{
    			FlxG.log.error('Animation file not found in specified path: "${atlasDirectory}", have you written the correct path?');
    			return;
    		}
    		if (!Assets.exists('$atlasDirectory/metadata.json'))
    			loadSeparateAtlas(atlasSetting(atlasDirectory), FlxAnimateFrames.fromTextureAtlas(atlasDirectory));
    		else
    		{
    			loadSeparateAtlas(null, FlxAnimateFrames.fromTextureAtlas(atlasDirectory));

    			anim._loadExAtlas(atlasDirectory);
    		}
    	}
    public function loadSeparateAtlas(?animation:String = null, ?frames:FlxFramesCollection = null)
    	{
    		if (frames != null)
    			this.frames = frames;
    		if (animation != null)
    		{
    			/*
    			var eReg = ~/"(F|filters)": /,
    				eReg2 = ~/(\{([^{}]|(?R))*\})/s,
    				eReg3 = ~/("(.+)")/;

    			var lastMatch = 0, position, filterPos = null;


    			while (eReg.matchSub(animation, lastMatch))
    			{
    				position = eReg.matchedPos();

    				if (eReg2.matchSub(animation, position.pos + position.len))
    				{

    					var string = eReg2.matched(0);
    					if (lastMatch == 0)
    					{
    						var pos = eReg2.matchedPos();
    						filterPos = {pos: position.pos, len: position.len + (pos.pos - position.pos + pos.len)};
    					}
    					position = eReg2.matchedPos();

    					var len = 0;
    					var repeated:Map<String, Int> = [];
    					while (eReg3.matchSub(animation, position.pos + len, filterPos.pos + filterPos.len))
    					{
    						var filter = eReg3.matched(0);
    						position = eReg3.matchedPos();


    						if (repeated.exists(filter))
    						{
    							var mod = '"${filter.substring(1, filter.length - 1)}_${repeated.get(filter) + 1}"';

    							animation = animation.substring(0, position.pos) + mod + animation.substring(position.pos + position.len);
    							repeated.set(filter, repeated.get(filter) + 1);
    						}
    						else
    							repeated.set(filter, 0);

    						len += position.len;

    						if (eReg2.matchSub(animation, position.pos + len))
    						{
    							var pos = eReg2.matchedPos();
    							len += (pos.pos - position.pos) + pos.len;
    						}
    					}

    					position = eReg2.matchedPos();
    				}

    				lastMatch = position.pos + position.len;
    			}
    			*/
    			var json:AnimAtlas = haxe.Json.parse(animation);

    			anim._loadAtlas(json);

    			if (anim != null && anim.curInstance != null)
    				origin = anim.curInstance.symbol.transformationPoint;

    		}
    	}
    public function new(X:Float = 0, Y:Float = 0, ?directoryPath:String, ?Settings:Settings)
    	{
    		super(X, Y);
    		anim = new FlxAnim(this);
    		showPivot = false;
    		if (directoryPath != null)
    			loadAtlas(directoryPath);
    		if (Settings != null)
    			setTheSettings(Settings);


    		rect = Rectangle.__pool.get();
    	}
    function parseElement(instance:FlxElement, m:FlxMatrix, colorFilter:ColorTransform, ?filterInstance:{?instance:FlxElement}
    function renderFilter(filterInstance:IFilterable, filters:Array<BitmapFilter>, renderer:FlxAnimateFilterRenderer, ?mask:FlxCamera)
    	{
    		var filterCamera = filterInstance._filterCamera;
    		filterCamera.render();

    		var rect = filterCamera.canvas.getBounds(null);

    		if (filters != null && filters.length > 0)
    		{
    			var extension = Rectangle.__pool.get();

    			for (filter in filters)
    			{
    				@:privateAccess
    				extension.__expand(-filter.__leftExtension,
    					-filter.__topExtension, filter.__leftExtension
    					+ filter.__rightExtension,
    					filter.__topExtension
    					+ filter.__bottomExtension);
    			}
    			rect.width += extension.width;
    			rect.height += extension.height;
    			rect.x = extension.x;
    			rect.y = extension.y;

    			Rectangle.__pool.release(extension);
    		}

    		filterInstance.updateBitmaps(rect);

    		var gfx = renderer.graphicstoBitmapData(filterCamera.canvas.graphics, filterInstance._bmp1);

    		if (gfx == null) return;

    		var gfxMask = null;

    		var b = Rectangle.__pool.get();

    		@:privateAccess
    		filterCamera.canvas.__getBounds(b, filterInstance._filterMatrix);

    		var point:FlxPoint = null;

    		renderer.applyFilter(gfx, filterInstance._filterFrame.parent.bitmap, filterInstance._bmp1, filterInstance._bmp2, filters, rect, gfxMask, point);
    		point = FlxDestroyUtil.put(point);

    		if (filters != null && filters.length > 0)
    			filterInstance._filterMatrix.translate(Math.round((b.x + rect.x)), Math.round((b.y + rect.y)));
    		else
    			filterInstance._filterMatrix.translate(Math.round((rect.x)), Math.round(rect.y));

    		@:privateAccess
    		filterCamera.clearDrawStack();
    		filterCamera.canvas.graphics.clear();

    		Rectangle.__pool.release(b);
    	}
    inline function renderLayer(frame:FlxKeyFrame, matrix:FlxMatrix, colorEffect:ColorTransform, ?instance:{?instance:FlxElement}
    function setButtonFrames(frame:Int)
    	{
    		var badPress:Bool = false;
    		var goodPress:Bool = false;
    		#if FLX_MOUSE
    		if (FlxG.mouse.pressed && FlxG.mouse.overlaps(this))
    			goodPress = true;
    		if (FlxG.mouse.pressed && !FlxG.mouse.overlaps(this) && !goodPress)
    		{
    			badPress = true;
    		}
    		if (!FlxG.mouse.pressed)
    		{
    			badPress = false;
    			goodPress = false;
    		}
    		if (FlxG.mouse.overlaps(this) && !badPress)
    		{
    			@:privateAccess
    			var event = anim.buttonMap.get(anim.curSymbol.name);
    			if (FlxG.mouse.justPressed && !pressed)
    			{
    				if (event != null)
    					new ButtonEvent((event.Callbacks != null) ? event.Callbacks.OnClick : null #if FLX_SOUND_SYSTEM, event.Sound #end).fire();
    				pressed = true;
    			}
    			frame = (FlxG.mouse.pressed) ? 2 : 1;

    			if (FlxG.mouse.justReleased && pressed)
    			{
    				if (event != null)
    					new ButtonEvent((event.Callbacks != null) ? event.Callbacks.OnRelease : null #if FLX_SOUND_SYSTEM, event.Sound #end).fire();
    				pressed = false;
    			}
    		}
    		else
    		{
    			frame = 0;
    		}
    		#else
    		FlxG.log.error("Button stuff isn't available for mobile!");
    		#end
    		return frame;
    	}
    public function setButtonPack(button:String, callbacks:ClickStuff #if FLX_SOUND_SYSTEM , sound:FlxSound #end):Void
    	{
    		@:privateAccess
    		anim.buttonMap.set(button, {Callbacks: callbacks, #if FLX_SOUND_SYSTEM Sound:  sound #end});
    	}
    public function setTheSettings(?Settings:Settings):Void
    	{
    		@:privateAccess
    		if (true)
    		{
    			antialiasing = Settings.Antialiasing;
    			if (Settings.ButtonSettings != null)
    			{
    				anim.buttonMap = Settings.ButtonSettings;
    				if (anim.symbolType != Button)
    					anim.symbolType = Button;
    			}
    			if (Settings.Reversed != null)
    				anim.reversed = Settings.Reversed;
    			if (Settings.FrameRate != null)
    				anim.framerate = (Settings.FrameRate <= 0) ? anim.metadata.frameRate : Settings.FrameRate;
    			if (Settings.OnComplete != null)
    				anim.onComplete.add(Settings.OnComplete);
    			if (Settings.ShowPivot != null)
    				showPivot = Settings.ShowPivot;
    			if (Settings.Antialiasing != null)
    				antialiasing = Settings.Antialiasing;
    			if (Settings.ScrollFactor != null)
    				scrollFactor = Settings.ScrollFactor;
    			if (Settings.Offset != null)
    				offset = Settings.Offset;
    		}
    	}
    public function set_showPivot(v:Dynamic):Dynamic {
        return showPivot = v;
    }
    public override function updateAnimation(elapsed:Float)
    	{
    		anim.update(elapsed);
    	}
}
