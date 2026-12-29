package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSpriteUtil {
    // ---- 字段（成员表实证，31 个）----
    public var alphaMask:Dynamic;
    public var alphaMaskFlxSprite:Dynamic;
    public var screenWrap:Dynamic;
    public var bound:Dynamic;
    public var cameraWrap:Dynamic;
    public var cameraBound:Dynamic;
    public var space:Dynamic;
    public var drawLine:Dynamic;
    public var drawCurve:Dynamic;
    public var drawRect:Dynamic;
    public var drawRoundRect:Dynamic;
    public var drawRoundRectComplex:Dynamic;
    public var drawCircle:Dynamic;
    public var drawEllipse:Dynamic;
    public var drawTriangle:Dynamic;
    public var drawPolygon:Dynamic;
    public var beginDraw:Dynamic;
    public var endDraw:Dynamic;
    public var updateSpriteGraphic:Dynamic;
    public var setLineStyle:Dynamic;
    public var getDefaultLineStyle:Dynamic;
    public var fill:Dynamic;
    public var flicker:Dynamic;
    public var isFlickering:Dynamic;
    public var stopFlickering:Dynamic;
    public var fadeIn:Dynamic;
    public var fadeOut:Dynamic;
    public var alphaTween:Dynamic;
    public var setTint:Dynamic;
    public var flashTint:Dynamic;
    public var setBrightness:Dynamic;

    public static function alphaMask(output:FlxSprite, source:FlxGraphicAsset, mask:FlxGraphicAsset):FlxSprite
    	{
    		var data:BitmapData = FlxAssets.resolveBitmapData(source);
    		var maskData:BitmapData = FlxAssets.resolveBitmapData(mask);

    		if (data == null || maskData == null)
    		{
    			return null;
    		}

    		data = data.clone();
    		data.copyChannel(maskData, new Rectangle(0, 0, data.width, data.height), new Point(), BitmapDataChannel.ALPHA, BitmapDataChannel.ALPHA);
    		output.pixels = data;
    		return output;
    	}
    public static function alphaMaskFlxSprite(sprite:FlxSprite, mask:FlxSprite, output:FlxSprite):FlxSprite
    	{
    		sprite.drawFrame();
    		var data:BitmapData = sprite.pixels.clone();
    		data.copyChannel(mask.pixels, new Rectangle(0, 0, sprite.width, sprite.height), new Point(), BitmapDataChannel.ALPHA, BitmapDataChannel.ALPHA);
    		output.pixels = data;
    		return output;
    	}
    static function alphaTween(sprite:FlxSprite, f:Float):Void
    	{
    		sprite.alpha = f;
    	}
    public static inline function beginDraw(FillColor:FlxColor, ?lineStyle:LineStyle):Void
    	{
    		flashGfx.clear();
    		setLineStyle(lineStyle);

    		if (FillColor != FlxColor.TRANSPARENT)
    		{
    			flashGfx.beginFill(FillColor.rgb, FillColor.alphaFloat);
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxSpriteUtil.boot");
    }
    public static function bound(sprite:FlxSprite, MinX:Float = 0, MaxX:Float = 0, MinY:Float = 0, MaxY:Float = 0):FlxSprite
    	{
    		if (MaxX <= 0)
    		{
    			MaxX = FlxG.width;
    		}
    		if (MaxY <= 0)
    		{
    			MaxY = FlxG.height;
    		}

    		MaxX -= sprite.frameWidth;
    		MaxY -= sprite.frameHeight;

    		sprite.x = FlxMath.bound(sprite.x, MinX, MaxX);
    		sprite.y = FlxMath.bound(sprite.y, MinY, MaxY);

    		return sprite;
    	}
    public static function cameraBound(sprite:FlxSprite, ?camera:FlxCamera, edges:FlxDirectionFlags = ANY):FlxSprite
    	{
    		if (camera == null)
    			camera = sprite.getDefaultCamera();

    		var spriteBounds = sprite.getScreenBounds(camera);
    		var offset = FlxPoint.get(
    			sprite.x - spriteBounds.x - camera.scroll.x,
    			sprite.y - spriteBounds.y - camera.scroll.y
    		);

    		if (edges.has(LEFT) && spriteBounds.left < camera.viewMarginLeft)
    			sprite.x = camera.viewLeft + offset.x;
    		else if (edges.has(RIGHT) && spriteBounds.right > camera.viewMarginRight)
    			sprite.x = camera.viewRight + offset.x - spriteBounds.width;

    		if (edges.has(UP) && spriteBounds.top < camera.viewMarginTop)
    			sprite.y = camera.viewTop + offset.y;
    		else if (edges.has(DOWN) && spriteBounds.bottom > camera.viewMarginBottom)
    			sprite.y = camera.viewBottom + offset.y - spriteBounds.height;

    		spriteBounds.put();
    		offset.put();

    		return sprite;
    	}
    public static function cameraWrap(sprite:FlxSprite, ?camera:FlxCamera, edges:FlxDirectionFlags = ANY):FlxSprite
    	{
    		if (camera == null)
    			camera = sprite.getDefaultCamera();

    		var spriteBounds = sprite.getScreenBounds(camera);
    		var offset = FlxPoint.get(
    			sprite.x - spriteBounds.x - camera.scroll.x,
    			sprite.y - spriteBounds.y - camera.scroll.y
    		);

    		if (edges.has(LEFT) && spriteBounds.right < camera.viewMarginLeft)
    			sprite.x = camera.viewRight + offset.x;
    		else if (edges.has(RIGHT) && spriteBounds.left > camera.viewMarginRight)
    			sprite.x = camera.viewLeft + offset.x - spriteBounds.width;

    		if (edges.has(UP) && spriteBounds.bottom < camera.viewMarginTop)
    			sprite.y = camera.viewBottom + offset.y;
    		else if (edges.has(DOWN) && spriteBounds.top > camera.viewMarginBottom)
    			sprite.y = camera.viewTop + offset.y - spriteBounds.height;

    		spriteBounds.put();
    		offset.put();

    		return sprite;
    	}
    public static function drawCircle(sprite:FlxSprite, X:Float = -1, Y:Float = -1, Radius:Float = -1, FillColor:FlxColor = FlxColor.WHITE,
    			?lineStyle:LineStyle, ?drawStyle:DrawStyle):FlxSprite
    	{
    		if (X == -1 || Y == -1)
    		{
    			if (X == -1)
    				X = sprite.frameWidth / 2;
    			if (Y == -1)
    				Y = sprite.frameHeight / 2;
    		}

    		if (Radius < 1)
    		{
    			var minVal = Math.min(sprite.frameWidth, sprite.frameHeight);
    			Radius = (minVal / 2);
    		}

    		beginDraw(FillColor, lineStyle);
    		flashGfx.drawCircle(X, Y, Radius);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawCurve(sprite:FlxSprite, StartX:Float, StartY:Float, EndX:Float, EndY:Float, ControlX:Float, ControlY:Float,
    			FillColor:FlxColor = FlxColor.TRANSPARENT, ?lineStyle:LineStyle, ?drawStyle:DrawStyle):FlxSprite
    	{
    		lineStyle = getDefaultLineStyle(lineStyle);
    		beginDraw(FillColor, lineStyle);
    		flashGfx.moveTo(StartX, StartY);
    		flashGfx.curveTo(EndX, EndY, ControlX, ControlY);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawEllipse(sprite:FlxSprite, X:Float, Y:Float, Width:Float, Height:Float, FillColor:FlxColor = FlxColor.WHITE,
    			?lineStyle:LineStyle, ?drawStyle:DrawStyle):FlxSprite
    	{
    		beginDraw(FillColor, lineStyle);
    		flashGfx.drawEllipse(X, Y, Width, Height);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawLine(sprite:FlxSprite, StartX:Float, StartY:Float, EndX:Float, EndY:Float, ?lineStyle:LineStyle, ?drawStyle:DrawStyle):FlxSprite
    	{
    		lineStyle = getDefaultLineStyle(lineStyle);
    		beginDraw(0x0, lineStyle);
    		flashGfx.moveTo(StartX, StartY);
    		flashGfx.lineTo(EndX, EndY);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawPolygon(sprite:FlxSprite, Vertices:Array<FlxPoint>, FillColor:FlxColor = FlxColor.WHITE, ?lineStyle:LineStyle,
    			?drawStyle:DrawStyle):FlxSprite
    	{
    		beginDraw(FillColor, lineStyle);
    		var p:FlxPoint = Vertices.shift();
    		flashGfx.moveTo(p.x, p.y);
    		p.putWeak();
    		for (p in Vertices)
    		{
    			flashGfx.lineTo(p.x, p.y);
    			p.putWeak();
    		}
    		endDraw(sprite, drawStyle);
    		Vertices.unshift(p);
    		return sprite;
    	}
    public static function drawRect(sprite:FlxSprite, X:Float, Y:Float, Width:Float, Height:Float, FillColor:FlxColor = FlxColor.WHITE, ?lineStyle:LineStyle,
    			?drawStyle:DrawStyle):FlxSprite
    	{
    		beginDraw(FillColor, lineStyle);
    		flashGfx.drawRect(X, Y, Width, Height);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawRoundRect(sprite:FlxSprite, X:Float, Y:Float, Width:Float, Height:Float, EllipseWidth:Float, EllipseHeight:Float,
    			FillColor:FlxColor = FlxColor.WHITE, ?lineStyle:LineStyle, ?drawStyle:DrawStyle):FlxSprite
    	{
    		beginDraw(FillColor, lineStyle);
    		flashGfx.drawRoundRect(X, Y, Width, Height, EllipseWidth, EllipseHeight);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawRoundRectComplex(sprite:FlxSprite, X:Float, Y:Float, Width:Float, Height:Float, TopLeftRadius:Float, TopRightRadius:Float,
    			BottomLeftRadius:Float, BottomRightRadius:Float, FillColor:FlxColor = FlxColor.WHITE, ?lineStyle:LineStyle, ?drawStyle:DrawStyle):FlxSprite
    	{
    		beginDraw(FillColor, lineStyle);
    		flashGfx.drawRoundRectComplex(X, Y, Width, Height, TopLeftRadius, TopRightRadius, BottomLeftRadius, BottomRightRadius);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static function drawTriangle(sprite:FlxSprite, X:Float, Y:Float, Height:Float, FillColor:FlxColor = FlxColor.WHITE, ?lineStyle:LineStyle,
    			?drawStyle:DrawStyle):FlxSprite
    	{
    		beginDraw(FillColor, lineStyle);
    		flashGfx.moveTo(X + Height / 2, Y);
    		flashGfx.lineTo(X + Height, Height + Y);
    		flashGfx.lineTo(X, Height + Y);
    		flashGfx.lineTo(X + Height / 2, Y);
    		endDraw(sprite, drawStyle);
    		return sprite;
    	}
    public static inline function endDraw(sprite:FlxSprite, ?drawStyle:DrawStyle):FlxSprite
    	{
    		flashGfx.endFill();
    		updateSpriteGraphic(sprite, drawStyle);
    		return sprite;
    	}
    public static inline function fadeIn(sprite:FlxSprite, Duration:Float = 1, ?ResetAlpha:Bool, ?OnComplete:TweenCallback):FlxSprite
    	{
    		if (ResetAlpha)
    		{
    			sprite.alpha = 0;
    		}
    		FlxTween.num(sprite.alpha, 1, Duration, {onComplete: OnComplete}, alphaTween.bind(sprite));
    		return sprite;
    	}
    public static inline function fadeOut(sprite:FlxSprite, Duration:Float = 1, ?OnComplete:TweenCallback):FlxSprite
    	{
    		FlxTween.num(sprite.alpha, 0, Duration, {onComplete: OnComplete}, alphaTween.bind(sprite));
    		return sprite;
    	}
    public static function fill(sprite:FlxSprite, FillColor:FlxColor):FlxSprite
    	{
    		sprite.pixels.fillRect(sprite.pixels.rect, FillColor);

    		if (sprite.pixels != sprite.framePixels)
    		{
    			sprite.dirty = true;
    		}

    		return sprite;
    	}
    public static inline function flashTint(sprite:FlxSprite, tint = FlxColor.WHITE, duration = 0.5,
    		?func:(Float)->Float, ?onComplete:()->Void)
    	{
    		final options:TweenOptions = onComplete != null ? { onComplete: (_)->onComplete} : null;
    		if (func == null)
    			func = (n)->1-FlxEase.circIn(n);// start at full, fade out

    		var color = tint.rgb;
    		final strength = tint.alphaFloat;
    		FlxTween.num(0, 1, duration, options, function(n)
    		{
    			color.alphaFloat = strength * func(n);
    			setTint(sprite, color);
    		});

    		return sprite;
    	}
    public static inline function flicker(Object:FlxObject, Duration:Float = 1, Interval:Float = 0.04, EndVisibility:Bool = true, ForceRestart:Bool = true,
    			?CompletionCallback:FlxFlicker->Void, ?ProgressCallback:FlxFlicker->Void):FlxFlicker
    	{
    		return FlxFlicker.flicker(Object, Duration, Interval, EndVisibility, ForceRestart, CompletionCallback, ProgressCallback);
    	}
    public static inline function getDefaultLineStyle(?lineStyle:LineStyle):LineStyle
    	{
    		if (lineStyle == null)
    			lineStyle = {thickness: 1, color: FlxColor.WHITE};
    		if (lineStyle.thickness == null)
    			lineStyle.thickness = 1;
    		if (lineStyle.color == null)
    			lineStyle.color = FlxColor.WHITE;

    		return lineStyle;
    	}
    public static inline function isFlickering(Object:FlxObject):Bool
    	{
    		return FlxFlicker.isFlickering(Object);
    	}
    public static function screenWrap(sprite:FlxSprite, Left:Bool = true, Right:Bool = true, Top:Bool = true, Bottom:Bool = true):FlxSprite
    	{
    		if (Left && ((sprite.x + sprite.frameWidth / 2) <= 0))
    		{
    			sprite.x = FlxG.width;
    		}
    		else if (Right && (sprite.x >= FlxG.width))
    		{
    			sprite.x = 0;
    		}

    		if (Top && ((sprite.y + sprite.frameHeight / 2) <= 0))
    		{
    			sprite.y = FlxG.height;
    		}
    		else if (Bottom && (sprite.y >= FlxG.height))
    		{
    			sprite.y = 0;
    		}
    		return sprite;
    	}
    public static inline function setBrightness(sprite:FlxSprite, brightness:Float)
    	{
    		final mult = 1.0 - Math.abs(brightness);
    		final offset = Math.round(Math.max(0, 0xFF * brightness));
    		sprite.setColorTransform(mult, mult, mult, 1.0, offset, offset, offset);
    	}
    public static inline function setLineStyle(lineStyle:LineStyle):Void
    	{
    		if (lineStyle != null)
    		{
    			var color = (lineStyle.color == null) ? FlxColor.BLACK : lineStyle.color;

    			if (lineStyle.thickness == null)
    				lineStyle.thickness = 1;
    			if (lineStyle.pixelHinting == null)
    				lineStyle.pixelHinting = false;
    			if (lineStyle.miterLimit == null)
    				lineStyle.miterLimit = 3;

    			flashGfx.lineStyle(lineStyle.thickness, color.rgb, color.alphaFloat, lineStyle.pixelHinting, lineStyle.scaleMode, lineStyle.capsStyle,
    				lineStyle.jointStyle, lineStyle.miterLimit);
    		}
    	}
    public static inline function setTint(sprite:FlxSprite, tint:FlxColor)
    	{
    		final strength = tint.alphaFloat;
    		inline function scaleInt(i:Int):Int
    		{
    			return Math.round(i * strength);
    		}

    		final mult = 1 - strength;
    		sprite.setColorTransform(mult, mult, mult, 1.0, scaleInt(tint.red), scaleInt(tint.green), scaleInt(tint.blue));
    	}
    public static function space(objects:Array<FlxObject>, startX:Float, startY:Float, ?horizontalSpacing:Float, ?verticalSpacing:Float,
    			spaceFromBounds:Bool = false, ?position:FlxObject->Float->Float->Void):Void
    	{
    		var prevWidth:Float = 0;
    		var runningX:Float = 0;

    		if (horizontalSpacing != null)
    		{
    			if (spaceFromBounds)
    			{
    				prevWidth = objects[0].width;
    			}
    			runningX = startX;
    		}
    		else
    		{
    			runningX = objects[0].x;
    		}

    		var prevHeight:Float = 0;
    		var runningY:Float = 0;

    		if (verticalSpacing != null)
    		{
    			if (spaceFromBounds)
    			{
    				prevHeight = objects[0].height;
    			}
    			runningY = startY;
    		}
    		else
    		{
    			runningY = objects[0].y;
    		}

    		if (position != null)
    		{
    			position(objects[0], runningX, runningY);
    		}
    		else
    		{
    			objects[0].x = runningX;
    			objects[0].y = runningY;
    		}

    		var curX:Float = 0;
    		var curY:Float = 0;

    		for (i in 1...objects.length)
    		{
    			var object = objects[i];

    			if (horizontalSpacing != null)
    			{
    				curX = runningX + prevWidth + horizontalSpacing;
    				runningX = curX;
    			}
    			else
    			{
    				curX = object.x;
    			}

    			if (verticalSpacing != null)
    			{
    				curY = runningY + prevHeight + verticalSpacing;
    				runningY = curY;
    			}
    			else
    			{
    				curY = object.y;
    			}

    			if (position != null)
    			{
    				position(object, curX, curY);
    			}
    			else
    			{
    				object.x = curX;
    				object.y = curY;
    			}

    			if (spaceFromBounds)
    			{
    				prevWidth = object.width;
    				prevHeight = object.height;
    			}
    		}
    	}
    public static inline function stopFlickering(Object:FlxObject):FlxObject
    	{
    		FlxFlicker.stopFlickering(Object);
    		return Object;
    	}
    public static function updateSpriteGraphic(sprite:FlxSprite, ?drawStyle:DrawStyle):FlxSprite
    	{
    		if (drawStyle == null)
    		{
    			drawStyle = {smoothing: false};
    		}
    		else if (drawStyle.smoothing == null)
    		{
    			drawStyle.smoothing = false;
    		}

    		sprite.pixels.draw(flashGfxSprite, drawStyle.matrix, drawStyle.colorTransform, drawStyle.blendMode, drawStyle.clipRect, drawStyle.smoothing);
    		sprite.dirty = true;
    		return sprite;
    	}
}
