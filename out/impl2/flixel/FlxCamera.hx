package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxCamera {
    // ---- 字段（成员表实证，107 个）----
    public var x:Dynamic;
    public var y:Dynamic;
    public var followLerp:Dynamic;
    public var width:Dynamic;
    public var height:Dynamic;
    public var zoom:Dynamic;
    public var alpha:Dynamic;
    public var angle:Dynamic;
    public var color:Dynamic;
    public var antialiasing:Dynamic;
    public var startQuadBatch:Dynamic;
    public var startTrianglesBatch:Dynamic;
    public var getNewDrawTrianglesItem:Dynamic;
    public var clearDrawStack:Dynamic;
    public var render:Dynamic;
    public var drawPixels:Dynamic;
    public var copyPixels:Dynamic;
    public var drawTriangles:Dynamic;
    public var transformRect:Dynamic;
    public var transformPoint:Dynamic;
    public var transformVector:Dynamic;
    public var transformObject:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var updateScroll:Dynamic;
    public var bindScrollPos:Dynamic;
    public var updateFollow:Dynamic;
    public var updateFlash:Dynamic;
    public var updateFade:Dynamic;
    public var completeFade:Dynamic;
    public var updateShake:Dynamic;
    public var updateFlashSpritePosition:Dynamic;
    public var updateFlashOffset:Dynamic;
    public var updateScrollRect:Dynamic;
    public var updateInternalSpritePositions:Dynamic;
    public var follow:Dynamic;
    public var snapToTarget:Dynamic;
    public var focusOn:Dynamic;
    public var flash:Dynamic;
    public var fade:Dynamic;
    public var shake:Dynamic;
    public var stopFX:Dynamic;
    public var setFilters:Dynamic;
    public var copyFrom:Dynamic;
    public var fill:Dynamic;
    public var drawFX:Dynamic;
    public var checkResize:Dynamic;
    public var updateBlitMatrix:Dynamic;
    public var setSize:Dynamic;
    public var setPosition:Dynamic;
    public var setScrollBoundsRect:Dynamic;
    public var setScrollBounds:Dynamic;
    public var setScale:Dynamic;
    public var onResize:Dynamic;
    public var getViewRect:Dynamic;
    public var getViewMarginRect:Dynamic;
    public var containsPoint:Dynamic;
    public var containsRect:Dynamic;
    public var set_followLerp:Dynamic;
    public var set_width:Dynamic;
    public var set_height:Dynamic;
    public var set_zoom:Dynamic;
    public var set_alpha:Dynamic;
    public var set_angle:Dynamic;
    public var set_color:Dynamic;
    public var set_antialiasing:Dynamic;
    public var set_x:Dynamic;
    public var set_y:Dynamic;
    public var set_visible:Dynamic;
    public var calcOffsetX:Dynamic;
    public var calcOffsetY:Dynamic;
    public var calcMarginX:Dynamic;
    public var calcMarginY:Dynamic;
    public var get_viewMarginLeft:Dynamic;
    public var get_viewMarginTop:Dynamic;
    public var get_viewMarginRight:Dynamic;
    public var get_viewMarginBottom:Dynamic;
    public var get_viewWidth:Dynamic;
    public var get_viewHeight:Dynamic;
    public var get_viewX:Dynamic;
    public var get_viewY:Dynamic;
    public var get_viewLeft:Dynamic;
    public var get_viewTop:Dynamic;
    public var get_viewRight:Dynamic;
    public var get_viewBottom:Dynamic;
    public var get_viewOffsetX:Dynamic;
    public var set_viewOffsetX:Dynamic;
    public var get_viewOffsetY:Dynamic;
    public var set_viewOffsetY:Dynamic;
    public var get_viewOffsetWidth:Dynamic;
    public var get_viewOffsetHeight:Dynamic;
    public var get__filters:Dynamic;
    public var set__filters:Dynamic;
    public var get_camera:Dynamic;
    public var set_camera:Dynamic;
    public var get_cameras:Dynamic;
    public var set_cameras:Dynamic;
    public var get_defaultCameras:Dynamic;
    public var set_defaultCameras:Dynamic;
    public var flash:Dynamic;
    public var fade:Dynamic;
    public var shake:Dynamic;
    public var render:Dynamic;
    public var update:Dynamic;
    public var fill:Dynamic;
    public var color:Dynamic;
    public var fade:Dynamic;

    public function bindScrollPos(scrollPos:FlxPoint)
    	{
    		final minX:Null<Float> = minScrollX == null ? null : minScrollX - viewMarginLeft;
    		final maxX:Null<Float> = maxScrollX == null ? null : maxScrollX - viewMarginRight;
    		final minY:Null<Float> = minScrollY == null ? null : minScrollY - viewMarginTop;
    		final maxY:Null<Float> = maxScrollY == null ? null : maxScrollY - viewMarginBottom;

    		// keep point within bounds
    		scrollPos.x = FlxMath.bound(scrollPos.x, minX, maxX);
    		scrollPos.y = FlxMath.bound(scrollPos.y, minY, maxY);
    		return scrollPos;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.boot");
    }
    inline function calcMarginX():Void
    	{
    		viewMarginX = 0.5 * width * (scaleX - initialZoom) / scaleX;
    	}
    inline function calcMarginY():Void
    	{
    		viewMarginY = 0.5 * height * (scaleY - initialZoom) / scaleY;
    	}
    public function calcOffsetX():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.calcOffsetX");
    }
    public function calcOffsetY():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.calcOffsetY");
    }
    function checkResize():Void
    	{
    		if (FlxG.renderBlit)
    		{
    			if (width != buffer.width || height != buffer.height)
    			{
    				var oldBuffer:FlxGraphic = screen.graphic;
    				buffer = new BitmapData(width, height, true, 0);
    				screen.pixels = buffer;
    				screen.origin.zero();
    				_flashBitmap.bitmapData = buffer;
    				_flashRect.width = width;
    				_flashRect.height = height;
    				_fill = FlxDestroyUtil.dispose(_fill);
    				_fill = new BitmapData(width, height, true, FlxColor.TRANSPARENT);
    				FlxG.bitmap.removeIfNoUse(oldBuffer);
    			}

    			updateBlitMatrix();
    		}
    	}
    function clearDrawStack():Void
    	{
    		var currTiles = _headTiles;
    		var newTilesHead;

    		while (currTiles != null)
    		{
    			newTilesHead = currTiles.nextTyped;
    			currTiles.reset();
    			currTiles.nextTyped = _storageTilesHead;
    			_storageTilesHead = currTiles;
    			currTiles = newTilesHead;
    		}

    		var currTriangles:FlxDrawTrianglesItem = _headTriangles;
    		var newTrianglesHead:FlxDrawTrianglesItem;

    		while (currTriangles != null)
    		{
    			newTrianglesHead = currTriangles.nextTyped;
    			currTriangles.reset();
    			currTriangles.nextTyped = _storageTrianglesHead;
    			_storageTrianglesHead = currTriangles;
    			currTriangles = newTrianglesHead;
    		}

    		_currentDrawItem = null;
    		_headOfDrawStack = null;
    		_headTiles = null;
    		_headTriangles = null;
    	}
    function completeFade()
    	{
    		_fxFadeDuration = 0.0;
    		if (_fxFadeComplete != null)
    			_fxFadeComplete();
    	}
    public function containsPoint(point:FlxPoint, width:Float = 0, height:Float = 0):Bool
    	{
    		var contained = (point.x + width > viewMarginLeft) && (point.x < viewMarginRight)
    			&& (point.y + height > viewMarginTop) && (point.y < viewMarginBottom);
    		point.putWeak();
    		return contained;
    	}
    public function containsRect(rect:FlxRect):Bool
    	{
    		var contained = (rect.right > viewMarginLeft) && (rect.x < viewMarginRight)
    			&& (rect.bottom > viewMarginTop) && (rect.y < viewMarginBottom);
    		rect.putWeak();
    		return contained;
    	}
    public function copyFrom(Camera:FlxCamera):FlxCamera
    	{
    		setScrollBounds(Camera.minScrollX, Camera.maxScrollX, Camera.minScrollY, Camera.maxScrollY);

    		target = Camera.target;

    		if (target != null)
    		{
    			if (Camera.deadzone == null)
    			{
    				deadzone = null;
    			}
    			else
    			{
    				if (deadzone == null)
    				{
    					deadzone = FlxRect.get();
    				}
    				deadzone.copyFrom(Camera.deadzone);
    			}
    		}
    		return this;
    	}
    public function copyPixels(?frame:FlxFrame, ?pixels:BitmapData, ?sourceRect:Rectangle, destPoint:Point, ?transform:ColorTransform, ?blend:BlendMode,
    			?smoothing:Bool = false, ?shader:FlxShader):Void
    	{
    		if (FlxG.renderBlit)
    		{
    			if (pixels != null)
    			{
    				if (_useBlitMatrix)
    				{
    					_helperMatrix.identity();
    					_helperMatrix.translate(destPoint.x, destPoint.y);
    					_helperMatrix.concat(_blitMatrix);
    					buffer.draw(pixels, _helperMatrix, null, null, null, (smoothing || antialiasing));
    				}
    				else
    				{
    					_helperPoint.x = destPoint.x - Std.int(viewMarginLeft);
    					_helperPoint.y = destPoint.y - Std.int(viewMarginTop);
    					buffer.copyPixels(pixels, sourceRect, _helperPoint, null, null, true);
    				}
    			}
    			else if (frame != null)
    			{
    				// TODO: fix this case for zoom less than initial zoom...
    				frame.paint(buffer, destPoint, true);
    			}
    		}
    		else
    		{
    			_helperMatrix.identity();
    			_helperMatrix.translate(destPoint.x + frame.offset.x, destPoint.y + frame.offset.y);

    			final isColored = (transform != null && transform.hasRGBMultipliers());
    			final hasColorOffsets = (transform != null && transform.hasRGBAOffsets());

    			#if FLX_RENDER_TRIANGLE
    			final drawItem:FlxDrawTrianglesItem = startTrianglesBatch(frame.parent, smoothing, isColored, blend, hasColorOffsets, shader);
    			#else
    			final drawItem:FlxDrawQuadsItem = startQuadBatch(frame.parent, isColored, hasColorOffsets, blend, smoothing, shader);
    			#end
    			drawItem.addQuad(frame, _helperMatrix, transform);
    		}
    	}
    override public function destroy():Void
    	{
    		FlxDestroyUtil.removeChild(flashSprite, _scrollRect);

    		if (FlxG.renderBlit)
    		{
    			FlxDestroyUtil.removeChild(_scrollRect, _flashBitmap);
    			screen = FlxDestroyUtil.destroy(screen);
    			buffer = null;
    			_flashBitmap = null;
    			_fill = FlxDestroyUtil.dispose(_fill);
    		}
    		else
    		{
    			#if FLX_DEBUG
    			FlxDestroyUtil.removeChild(_scrollRect, debugLayer);
    			debugLayer = null;
    			#end

    			FlxDestroyUtil.removeChild(_scrollRect, canvas);
    			if (canvas != null)
    			{
    				for (i in 0...canvas.numChildren)
    				{
    					canvas.removeChildAt(0);
    				}
    				canvas = null;
    			}

    			if (_headOfDrawStack != null)
    			{
    				clearDrawStack();
    			}

    			_blitMatrix = null;
    			_helperMatrix = null;
    			_helperPoint = null;
    		}

    		_bounds = FlxDestroyUtil.put(_bounds);
    		scroll = FlxDestroyUtil.put(scroll);
    		targetOffset = FlxDestroyUtil.put(targetOffset);
    		deadzone = FlxDestroyUtil.put(deadzone);
    		followLead = FlxDestroyUtil.put(followLead);
    		_flashOffset = FlxDestroyUtil.put(_flashOffset);
    		_lastTargetPosition = FlxDestroyUtil.put(_lastTargetPosition);
    		_scrollTarget = FlxDestroyUtil.put(_scrollTarget);
    		_point = FlxDestroyUtil.put(_point);

    		target = null;
    		flashSprite = null;
    		_scrollRect = null;
    		_flashRect = null;
    		_flashPoint = null;
    		_fxFlashComplete = null;
    		_fxFadeComplete = null;
    		_fxShakeComplete = null;

    		super.destroy();
    	}
    function drawFX():Void
    	{
    		// Draw the "flash" special effect onto the buffer
    		if (_fxFlashAlpha > 0.0)
    		{
    			if (FlxG.renderBlit)
    			{
    				var color = _fxFlashColor;
    				color.alphaFloat *= _fxFlashAlpha;
    				fill(color);
    			}
    			else
    			{
    				final alpha = _fxFlashColor.alphaFloat * _fxFlashAlpha;
    				fill(_fxFlashColor.rgb, true, alpha, canvas.graphics);
    			}
    		}

    		// Draw the "fade" special effect onto the buffer
    		if (_fxFadeAlpha > 0.0)
    		{
    			if (FlxG.renderBlit)
    			{
    				var color = _fxFadeColor;
    				color.alphaFloat *= _fxFadeAlpha;
    				fill(color);
    			}
    			else
    			{
    				final alpha = _fxFadeColor.alphaFloat * _fxFadeAlpha;
    				fill(_fxFadeColor.rgb, true, alpha, canvas.graphics);
    			}
    		}
    	}
    public function drawPixels(?frame:FlxFrame, ?pixels:BitmapData, matrix:FlxMatrix, ?transform:ColorTransform, ?blend:BlendMode, ?smoothing:Bool = false,
    			?shader:FlxShader):Void
    	{
    		if (FlxG.renderBlit)
    		{
    			_helperMatrix.copyFrom(matrix);

    			if (_useBlitMatrix)
    			{
    				_helperMatrix.concat(_blitMatrix);
    				buffer.draw(pixels, _helperMatrix, null, null, null, (smoothing || antialiasing));
    			}
    			else
    			{
    				_helperMatrix.translate(-viewMarginLeft, -viewMarginTop);
    				buffer.draw(pixels, _helperMatrix, null, blend, null, (smoothing || antialiasing));
    			}
    		}
    		else
    		{
    			final isColored = transform != null && transform.hasRGBMultipliers();
    			final hasColorOffsets = transform != null && transform.hasRGBAOffsets();

    			#if FLX_RENDER_TRIANGLE
    			final drawItem:FlxDrawTrianglesItem = startTrianglesBatch(frame.parent, smoothing, isColored, blend, hasColorOffsets, shader);
    			#else
    			final drawItem:FlxDrawQuadsItem = startQuadBatch(frame.parent, isColored, hasColorOffsets, blend, smoothing, shader);
    			#end
    			drawItem.addQuad(frame, matrix, transform);
    		}
    	}
    public function drawTriangles(graphic:FlxGraphic, vertices:DrawData<Float>, indices:DrawData<Int>, uvtData:DrawData<Float>, ?colors:DrawData<Int>,
    			?position:FlxPoint, ?blend:BlendMode, repeat:Bool = false, smoothing:Bool = false, ?transform:ColorTransform, ?shader:FlxShader):Void
    	{
    		final cameraBounds = _bounds.set(viewMarginLeft, viewMarginTop, viewWidth, viewHeight);

    		if (FlxG.renderBlit)
    		{
    			if (position == null)
    				position = renderPoint.zero();

    			var verticesLength:Int = vertices.length;
    			var currentVertexPosition:Int = 0;

    			var tempX:Float, tempY:Float;
    			var i:Int = 0;
    			var bounds = renderRect.set();
    			drawVertices.splice(0, drawVertices.length);

    			while (i < verticesLength)
    			{
    				tempX = position.x + vertices[i];
    				tempY = position.y + vertices[i + 1];

    				drawVertices[currentVertexPosition++] = tempX;
    				drawVertices[currentVertexPosition++] = tempY;

    				if (i == 0)
    				{
    					bounds.set(tempX, tempY, 0, 0);
    				}
    				else
    				{
    					FlxDrawTrianglesItem.inflateBounds(bounds, tempX, tempY);
    				}

    				i += 2;
    			}

    			position.putWeak();

    			if (!cameraBounds.overlaps(bounds))
    			{
    				drawVertices.splice(drawVertices.length - verticesLength, verticesLength);
    			}
    			else
    			{
    				trianglesSprite.graphics.clear();
    				trianglesSprite.graphics.beginBitmapFill(graphic.bitmap, null, repeat, smoothing);
    				trianglesSprite.graphics.drawTriangles(drawVertices, indices, uvtData);
    				trianglesSprite.graphics.endFill();

    				// TODO: check this block of code for cases, when zoom < 1 (or initial zoom?)...
    				if (_useBlitMatrix)
    					_helperMatrix.copyFrom(_blitMatrix);
    				else
    				{
    					_helperMatrix.identity();
    					_helperMatrix.translate(-viewMarginLeft, -viewMarginTop);
    				}

    				buffer.draw(trianglesSprite, _helperMatrix, transform);

    				#if FLX_DEBUG
    				if (FlxG.debugger.drawDebug)
    				{
    					var gfx:Graphics = FlxSpriteUtil.flashGfx;
    					gfx.clear();
    					gfx.lineStyle(1, FlxColor.BLUE, 0.5);
    					gfx.drawTriangles(drawVertices, indices);
    					buffer.draw(FlxSpriteUtil.flashGfxSprite, _helperMatrix);
    				}
    				#end
    				// End of TODO...
    			}

    			bounds.put();
    		}
    		else
    		{
    			final isColored = (colors != null && colors.length != 0) || (transform != null && transform.hasRGBMultipliers());
    			final hasColorOffsets = (transform != null && transform.hasRGBAOffsets());

    			final drawItem = startTrianglesBatch(graphic, smoothing, isColored, blend, hasColorOffsets, shader);
    			drawItem.addTriangles(vertices, indices, uvtData, colors, position, cameraBounds, transform);
    		}
    	}
    public function fade(Color:FlxColor = FlxColor.BLACK, Duration:Float = 1, FadeIn:Bool = false, ?OnComplete:Void->Void, Force:Bool = false):Void
    	{
    		if (_fxFadeDuration > 0 && !Force)
    			return;

    		_fxFadeColor = Color;
    		if (Duration <= 0)
    			Duration = 0.000001;

    		_fxFadeIn = FadeIn;
    		_fxFadeDuration = Duration;
    		_fxFadeComplete = OnComplete;

    		_fxFadeAlpha = _fxFadeIn ? 0.999999 : 0.000001;
    	}
    public function fill(Color:FlxColor, BlendAlpha:Bool = true, FxAlpha:Float = 1.0, ?graphics:Graphics):Void
    	{
    		if (FlxG.renderBlit)
    		{
    			if (BlendAlpha)
    			{
    				_fill.fillRect(_flashRect, Color);
    				buffer.copyPixels(_fill, _flashRect, _flashPoint, null, null, BlendAlpha);
    			}
    			else
    			{
    				buffer.fillRect(_flashRect, Color);
    			}
    		}
    		else
    		{
    			final targetGraphics = (graphics == null) ? canvas.graphics : graphics;

    			targetGraphics.overrideBlendMode(null);
    			targetGraphics.beginFill(Color, FxAlpha);
    			// i'm drawing rect with these parameters to avoid light lines at the top and left of the camera,
    			// which could appear while cameras fading
    			targetGraphics.drawRect(viewMarginLeft - 1, viewMarginTop - 1, viewWidth + 2, viewHeight + 2);
    			targetGraphics.endFill();
    		}
    	}
    public function flash(Color:FlxColor = FlxColor.WHITE, Duration:Float = 1, ?OnComplete:Void->Void, Force:Bool = false):Void
    	{
    		if (!Force && (_fxFlashAlpha > 0.0))
    			return;

    		_fxFlashColor = Color;
    		if (Duration <= 0)
    			Duration = 0.000001;
    		_fxFlashDuration = Duration;
    		_fxFlashComplete = OnComplete;
    		_fxFlashAlpha = 1.0;
    	}
    public inline function focusOn(point:FlxPoint):Void
    	{
    		scroll.set(point.x - width * 0.5, point.y - height * 0.5);
    		point.putWeak();
    	}
    public function follow(target:FlxObject, style = LOCKON, lerp = 1.0):Void
    	{
    		this.style = style;
    		this.target = target;
    		followLerp = lerp;
    		_lastTargetPosition = FlxDestroyUtil.put(_lastTargetPosition);
    		deadzone = FlxDestroyUtil.put(deadzone);

    		switch (style)
    		{
    			case LOCKON:
    				var w:Float = 0;
    				var h:Float = 0;
    				if (target != null)
    				{
    					w = target.width;
    					h = target.height;
    				}
    				deadzone = FlxRect.get((width - w) / 2, (height - h) / 2 - h * 0.25, w, h);

    			case PLATFORMER:
    				final w:Float = (width / 8);
    				final h:Float = (height / 3);
    				deadzone = FlxRect.get((width - w) / 2, (height - h) / 2 - h * 0.25, w, h);

    			case TOPDOWN:
    				final helper = Math.max(width, height) / 4;
    				deadzone = FlxRect.get((width - helper) / 2, (height - helper) / 2, helper, helper);

    			case TOPDOWN_TIGHT:
    				final helper = Math.max(width, height) / 8;
    				deadzone = FlxRect.get((width - helper) / 2, (height - helper) / 2, helper, helper);

    			case SCREEN_BY_SCREEN:
    				deadzone = FlxRect.get(0, 0, width, height);

    			case NO_DEAD_ZONE:
    				deadzone = null;
    		}
    	}
    public function getNewDrawTrianglesItem(graphic:FlxGraphic, smoothing:Bool = false, isColored:Bool = false, ?blend:BlendMode, ?hasColorOffsets:Bool, ?shader:FlxShader):FlxDrawTrianglesItem
    	{
    		var itemToReturn:FlxDrawTrianglesItem = null;

    		if (_storageTrianglesHead != null)
    		{
    			itemToReturn = _storageTrianglesHead;
    			var newHead:FlxDrawTrianglesItem = _storageTrianglesHead.nextTyped;
    			itemToReturn.reset();
    			_storageTrianglesHead = newHead;
    		}
    		else
    		{
    			itemToReturn = new FlxDrawTrianglesItem();
    		}

    		itemToReturn.graphics = graphic;
    		itemToReturn.antialiasing = smoothing;
    		itemToReturn.colored = isColored;
    		itemToReturn.blend = blend;
    		itemToReturn.hasColorOffsets = hasColorOffsets;
    		itemToReturn.shader = shader;

    		itemToReturn.nextTyped = _headTriangles;
    		_headTriangles = itemToReturn;

    		if (_headOfDrawStack == null)
    		{
    			_headOfDrawStack = itemToReturn;
    		}

    		if (_currentDrawItem != null)
    		{
    			_currentDrawItem.next = itemToReturn;
    		}

    		_currentDrawItem = itemToReturn;

    		return itemToReturn;
    	}
    public function getViewMarginRect(?rect:FlxRect)
    	{
    		if (rect == null)
    			rect = FlxRect.get();

    		return rect.set(viewMarginLeft, viewMarginTop, viewWidth, viewHeight);
    	}
    public function getViewRect():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.getViewRect");
    }
    public function get__filters():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get__filters");
    }
    override function get_camera():FlxCamera throw "don't reference camera.camera";

    	@:deprecated("don't reference camera.camera")
    	@:noCompletion
    	override function set_camera(value:FlxCamera):FlxCamera throw "don't reference camera.camera";

    	@:deprecated("don't reference camera.cameras")
    	@:noCompletion
    	override function get_cameras():Array<FlxCamera> throw "don't reference camera.cameras";

    	@:deprecated("don't reference camera.cameras")
    	@:noCompletion
    	override function set_cameras(value:Array<FlxCamera>):Array<FlxCamera> throw "don't reference camera.cameras";

    }

    enum FlxCameraFollowStyle
    {
    	/**
    	 * Camera has no deadzone, just tracks the focus object directly.
    	 */
    	LOCKON;

    	/**
    	 * Camera's deadzone is narrow but tall.
    	 */
    	PLATFORMER;

    	/**
    	 * Camera's deadzone is a medium-size square around the focus object.
    	 */
    	TOPDOWN;

    	/**
    	 * Camera's deadzone is a small square around the focus object.
    	 */
    	TOPDOWN_TIGHT;

    	/**
    	 * Camera will move screenwise.
    	 */
    	SCREEN_BY_SCREEN;

    	/**
    	 * Camera has no deadzone, just tracks the focus object directly and centers it.
    	 */
    	NO_DEAD_ZONE;
    }
    override function get_cameras():Array<FlxCamera> throw "don't reference camera.cameras";

    	@:deprecated("don't reference camera.cameras")
    	@:noCompletion
    	override function set_cameras(value:Array<FlxCamera>):Array<FlxCamera> throw "don't reference camera.cameras";

    }

    enum FlxCameraFollowStyle
    {
    	/**
    	 * Camera has no deadzone, just tracks the focus object directly.
    	 */
    	LOCKON;

    	/**
    	 * Camera's deadzone is narrow but tall.
    	 */
    	PLATFORMER;

    	/**
    	 * Camera's deadzone is a medium-size square around the focus object.
    	 */
    	TOPDOWN;

    	/**
    	 * Camera's deadzone is a small square around the focus object.
    	 */
    	TOPDOWN_TIGHT;

    	/**
    	 * Camera will move screenwise.
    	 */
    	SCREEN_BY_SCREEN;

    	/**
    	 * Camera has no deadzone, just tracks the focus object directly and centers it.
    	 */
    	NO_DEAD_ZONE;
    }
    static inline function get_defaultCameras():Array<FlxCamera>
    	{
    		return _defaultCameras;
    	}
    inline function get_viewBottom():Float
    	{
    		return scroll.y + viewMarginBottom;
    	}
    inline function get_viewHeight():Float
    	{
    		return height - viewMarginY * 2;
    	}
    public function get_viewLeft():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get_viewLeft");
    }
    inline function get_viewMarginBottom():Float
    	{
    		return height - viewMarginY;
    	}
    inline function get_viewMarginLeft():Float
    	{
    		return viewMarginX;
    	}
    inline function get_viewMarginRight():Float
    	{
    		return width - viewMarginX;
    	}
    inline function get_viewMarginTop():Float
    	{
    		return viewMarginY;
    	}
    public function get_viewOffsetHeight():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get_viewOffsetHeight");
    }
    public function get_viewOffsetWidth():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get_viewOffsetWidth");
    }
    public function get_viewOffsetX():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get_viewOffsetX");
    }
    public function get_viewOffsetY():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get_viewOffsetY");
    }
    inline function get_viewRight():Float
    	{
    		return scroll.x + viewMarginRight;
    	}
    public function get_viewTop():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.get_viewTop");
    }
    inline function get_viewWidth():Float
    	{
    		return width - viewMarginX * 2;
    	}
    inline function get_viewX():Float
    	{
    		return scroll.x + viewMarginX;
    	}
    inline function get_viewY():Float
    	{
    		return scroll.y + viewMarginY;
    	}
    public function new(x = 0.0, y = 0.0, width = 0, height = 0, zoom = 0.0)
    	{
    		super();

    		this.x = x;
    		this.y = y;

    		if (zoom == 0)
    			zoom = defaultZoom;

    		// Use the game dimensions if width / height are <= 0
    		if (width <= 0)
    			width = Math.ceil(FlxG.width / zoom);
    		if (height <= 0)
    			height = Math.ceil(FlxG.height / zoom);

    		this.width = width;
    		this.height = height;
    		_flashRect = new Rectangle(0, 0, width, height);

    		flashSprite.addChild(_scrollRect);
    		_scrollRect.scrollRect = new Rectangle();

    		pixelPerfectRender = FlxG.renderBlit;

    		if (FlxG.renderBlit)
    		{
    			screen = new FlxSprite();
    			buffer = new BitmapData(width, height, true, 0);
    			screen.pixels = buffer;
    			screen.origin.zero();
    			_flashBitmap = new Bitmap(buffer);
    			_scrollRect.addChild(_flashBitmap);
    			_fill = new BitmapData(width, height, true, FlxColor.TRANSPARENT);
    		}
    		else
    		{
    			canvas = new Sprite();
    			_scrollRect.addChild(canvas);

    			#if FLX_DEBUG
    			debugLayer = new Sprite();
    			_scrollRect.addChild(debugLayer);
    			#end
    		}

    		set_color(FlxColor.WHITE);

    		// sets the scale of flash sprite, which in turn loads flashOffset values
    		this.zoom = initialZoom = zoom;

    		updateScrollRect();
    		updateFlashOffset();
    		updateFlashSpritePosition();
    		updateInternalSpritePositions();

    		bgColor = FlxG.cameras.bgColor;
    	}
    public function onResize():Void
    	{
    		updateFlashOffset();
    		setScale(scaleX, scaleY);
    	}
    function render():Void
    	{
    		flashSprite.filters = filtersEnabled ? filters : null;

    		var currItem:FlxDrawBaseItem<Dynamic> = _headOfDrawStack;
    		while (currItem != null)
    		{
    			currItem.render(this);
    			currItem = currItem.next;
    		}
    	}
    public function setFilters():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.setFilters");
    }
    public inline function setPosition(X:Float = 0, Y:Float = 0):Void
    	{
    		x = X;
    		y = Y;
    	}
    public function setScale(X:Float, Y:Float):Void
    	{
    		scaleX = X;
    		scaleY = Y;

    		totalScaleX = scaleX * FlxG.scaleMode.scale.x;
    		totalScaleY = scaleY * FlxG.scaleMode.scale.y;

    		if (FlxG.renderBlit)
    		{
    			updateBlitMatrix();

    			if (_useBlitMatrix)
    			{
    				_flashBitmap.scaleX = initialZoom * FlxG.scaleMode.scale.x;
    				_flashBitmap.scaleY = initialZoom * FlxG.scaleMode.scale.y;
    			}
    			else
    			{
    				_flashBitmap.scaleX = totalScaleX;
    				_flashBitmap.scaleY = totalScaleY;
    			}
    		}

    		calcMarginX();
    		calcMarginY();

    		updateScrollRect();
    		updateInternalSpritePositions();

    		FlxG.cameras.cameraResized.dispatch(this);
    	}
    public function setScrollBounds(MinX:Null<Float>, MaxX:Null<Float>, MinY:Null<Float>, MaxY:Null<Float>):Void
    	{
    		minScrollX = MinX;
    		maxScrollX = MaxX;
    		minScrollY = MinY;
    		maxScrollY = MaxY;
    		updateScroll();
    	}
    public function setScrollBoundsRect(X:Float = 0, Y:Float = 0, Width:Float = 0, Height:Float = 0, UpdateWorld:Bool = false):Void
    	{
    		if (UpdateWorld)
    		{
    			FlxG.worldBounds.set(X, Y, Width, Height);
    		}

    		setScrollBounds(X, X + Width, Y, Y + Height);
    	}
    public inline function setSize(Width:Int, Height:Int)
    	{
    		width = Width;
    		height = Height;
    	}
    public function set__filters():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.set__filters");
    }
    function set_alpha(Alpha:Float):Float
    	{
    		alpha = FlxMath.bound(Alpha, 0, 1);
    		if (FlxG.renderBlit)
    		{
    			_flashBitmap.alpha = Alpha;
    		}
    		else
    		{
    			canvas.alpha = Alpha;
    		}
    		return Alpha;
    	}
    function set_angle(Angle:Float):Float
    	{
    		angle = Angle;
    		flashSprite.rotation = Angle;
    		return Angle;
    	}
    function set_antialiasing(Antialiasing:Bool):Bool
    	{
    		antialiasing = Antialiasing;
    		if (FlxG.renderBlit)
    		{
    			_flashBitmap.smoothing = Antialiasing;
    		}
    		return Antialiasing;
    	}
    override function set_camera(value:FlxCamera):FlxCamera throw "don't reference camera.camera";

    	@:deprecated("don't reference camera.cameras")
    	@:noCompletion
    	override function get_cameras():Array<FlxCamera> throw "don't reference camera.cameras";

    	@:deprecated("don't reference camera.cameras")
    	@:noCompletion
    	override function set_cameras(value:Array<FlxCamera>):Array<FlxCamera> throw "don't reference camera.cameras";

    }

    enum FlxCameraFollowStyle
    {
    	/**
    	 * Camera has no deadzone, just tracks the focus object directly.
    	 */
    	LOCKON;

    	/**
    	 * Camera's deadzone is narrow but tall.
    	 */
    	PLATFORMER;

    	/**
    	 * Camera's deadzone is a medium-size square around the focus object.
    	 */
    	TOPDOWN;

    	/**
    	 * Camera's deadzone is a small square around the focus object.
    	 */
    	TOPDOWN_TIGHT;

    	/**
    	 * Camera will move screenwise.
    	 */
    	SCREEN_BY_SCREEN;

    	/**
    	 * Camera has no deadzone, just tracks the focus object directly and centers it.
    	 */
    	NO_DEAD_ZONE;
    }
    override function set_cameras(value:Array<FlxCamera>):Array<FlxCamera> throw "don't reference camera.cameras";

    }

    enum FlxCameraFollowStyle
    {
    	/**
    	 * Camera has no deadzone, just tracks the focus object directly.
    	 */
    	LOCKON;

    	/**
    	 * Camera's deadzone is narrow but tall.
    	 */
    	PLATFORMER;

    	/**
    	 * Camera's deadzone is a medium-size square around the focus object.
    	 */
    	TOPDOWN;

    	/**
    	 * Camera's deadzone is a small square around the focus object.
    	 */
    	TOPDOWN_TIGHT;

    	/**
    	 * Camera will move screenwise.
    	 */
    	SCREEN_BY_SCREEN;

    	/**
    	 * Camera has no deadzone, just tracks the focus object directly and centers it.
    	 */
    	NO_DEAD_ZONE;
    }
    function set_color(Color:FlxColor):FlxColor
    	{
    		color = Color;
    		var colorTransform:ColorTransform;

    		if (FlxG.renderBlit)
    		{
    			if (_flashBitmap == null)
    			{
    				return Color;
    			}
    			colorTransform = _flashBitmap.transform.colorTransform;
    		}
    		else
    		{
    			colorTransform = canvas.transform.colorTransform;
    		}

    		colorTransform.redMultiplier = color.redFloat;
    		colorTransform.greenMultiplier = color.greenFloat;
    		colorTransform.blueMultiplier = color.blueFloat;

    		if (FlxG.renderBlit)
    		{
    			_flashBitmap.transform.colorTransform = colorTransform;
    		}
    		else
    		{
    			canvas.transform.colorTransform = colorTransform;
    		}

    		return Color;
    	}
    static inline function set_defaultCameras(value:Array<FlxCamera>):Array<FlxCamera>
    	{
    		return _defaultCameras = value;
    	}
    public function set_followLerp():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.set_followLerp");
    }
    function set_height(Value:Int):Int
    	{
    		if (height != Value && Value > 0)
    		{
    			height = Value;
    			calcMarginY();
    			updateFlashOffset();
    			updateScrollRect();
    			updateInternalSpritePositions();

    			FlxG.cameras.cameraResized.dispatch(this);
    		}
    		return Value;
    	}
    public function set_viewOffsetX():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.set_viewOffsetX");
    }
    public function set_viewOffsetY():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxCamera.set_viewOffsetY");
    }
    override function set_visible(visible:Bool):Bool
    	{
    		if (flashSprite != null)
    		{
    			flashSprite.visible = visible;
    		}
    		return this.visible = visible;
    	}
    function set_width(Value:Int):Int
    	{
    		if (width != Value && Value > 0)
    		{
    			width = Value;
    			calcMarginX();
    			updateFlashOffset();
    			updateScrollRect();
    			updateInternalSpritePositions();

    			FlxG.cameras.cameraResized.dispatch(this);
    		}
    		return Value;
    	}
    function set_x(x:Float):Float
    	{
    		this.x = x;
    		updateFlashSpritePosition();
    		return x;
    	}
    function set_y(y:Float):Float
    	{
    		this.y = y;
    		updateFlashSpritePosition();
    		return y;
    	}
    function set_zoom(Zoom:Float):Float
    	{
    		zoom = (Zoom == 0) ? defaultZoom : Zoom;
    		setScale(zoom, zoom);
    		return zoom;
    	}
    public function shake(Intensity:Float = 0.05, Duration:Float = 0.5, ?OnComplete:Void->Void, Force:Bool = true, ?Axes:FlxAxes):Void
    	{
    		if (Axes == null)
    			Axes = XY;

    		if (!Force && _fxShakeDuration > 0)
    			return;

    		_fxShakeIntensity = Intensity;
    		_fxShakeDuration = Duration;
    		_fxShakeComplete = OnComplete;
    		_fxShakeAxes = Axes;
    	}
    public function snapToTarget():Void
    	{
    		updateFollow();
    		scroll.copyFrom(_scrollTarget);
    	}
    public function startQuadBatch(graphic:FlxGraphic, colored:Bool, hasColorOffsets:Bool = false, ?blend:BlendMode, smooth:Bool = false, ?shader:FlxShader)
    	{
    		#if FLX_RENDER_TRIANGLE
    		return startTrianglesBatch(graphic, smooth, colored, blend);
    		#else
    		var itemToReturn = null;

    		if (_currentDrawItem != null
    			&& _currentDrawItem.type == FlxDrawItemType.TILES
    			&& _headTiles.graphics == graphic
    			&& _headTiles.blend == blend
    			&& _headTiles.antialiasing == smooth
    			&& _headTiles.shader == shader)
    		{
    			if (colored && _headTiles.colored == false)
    				_headTiles.colored = true;

    			if (hasColorOffsets && _headTiles.hasColorOffsets == false)
    				_headTiles.hasColorOffsets = true;

    			return _headTiles;
    		}

    		if (_storageTilesHead != null)
    		{
    			itemToReturn = _storageTilesHead;
    			var newHead = _storageTilesHead.nextTyped;
    			itemToReturn.reset();
    			_storageTilesHead = newHead;
    		}
    		else
    		{
    			itemToReturn = new FlxDrawQuadsItem();
    		}

    		// TODO: catch this error when the dev actually messes up, not in the draw phase
    		if (graphic.isDestroyed)
    			throw 'Cannot queue ${graphic.key}. This sprite was destroyed.';

    		itemToReturn.graphics = graphic;
    		itemToReturn.antialiasing = smooth;
    		itemToReturn.colored = colored;
    		itemToReturn.hasColorOffsets = hasColorOffsets;
    		itemToReturn.blend = blend;
    		itemToReturn.shader = shader;

    		itemToReturn.nextTyped = _headTiles;
    		_headTiles = itemToReturn;

    		if (_headOfDrawStack == null)
    		{
    			_headOfDrawStack = itemToReturn;
    		}

    		if (_currentDrawItem != null)
    		{
    			_currentDrawItem.next = itemToReturn;
    		}

    		_currentDrawItem = itemToReturn;

    		return itemToReturn;
    		#end
    	}
    public function startTrianglesBatch(graphic:FlxGraphic, smoothing:Bool = false, isColored:Bool = false, ?blend:BlendMode, ?hasColorOffsets:Bool, ?shader:FlxShader):FlxDrawTrianglesItem
    	{
    		if (_currentDrawItem != null
    			&& _currentDrawItem.type == FlxDrawItemType.TRIANGLES
    			&& _headTriangles.graphics == graphic
    			&& _headTriangles.antialiasing == smoothing
    			&& _headTriangles.blend == blend
    			&& _headTriangles.shader == shader
    			)
    		{
    			if (isColored && _headTriangles.colored == false)
    				_headTriangles.colored = true;

    			if (hasColorOffsets && _headTriangles.hasColorOffsets == false)
    				_headTriangles.hasColorOffsets = true;

    			return _headTriangles;
    		}

    		return getNewDrawTrianglesItem(graphic, smoothing, isColored, blend, hasColorOffsets, shader);
    	}
    public function stopFX():Void
    	{
    		_fxFadeAlpha = 0.0;
    		_fxFadeDuration = 0.0;
    		_fxFlashAlpha = 0.0;
    		updateFlashSpritePosition();
    		_fxShakeDuration = 0.0;
    	}
    function transformObject(object:DisplayObject):DisplayObject
    	{
    		object.scaleX *= totalScaleX;
    		object.scaleY *= totalScaleY;

    		object.x -= scroll.x * totalScaleX;
    		object.y -= scroll.y * totalScaleY;

    		object.x -= 0.5 * width * (scaleX - initialZoom) * FlxG.scaleMode.scale.x;
    		object.y -= 0.5 * height * (scaleY - initialZoom) * FlxG.scaleMode.scale.y;

    		return object;
    	}
    function transformPoint(point:FlxPoint):FlxPoint
    	{
    		if (FlxG.renderBlit)
    		{
    			point.subtract(viewMarginLeft, viewMarginTop);

    			if (_useBlitMatrix)
    				point.scale(zoom);
    		}

    		return point;
    	}
    function transformRect(rect:FlxRect):FlxRect
    	{
    		if (FlxG.renderBlit)
    		{
    			rect.offset(-viewMarginLeft, -viewMarginTop);

    			if (_useBlitMatrix)
    			{
    				rect.x *= zoom;
    				rect.y *= zoom;
    				rect.width *= zoom;
    				rect.height *= zoom;
    			}
    		}

    		return rect;
    	}
    inline function transformVector(vector:FlxPoint):FlxPoint
    	{
    		if (FlxG.renderBlit && _useBlitMatrix)
    			vector.scale(zoom);

    		return vector;
    	}
    override public function update(elapsed:Float):Void
    	{
    		// follow the target, if there is one
    		if (target != null)
    		{
    			updateFollow();
    			updateLerp(elapsed);
    		}

    		updateScroll();
    		updateFlash(elapsed);
    		updateFade(elapsed);

    		updateFlashSpritePosition();
    		updateShake(elapsed);
    	}
    inline function updateBlitMatrix():Void
    	{
    		_blitMatrix.identity();
    		_blitMatrix.translate(-viewMarginLeft, -viewMarginTop);
    		_blitMatrix.scale(scaleX, scaleY);

    		_useBlitMatrix = (scaleX < initialZoom) || (scaleY < initialZoom);
    	}
    function updateFade(elapsed:Float):Void
    	{
    		if (_fxFadeDuration == 0.0)
    			return;

    		if (_fxFadeIn)
    		{
    			_fxFadeAlpha -= elapsed / _fxFadeDuration;
    			if (_fxFadeAlpha <= 0.0)
    			{
    				_fxFadeAlpha = 0.0;
    				completeFade();
    			}
    		}
    		else
    		{
    			_fxFadeAlpha += elapsed / _fxFadeDuration;
    			if (_fxFadeAlpha >= 1.0)
    			{
    				_fxFadeAlpha = 1.0;
    				completeFade();
    			}
    		}
    	}
    function updateFlash(elapsed:Float):Void
    	{
    		// Update the "flash" special effect
    		if (_fxFlashAlpha > 0.0)
    		{
    			_fxFlashAlpha -= elapsed / _fxFlashDuration;
    			if ((_fxFlashAlpha <= 0) && (_fxFlashComplete != null))
    			{
    				_fxFlashComplete();
    			}
    		}
    	}
    function updateFlashOffset():Void
    	{
    		_flashOffset.x = width * 0.5 * FlxG.scaleMode.scale.x * initialZoom;
    		_flashOffset.y = height * 0.5 * FlxG.scaleMode.scale.y * initialZoom;
    	}
    function updateFlashSpritePosition():Void
    	{
    		if (flashSprite != null)
    		{
    			flashSprite.x = x * FlxG.scaleMode.scale.x + _flashOffset.x;
    			flashSprite.y = y * FlxG.scaleMode.scale.y + _flashOffset.y;
    		}
    	}
    function updateFollow():Void
    	{
    		// Either follow the object closely,
    		// or double check our deadzone and update accordingly.
    		if (deadzone == null)
    		{
    			target.getMidpoint(_point);
    			_point.add(targetOffset);
    			_scrollTarget.set(_point.x - width * 0.5, _point.y - height * 0.5);
    		}
    		else
    		{
    			var edge:Float;
    			var targetX:Float = target.x + targetOffset.x;
    			var targetY:Float = target.y + targetOffset.y;

    			if (style == SCREEN_BY_SCREEN)
    			{
    				if (targetX >= viewRight)
    				{
    					_scrollTarget.x += viewWidth;
    				}
    				else if (targetX + target.width < viewLeft)
    				{
    					_scrollTarget.x -= viewWidth;
    				}

    				if (targetY >= viewBottom)
    				{
    					_scrollTarget.y += viewHeight;
    				}
    				else if (targetY + target.height < viewTop)
    				{
    					_scrollTarget.y -= viewHeight;
    				}

    				// without this we see weird behavior when switching to SCREEN_BY_SCREEN at arbitrary scroll positions
    				bindScrollPos(_scrollTarget);
    			}
    			else
    			{
    				edge = targetX - deadzone.x;
    				if (_scrollTarget.x > edge)
    				{
    					_scrollTarget.x = edge;
    				}
    				edge = targetX + target.width - deadzone.x - deadzone.width;
    				if (_scrollTarget.x < edge)
    				{
    					_scrollTarget.x = edge;
    				}

    				edge = targetY - deadzone.y;
    				if (_scrollTarget.y > edge)
    				{
    					_scrollTarget.y = edge;
    				}
    				edge = targetY + target.height - deadzone.y - deadzone.height;
    				if (_scrollTarget.y < edge)
    				{
    					_scrollTarget.y = edge;
    				}
    			}

    			if ((target is FlxSprite))
    			{
    				if (_lastTargetPosition == null)
    				{
    					_lastTargetPosition = FlxPoint.get(target.x, target.y); // Creates this point.
    				}
    				_scrollTarget.x += (target.x - _lastTargetPosition.x) * followLead.x;
    				_scrollTarget.y += (target.y - _lastTargetPosition.y) * followLead.y;

    				_lastTargetPosition.x = target.x;
    				_lastTargetPosition.y = target.y;
    			}
    		}
    	}
    function updateInternalSpritePositions():Void
    	{
    		if (FlxG.renderBlit)
    		{
    			if (_flashBitmap != null)
    			{
    				_flashBitmap.x = 0;
    				_flashBitmap.y = 0;
    			}
    		}
    		else
    		{
    			if (canvas != null)
    			{
    				canvas.x = -0.5 * width * (scaleX - initialZoom) * FlxG.scaleMode.scale.x;
    				canvas.y = -0.5 * height * (scaleY - initialZoom) * FlxG.scaleMode.scale.y;

    				canvas.scaleX = totalScaleX;
    				canvas.scaleY = totalScaleY;

    				#if FLX_DEBUG
    				if (debugLayer != null)
    				{
    					debugLayer.x = canvas.x;
    					debugLayer.y = canvas.y;

    					debugLayer.scaleX = totalScaleX;
    					debugLayer.scaleY = totalScaleY;
    				}
    				#end
    			}
    		}
    	}
    public function updateScroll():Void
    	{
    		// Make sure we didn't go outside the camera's bounds
    		bindScrollPos(scroll);
    	}
    function updateScrollRect():Void
    	{
    		var rect:Rectangle = (_scrollRect != null) ? _scrollRect.scrollRect : null;

    		if (rect != null)
    		{
    			rect.x = rect.y = 0;

    			rect.width = width * initialZoom * FlxG.scaleMode.scale.x;
    			rect.height = height * initialZoom * FlxG.scaleMode.scale.y;

    			_scrollRect.scrollRect = rect;

    			_scrollRect.x = -0.5 * rect.width;
    			_scrollRect.y = -0.5 * rect.height;
    		}
    	}
    function updateShake(elapsed:Float):Void
    	{
    		if (_fxShakeDuration > 0)
    		{
    			_fxShakeDuration -= elapsed;
    			if (_fxShakeDuration <= 0)
    			{
    				if (_fxShakeComplete != null)
    				{
    					_fxShakeComplete();
    				}
    			}
    			else
    			{
    				final pixelPerfect = pixelPerfectShake == null ? pixelPerfectRender : pixelPerfectShake;
    				if (_fxShakeAxes.x)
    				{
    					var shakePixels = FlxG.random.float(-1, 1) * _fxShakeIntensity * width;
    					if (pixelPerfect)
    						shakePixels = Math.round(shakePixels);

    					flashSprite.x += shakePixels * zoom * FlxG.scaleMode.scale.x;
    				}

    				if (_fxShakeAxes.y)
    				{
    					var shakePixels = FlxG.random.float(-1, 1) * _fxShakeIntensity * height;
    					if (pixelPerfect)
    						shakePixels = Math.round(shakePixels);

    					flashSprite.y += shakePixels * zoom * FlxG.scaleMode.scale.y;
    				}
    			}
    		}
    	}
}
