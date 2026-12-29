package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSprite {
    // ---- 字段（成员表实证，78 个）----
    public var alpha:Dynamic;
    public var color:Dynamic;
    public var useFramePixels:Dynamic;
    public var antialiasing:Dynamic;
    public var frame:Dynamic;
    public var frames:Dynamic;
    public var graphic:Dynamic;
    public var alpha:Dynamic;
    public var facing:Dynamic;
    public var flipX:Dynamic;
    public var flipY:Dynamic;
    public var blend:Dynamic;
    public var color:Dynamic;
    public var clipRect:Dynamic;
    public var initVars:Dynamic;
    public var destroy:Dynamic;
    public var clone:Dynamic;
    public var loadGraphicFromSprite:Dynamic;
    public var loadGraphic:Dynamic;
    public var loadRotatedGraphic:Dynamic;
    public var loadRotatedFrame:Dynamic;
    public var makeGraphic:Dynamic;
    public var graphicLoaded:Dynamic;
    public var resetSize:Dynamic;
    public var resetFrameSize:Dynamic;
    public var resetSizeFromFrame:Dynamic;
    public var resetFrame:Dynamic;
    public var setGraphicSize:Dynamic;
    public var updateHitbox:Dynamic;
    public var resetHelpers:Dynamic;
    public var update:Dynamic;
    public var updateAnimation:Dynamic;
    public var checkEmptyFrame:Dynamic;
    public var draw:Dynamic;
    public var drawSimple:Dynamic;
    public var drawComplex:Dynamic;
    public var stamp:Dynamic;
    public var drawFrame:Dynamic;
    public var centerOffsets:Dynamic;
    public var centerOrigin:Dynamic;
    public var replaceColor:Dynamic;
    public var setColorTransform:Dynamic;
    public var updateColorTransform:Dynamic;
    public var pixelsOverlapPoint:Dynamic;
    public var getPixelAt:Dynamic;
    public var getPixelAtScreen:Dynamic;
    public var transformWorldToPixels:Dynamic;
    public var transformWorldToPixelsSimple:Dynamic;
    public var transformScreenToPixels:Dynamic;
    public var calcFrame:Dynamic;
    public var updateFramePixels:Dynamic;
    public var getGraphicMidpoint:Dynamic;
    public var isOnScreen:Dynamic;
    public var isSimpleRender:Dynamic;
    public var isSimpleRenderBlit:Dynamic;
    public var getRotatedBounds:Dynamic;
    public var getScreenBounds:Dynamic;
    public var setFacingFlip:Dynamic;
    public var setFrames:Dynamic;
    public var get_pixels:Dynamic;
    public var set_pixels:Dynamic;
    public var set_frame:Dynamic;
    public var set_facing:Dynamic;
    public var set_alpha:Dynamic;
    public var set_color:Dynamic;
    public var set_angle:Dynamic;
    public var updateTrig:Dynamic;
    public var set_blend:Dynamic;
    public var set_graphic:Dynamic;
    public var set_clipRect:Dynamic;
    public var set_frames:Dynamic;
    public var get_numFrames:Dynamic;
    public var set_flipX:Dynamic;
    public var set_flipY:Dynamic;
    public var set_antialiasing:Dynamic;
    public var set_useFramePixels:Dynamic;
    public var checkFlipX:Dynamic;
    public var checkFlipY:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxSprite.boot");
    }
    function calcFrame(force = false):Void
    	{
    		checkEmptyFrame();

    		if (FlxG.renderTile && !force)
    			return;

    		updateFramePixels();
    	}
    public function centerOffsets(AdjustPosition:Bool = false):Void
    	{
    		offset.x = (frameWidth - width) * 0.5;
    		offset.y = (frameHeight - height) * 0.5;
    		if (AdjustPosition)
    		{
    			x += offset.x;
    			y += offset.y;
    		}
    	}
    public inline function centerOrigin():Void
    	{
    		origin.set(frameWidth * 0.5, frameHeight * 0.5);
    	}
    function checkEmptyFrame()
    	{
    		if (_frame == null)
    			loadGraphic("flixel/images/logo/default.png");
    		else if (graphic != null && graphic.isDestroyed)
    		{
    			// switch graphic but log and preserve size
    			final width = this.width;
    			final height = this.height;
    			FlxG.log.error('Cannot render a destroyed graphic, the placeholder image will be used instead');
    			loadGraphic("flixel/images/logo/default.png");
    			this.width = width;
    			this.height = height;
    		}
    	}
    inline function checkFlipX():Bool
    	{
    		var doFlipX = (flipX != _frame.flipX);
    		if (animation.curAnim != null)
    		{
    			return doFlipX != animation.curAnim.flipX;
    		}
    		return doFlipX;
    	}
    inline function checkFlipY():Bool
    	{
    		var doFlipY = (flipY != _frame.flipY);
    		if (animation.curAnim != null)
    		{
    			return doFlipY != animation.curAnim.flipY;
    		}
    		return doFlipY;
    	}
    public function clone():FlxSprite
    	{
    		return (new FlxSprite()).loadGraphicFromSprite(this);
    	}
    override public function destroy():Void
    	{
    		super.destroy();

    		animation = FlxDestroyUtil.destroy(animation);

    		offset = FlxDestroyUtil.put(offset);
    		origin = FlxDestroyUtil.put(origin);
    		scale = FlxDestroyUtil.put(scale);
    		_halfSize = FlxDestroyUtil.put(_halfSize);
    		_scaledOrigin = FlxDestroyUtil.put(_scaledOrigin);
    		_lastClipRect = FlxDestroyUtil.put(_lastClipRect);

    		framePixels = FlxDestroyUtil.dispose(framePixels);

    		_flashPoint = null;
    		_flashRect = null;
    		_flashRect2 = null;
    		_flashPointZero = null;
    		_matrix = null;
    		blend = null;

    		frames = null;
    		graphic = null;
    		_frame = FlxDestroyUtil.destroy(_frame);
    		_frameGraphic = FlxDestroyUtil.destroy(_frameGraphic);

    		shader = null;
    	}
    override public function draw():Void
    	{
    		checkClipRect();

    		checkEmptyFrame();

    		if (alpha == 0 || _frame.type == FlxFrameType.EMPTY)
    			return;

    		if (dirty) // rarely
    			calcFrame(useFramePixels);

    		for (camera in getCamerasLegacy())
    		{
    			if (!camera.visible || !camera.exists || !isOnScreen(camera))
    				continue;

    			if (isSimpleRender(camera))
    				drawSimple(camera);
    			else
    				drawComplex(camera);

    			#if FLX_DEBUG
    			FlxBasic.visibleCount++;
    			#end
    		}

    		#if FLX_DEBUG
    		if (FlxG.debugger.drawDebug)
    			drawDebug();
    		#end
    	}
    function drawComplex(camera:FlxCamera):Void
    	{
    		drawFrameComplex(_frame, camera);
    	}
    public function drawFrame(Force:Bool = false):Void
    	{
    		if (FlxG.renderBlit)
    		{
    			if (Force || dirty)
    			{
    				dirty = true;
    				calcFrame();
    			}
    		}
    		else
    		{
    			dirty = true;
    			calcFrame(true);
    		}
    	}
    function drawSimple(camera:FlxCamera):Void
    	{
    		getScreenPosition(_point, camera).subtract(offset);
    		if (isPixelPerfectRender(camera))
    			_point.round();

    		_point.copyTo(_flashPoint);
    		camera.copyPixels(_frame, framePixels, _flashRect, _flashPoint, colorTransform, blend, antialiasing);
    	}
    public function getGraphicMidpoint(?point:FlxPoint):FlxPoint
    	{
    		final rect = getGraphicBounds();
    		point = rect.getMidpoint(point);
    		rect.put();
    		return point;
    	}
    public function getPixelAt(worldPoint:FlxPoint, ?camera:FlxCamera):Null<FlxColor>
    	{
    		final point = worldToFramePosition(worldPoint, camera, FlxPoint.weak());

    		final overlaps = point.x >= 0 && point.x <= frameWidth && point.y >= 0 && point.y <= frameHeight
    			&& (clipRect == null || clipRect.containsPoint(point));

    		if (!overlaps)
    		{
    			point.put();
    			return null;
    		}

    		return transformColor(frame.getPixelAt(point));
    	}
    public function getPixelAtScreen(screenPoint:FlxPoint, ?camera:FlxCamera):Null<FlxColor>
    	{
    		final point = viewToFramePosition(screenPoint, camera);

    		final overlaps = point.x >= 0 && point.x <= frameWidth && point.y >= 0 && point.y <= frameHeight;
    		final result = overlaps ? frame.getPixelAt(point) : null;

    		point.put();
    		return result;
    	}
    override function getRotatedBounds(?newRect:FlxRect)
    	{
    		if (newRect == null)
    			newRect = FlxRect.get();

    		newRect.set(x, y, width, height);
    		return newRect.getRotatedBounds(angle, origin, newRect);
    	}
    public function getScreenBounds(?newRect:FlxRect, ?camera:FlxCamera):FlxRect
    	{
    		if (newRect == null)
    			newRect = FlxRect.get();

    		if (camera == null)
    			camera = getDefaultCamera();

    		newRect.setPosition(x, y);
    		if (pixelPerfectPosition)
    			newRect.round();
    		_scaledOrigin.set(origin.x * scale.x, origin.y * scale.y);
    		newRect.x += -Std.int(camera.scroll.x * scrollFactor.x) - offset.x + origin.x - _scaledOrigin.x;
    		newRect.y += -Std.int(camera.scroll.y * scrollFactor.y) - offset.y + origin.y - _scaledOrigin.y;
    		if (isPixelPerfectRender(camera))
    			newRect.round();
    		newRect.setSize(frameWidth * Math.abs(scale.x), frameHeight * Math.abs(scale.y));
    		return newRect.getRotatedBounds(angle, _scaledOrigin, newRect);
    	}
    function get_numFrames()
    	{
    		if (frames != null)
    			return frames.numFrames;

    		return 0;
    	}
    function get_pixels():BitmapData
    	{
    		return (graphic == null) ? null : graphic.bitmap;
    	}
    public function graphicLoaded():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxSprite.graphicLoaded");
    }
    override function initVars():Void
    	{
    		super.initVars();

    		animation = new FlxAnimationController(this);

    		_flashPoint = new Point();
    		_flashRect = new Rectangle();
    		_flashRect2 = new Rectangle();
    		_flashPointZero = new Point();
    		offset = FlxPoint.get();
    		origin = FlxPoint.get();
    		scale = FlxPoint.get(1, 1);
    		_halfSize = FlxPoint.get();
    		_matrix = new FlxMatrix();
    		_scaledOrigin = new FlxPoint();
    	}
    override public function isOnScreen(?camera:FlxCamera):Bool
    	{
    		if (camera == null)
    			camera = getDefaultCamera();

    		return camera.containsRect(getScreenBounds(_rect, camera));
    	}
    public function isSimpleRender(?camera:FlxCamera):Bool
    	{
    		if (FlxG.renderTile)
    			return false;

    		return isSimpleRenderBlit(camera);
    	}
    public function isSimpleRenderBlit(?camera:FlxCamera):Bool
    	{
    		var result:Bool = (angle == 0 || bakedRotationAngle > 0) && scale.x == 1 && scale.y == 1 && blend == null;
    		result = result && (camera != null ? isPixelPerfectRender(camera) : pixelPerfectRender);
    		return result;
    	}
    public function loadGraphic(graphic:FlxGraphicAsset, animated = false, frameWidth = 0, frameHeight = 0, unique = false, ?key:String):FlxSprite
    	{
    		var graph:FlxGraphic = FlxG.bitmap.add(graphic, unique, key);
    		if (graph == null)
    			return this;

    		if (frameWidth == 0)
    		{
    			frameWidth = animated ? graph.height : graph.width;
    			frameWidth = (frameWidth > graph.width) ? graph.width : frameWidth;
    		}
    		else if (frameWidth > graph.width)
    			FlxG.log.warn('frameWidth:$frameWidth is larger than the graphic\'s width:${graph.width}');

    		if (frameHeight == 0)
    		{
    			frameHeight = animated ? frameWidth : graph.height;
    			frameHeight = (frameHeight > graph.height) ? graph.height : frameHeight;
    		}
    		else if (frameHeight > graph.height)
    			FlxG.log.warn('frameHeight:$frameHeight is larger than the graphic\'s height:${graph.height}');

    		if (animated)
    			frames = FlxTileFrames.fromGraphic(graph, frameWidth, frameHeight);
    		else
    			frames = graph.imageFrame;

    		return this;
    	}
    public function loadGraphicFromSprite(Sprite:FlxSprite):FlxSprite
    	{
    		frames = Sprite.frames;
    		bakedRotationAngle = Sprite.bakedRotationAngle;
    		if (bakedRotationAngle > 0)
    		{
    			width = Sprite.width;
    			height = Sprite.height;
    			centerOffsets();
    		}
    		antialiasing = Sprite.antialiasing;
    		animation.copyFrom(Sprite.animation);
    		graphicLoaded();
    		clipRect = Sprite.clipRect;
    		return this;
    	}
    public function loadRotatedFrame(frame:FlxFrame, rotations = 16, antiAliasing = false, autoBuffer = false):FlxSprite
    	{
    		var key:String = frame.parent.key;
    		if (frame.name != null)
    			key += ":" + frame.name;
    		else
    			key += ":" + frame.frame.toString();

    		var graphic:FlxGraphic = FlxG.bitmap.get(key);
    		if (graphic == null)
    			graphic = FlxGraphic.fromBitmapData(frame.paint(), false, key);

    		#if FLX_TRACK_GRAPHICS
    		graphic.trackingInfo = '$ID.loadRotatedFrame($key, $rotations, $antiAliasing, $autoBuffer)';
    		#end

    		return loadRotatedGraphic(graphic, rotations, -1, antiAliasing, autoBuffer);
    	}
    public function loadRotatedGraphic(Graphic:FlxGraphicAsset, Rotations:Int = 16, Frame:Int = -1, AntiAliasing:Bool = false, AutoBuffer:Bool = false,
    			?Key:String):FlxSprite
    	{
    		var brushGraphic:FlxGraphic = FlxG.bitmap.add(Graphic, false, Key);
    		if (brushGraphic == null)
    			return this;

    		var brush:BitmapData = brushGraphic.bitmap;
    		var key:String = brushGraphic.key;

    		if (Frame >= 0)
    		{
    			// we assume that source graphic has one row frame animation with equal width and height
    			var brushSize:Int = brush.height;
    			var framesNum:Int = Std.int(brush.width / brushSize);
    			Frame = (framesNum > Frame || framesNum == 0) ? Frame : (Frame % framesNum);
    			key += ":" + Frame;

    			var full:BitmapData = brush;
    			brush = new BitmapData(brushSize, brushSize, true, FlxColor.TRANSPARENT);
    			_flashRect.setTo(Frame * brushSize, 0, brushSize, brushSize);
    			brush.copyPixels(full, _flashRect, _flashPointZero);
    		}

    		key += ":" + Rotations + ":" + AutoBuffer;

    		// Generate a new sheet if necessary, then fix up the width and height
    		var tempGraph:FlxGraphic = FlxG.bitmap.get(key);
    		if (tempGraph == null)
    		{
    			var bitmap:BitmapData = FlxBitmapDataUtil.generateRotations(brush, Rotations, AntiAliasing, AutoBuffer);
    			tempGraph = FlxGraphic.fromBitmapData(bitmap, false, key);
    		}

    		#if FLX_TRACK_GRAPHICS
    		tempGraph.trackingInfo = '$ID.loadRotatedGraphic(${brushGraphic.trackingInfo}, $Rotations, $Frame, $AntiAliasing, $AutoBuffer)';
    		#end

    		var max:Int = (brush.height > brush.width) ? brush.height : brush.width;
    		max = AutoBuffer ? Std.int(max * 1.5) : max;

    		frames = FlxTileFrames.fromGraphic(tempGraph, max, max);

    		if (AutoBuffer)
    		{
    			width = brush.width;
    			height = brush.height;
    			centerOffsets();
    		}

    		bakedRotationAngle = 360 / Rotations;
    		animation.createPrerotated();
    		return this;
    	}
    public function makeGraphic(width:Int, height:Int, color = FlxColor.WHITE, unique = false, ?key:String):FlxSprite
    	{
    		var graph:FlxGraphic = FlxG.bitmap.create(width, height, color, unique, key);
    		frames = graph.imageFrame;

    		#if FLX_TRACK_GRAPHICS
    		graph.trackingInfo = '$ID.makeGraphic($width, $height, ${color.toHexString()}, $unique, $key)';
    		#end

    		return this;
    	}
    public function new(?X:Float = 0, ?Y:Float = 0, ?SimpleGraphic:FlxGraphicAsset)
    	{
    		super(X, Y);

    		useFramePixels = FlxG.renderBlit;
    		if (SimpleGraphic != null)
    			loadGraphic(SimpleGraphic);
    	}
    public function pixelsOverlapPoint(worldPoint:FlxPoint, alphaTolerance = 0xFF, ?camera:FlxCamera):Bool
    	{
    		final pixelColor = getPixelAt(worldPoint, camera);

    		if (pixelColor != null)
    			return pixelColor.alpha * alpha >= alphaTolerance;

    		// point is outside of the graphic
    		return false;
    	}
    public function replaceColor(Color:FlxColor, NewColor:FlxColor, FetchPositions:Bool = false):Array<FlxPoint>
    	{
    		var positions = FlxBitmapDataUtil.replaceColor(graphic.bitmap, Color, NewColor, FetchPositions);
    		if (positions != null)
    			dirty = true;
    		return positions;
    	}
    public inline function resetFrame():Void
    	{
    		frame = this.frame;
    	}
    public inline function resetFrameSize():Void
    	{
    		if (frame != null)
    		{
    			frameWidth = Std.int(frame.sourceSize.x);
    			frameHeight = Std.int(frame.sourceSize.y);
    		}
    		_halfSize.set(0.5 * frameWidth, 0.5 * frameHeight);
    		resetSize();
    	}
    function resetHelpers():Void
    	{
    		resetFrameSize();
    		resetSizeFromFrame();
    		_flashRect2.x = 0;
    		_flashRect2.y = 0;

    		if (graphic != null)
    		{
    			_flashRect2.width = graphic.width;
    			_flashRect2.height = graphic.height;
    		}

    		centerOrigin();

    		if (FlxG.renderBlit)
    		{
    			dirty = true;
    			updateFramePixels();
    		}
    	}
    public inline function resetSize():Void
    	{
    		_flashRect.x = 0;
    		_flashRect.y = 0;
    		_flashRect.width = frameWidth;
    		_flashRect.height = frameHeight;
    	}
    public inline function resetSizeFromFrame():Void
    	{
    		width = frameWidth;
    		height = frameHeight;
    	}
    public function setColorTransform(redMultiplier = 1.0, greenMultiplier = 1.0, blueMultiplier = 1.0, alphaMultiplier = 1.0,
    			redOffset = 0.0, greenOffset = 0.0, blueOffset = 0.0, alphaOffset = 0.0):Void
    	{
    		alphaMultiplier = FlxMath.bound(alphaMultiplier, 0, 1);
    		@:bypassAccessor color = FlxColor.fromRGBFloat(redMultiplier, greenMultiplier, blueMultiplier, 1.0);
    		@:bypassAccessor alpha = alphaMultiplier;

    		colorTransform.setMultipliers(redMultiplier, greenMultiplier, blueMultiplier, alphaMultiplier);
    		colorTransform.setOffsets(redOffset, greenOffset, blueOffset, alphaOffset);
    		useColorTransform = hasColorTransformRaw();

    		dirty = true;
    	}
    public inline function setFacingFlip(Direction:FlxDirectionFlags, FlipX:Bool, FlipY:Bool):Void
    	{
    		_facingFlip.set(Direction, {x: FlipX, y: FlipY});
    	}
    public function setFrames(Frames:FlxFramesCollection, saveAnimations:Bool = true):FlxSprite
    	{
    		if (saveAnimations)
    		{
    			var animations = animation._animations;
    			var reverse:Bool = false;
    			var index:Int = 0;
    			var frameIndex:Int = animation.frameIndex;
    			var currName:String = null;

    			if (animation.curAnim != null)
    			{
    				reverse = animation.curAnim.reversed;
    				index = animation.curAnim.curFrame;
    				currName = animation.curAnim.name;
    			}

    			animation._animations = null;
    			this.frames = Frames;
    			frame = frames.frames[frameIndex];
    			animation._animations = animations;

    			if (currName != null)
    			{
    				animation.play(currName, false, reverse, index);
    			}
    		}
    		else
    		{
    			this.frames = Frames;
    		}

    		return this;
    	}
    public function setGraphicSize(width = 0.0, height = 0.0):Void
    	{
    		if (width <= 0 && height <= 0)
    			return;

    		var newScaleX:Float = width / frameWidth;
    		var newScaleY:Float = height / frameHeight;
    		scale.set(newScaleX, newScaleY);

    		if (width <= 0)
    			scale.x = newScaleY;
    		else if (height <= 0)
    			scale.y = newScaleX;
    	}
    function set_alpha(value:Float):Float
    	{
    		value = FlxMath.bound(value, 0, 1);
    		if (alpha == value)
    			return value;

    		alpha = value;
    		updateColorTransform();
    		return alpha;
    	}
    override function set_angle(Value:Float):Float
    	{
    		var newAngle = (angle != Value);
    		var ret = super.set_angle(Value);
    		if (newAngle)
    		{
    			_angleChanged = true;
    			animation.update(0);
    		}
    		return ret;
    	}
    function set_antialiasing(value:Bool):Bool
    	{
    		return antialiasing = value;
    	}
    function set_blend(Value:BlendMode):BlendMode
    	{
    		return blend = Value;
    	}
    function set_clipRect(rect:FlxRect):FlxRect
    	{
    		if (rect != null)
    			clipRect = rect.round();
    		else
    			clipRect = null;

    		return rect;
    	}
    function set_color(value:FlxColor):Int
    	{
    		if (color == value)
    			return value;

    		color = value;
    		updateColorTransform();
    		return color;
    	}
    function set_facing(Direction:FlxDirectionFlags):FlxDirectionFlags
    	{
    		var flip = _facingFlip.get(Direction);
    		if (flip != null)
    		{
    			flipX = flip.x;
    			flipY = flip.y;
    		}

    		return facing = Direction;
    	}
    function set_flipX(Value:Bool):Bool
    	{
    		if (FlxG.renderTile)
    		{
    			_facingHorizontalMult = Value ? -1 : 1;
    		}
    		dirty = (flipX != Value) || dirty;
    		return flipX = Value;
    	}
    function set_flipY(Value:Bool):Bool
    	{
    		if (FlxG.renderTile)
    		{
    			_facingVerticalMult = Value ? -1 : 1;
    		}
    		dirty = (flipY != Value) || dirty;
    		return flipY = Value;
    	}
    function set_frame(Value:FlxFrame):FlxFrame
    	{
    		frame = Value;
    		if (frame != null)
    		{
    			resetFrameSize();
    			dirty = true;
    		}
    		else if (frames != null && frames.frames != null && numFrames > 0)
    		{
    			frame = frames.frames[0];
    			dirty = true;
    		}
    		else
    		{
    			return null;
    		}

    		if (FlxG.renderTile)
    		{
    			_frameGraphic = FlxDestroyUtil.destroy(_frameGraphic);
    		}

    		_frame = frame.copyTo(_frame);
    		if (clipRect != null)
    			_frame.clip(clipRect);

    		return frame;
    	}
    function set_frames(Frames:FlxFramesCollection):FlxFramesCollection
    	{
    		if (animation != null)
    		{
    			animation.destroyAnimations();
    		}

    		if (Frames != null)
    		{
    			graphic = Frames.parent;
    			frames = Frames;
    			frame = frames.getByIndex(0);
    			resetHelpers();
    			bakedRotationAngle = 0;
    			animation.frameIndex = 0;
    			graphicLoaded();
    		}
    		else
    		{
    			frames = null;
    			frame = null;
    			graphic = null;
    		}

    		return Frames;
    	}
    function set_graphic(value:FlxGraphic):FlxGraphic
    	{
    		if (graphic != value)
    		{
    			// If new graphic is not null, increase its use count
    			if (value != null)
    				value.incrementUseCount();

    			// If old graphic is not null, decrease its use count
    			if (graphic != null)
    				graphic.decrementUseCount();

    			graphic = value;
    		}

    		return value;
    	}
    function set_pixels(Pixels:BitmapData):BitmapData
    	{
    		var key:String = FlxG.bitmap.findKeyForBitmap(Pixels);

    		if (key == null)
    		{
    			key = FlxG.bitmap.getUniqueKey();
    			graphic = FlxG.bitmap.add(Pixels, false, key);
    		}
    		else
    		{
    			graphic = FlxG.bitmap.get(key);
    		}

    		frames = graphic.imageFrame;
    		return Pixels;
    	}
    function set_useFramePixels(value:Bool):Bool
    	{
    		if (FlxG.renderTile)
    		{
    			if (value != useFramePixels)
    			{
    				useFramePixels = value;
    				resetFrame();

    				if (value)
    				{
    					updateFramePixels();
    				}
    			}

    			return value;
    		}
    		else
    		{
    			useFramePixels = true;
    			return true;
    		}
    	}
    public function stamp(Brush:FlxSprite, X:Int = 0, Y:Int = 0):Void
    	{
    		Brush.drawFrame();

    		if (graphic == null || Brush.graphic == null)
    			throw "Cannot stamp to or from a FlxSprite with no graphics.";

    		var bitmapData:BitmapData = Brush.framePixels;

    		if (isSimpleRenderBlit()) // simple render
    		{
    			_flashPoint.x = X + frame.frame.x;
    			_flashPoint.y = Y + frame.frame.y;
    			_flashRect2.width = bitmapData.width;
    			_flashRect2.height = bitmapData.height;
    			graphic.bitmap.copyPixels(bitmapData, _flashRect2, _flashPoint, null, null, true);
    			_flashRect2.width = graphic.bitmap.width;
    			_flashRect2.height = graphic.bitmap.height;
    		}
    		else // complex render
    		{
    			_matrix.identity();
    			_matrix.translate(-Brush.origin.x, -Brush.origin.y);
    			_matrix.scale(Brush.scale.x, Brush.scale.y);
    			if (Brush.angle != 0)
    			{
    				_matrix.rotate(Brush.angle * FlxAngle.TO_RAD);
    			}
    			_matrix.translate(X + frame.frame.x + Brush.origin.x, Y + frame.frame.y + Brush.origin.y);
    			var brushBlend:BlendMode = Brush.blend;
    			graphic.bitmap.draw(bitmapData, _matrix, null, brushBlend, null, Brush.antialiasing);
    		}

    		if (FlxG.renderBlit)
    		{
    			dirty = true;
    			calcFrame();
    		}
    	}
    public function transformScreenToPixels(screenPos:FlxPoint, ?camera:FlxCamera, ?result:FlxPoint):FlxPoint
    	{
    		result = getScreenPosition(result, camera);

    		result.subtract(screenPos.x, screenPos.y);
    		result.negate();
    		result.add(offset);
    		result.subtract(origin);
    		result.scale(1 / scale.x, 1 / scale.y);
    		result.degrees -= angle;
    		result.add(origin);

    		screenPos.putWeak();

    		return result;
    	}
    public function transformWorldToPixels(worldPoint:FlxPoint, ?camera:FlxCamera, ?result:FlxPoint):FlxPoint
    	{
    		if (camera == null)
    			camera = getDefaultCamera();

    		var screenPoint = FlxPoint.weak(worldPoint.x - camera.scroll.x, worldPoint.y - camera.scroll.y);
    		worldPoint.putWeak();
    		return transformScreenToPixels(screenPoint, camera, result);
    	}
    public function transformWorldToPixelsSimple(worldPoint:FlxPoint, ?result:FlxPoint):FlxPoint
    	{
    		result = getPosition(result);

    		result.subtract(worldPoint.x, worldPoint.y);
    		result.negate();
    		result.add(offset);
    		result.subtract(origin);
    		result.scale(1 / scale.x, 1 / scale.y);
    		result.degrees -= angle;
    		result.add(origin);

    		worldPoint.putWeak();

    		return result;
    	}
    override public function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		updateAnimation(elapsed);
    	}
    function updateAnimation(elapsed:Float):Void
    	{
    		animation.update(elapsed);
    	}
    function updateColorTransform():Void
    	{
    		colorTransform.setMultipliers(color.redFloat, color.greenFloat, color.blueFloat, alpha);
    		useColorTransform = hasColorTransformRaw();

    		dirty = true;
    	}
    public function updateFramePixels():BitmapData
    	{
    		if (_frame == null || !dirty)
    			return framePixels;

    		// don't try to regenerate frame pixels if _frame already uses it as source of graphics
    		// if you'll try then it will clear framePixels and you won't see anything
    		if (FlxG.renderTile && _frameGraphic != null)
    		{
    			dirty = false;
    			return framePixels;
    		}

    		final doFlipX = checkFlipX();
    		final doFlipY = checkFlipY();

    		if (!doFlipX && !doFlipY && _frame.type == FlxFrameType.REGULAR)
    		{
    			framePixels = _frame.paint(framePixels, _flashPointZero, false, true);
    		}
    		else
    		{
    			framePixels = _frame.paintRotatedAndFlipped(framePixels, _flashPointZero, FlxFrameAngle.ANGLE_0, doFlipX, doFlipY, false, true);
    		}

    		if (FlxG.renderBlit && hasColorTransform())
    		{
    			framePixels.colorTransform(_flashRect, colorTransform);
    		}

    		if (FlxG.renderTile && useFramePixels)
    		{
    			// recreate _frame for native target, so it will use modified framePixels
    			_frameGraphic = FlxDestroyUtil.destroy(_frameGraphic);
    			_frameGraphic = FlxGraphic.fromBitmapData(framePixels, false, null, false);
    			_frame = _frameGraphic.imageFrame.frame.copyTo(_frame);
    		}

    		dirty = false;
    		return framePixels;
    	}
    public function updateHitbox():Void
    	{
    		width = Math.abs(scale.x) * frameWidth;
    		height = Math.abs(scale.y) * frameHeight;
    		offset.set(-0.5 * (width - frameWidth), -0.5 * (height - frameHeight));
    		centerOrigin();
    	}
    inline function updateTrig():Void
    	{
    		if (_angleChanged)
    		{
    			var radians:Float = angle * FlxAngle.TO_RAD;
    			_sinAngle = Math.sin(radians);
    			_cosAngle = Math.cos(radians);
    			_angleChanged = false;
    		}
    	}
}
