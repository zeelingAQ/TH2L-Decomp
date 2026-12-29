package flixel.graphics.frames;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxFrame {
    // ---- 字段（成员表实证，20 个）----
    public var frame:Dynamic;
    public var cacheFrameMatrix:Dynamic;
    public var prepareBlitMatrix:Dynamic;
    public var rotateAndFlip:Dynamic;
    public var prepareTransformedBlitMatrix:Dynamic;
    public var prepareMatrix:Dynamic;
    public var fillBlitMatrix:Dynamic;
    public var paint:Dynamic;
    public var paintRotatedAndFlipped:Dynamic;
    public var checkInputBitmap:Dynamic;
    public var getDrawFrameRect:Dynamic;
    public var subFrameTo:Dynamic;
    public var setBorderTo:Dynamic;
    public var clipTo:Dynamic;
    public var copyTo:Dynamic;
    public var destroy:Dynamic;
    public var toString:Dynamic;
    public var set_frame:Dynamic;
    public var sort:Dynamic;
    public var sortByName:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.FlxFrame.boot");
    }
    function cacheFrameMatrix():Void
    	{
    		blitMatrix.copyFrom(this, true);

    		if (FlxG.renderTile)
    			tileMatrix.copyFrom(this, false);
    	}
    inline function checkInputBitmap(?bmd:BitmapData, ?point:Point, rotation = FlxFrameAngle.ANGLE_0, mergeAlpha = false, disposeIfNotEqual = false):BitmapData
    	{
    		final flipXY = rotation != FlxFrameAngle.ANGLE_0;
    		final w = Std.int(flipXY ? sourceSize.y : sourceSize.x);
    		final h = Std.int(flipXY ? sourceSize.x : sourceSize.y);

    		if (bmd != null && disposeIfNotEqual)
    			bmd = FlxDestroyUtil.disposeIfNotEqual(bmd, w, h);

    		if (bmd != null && !mergeAlpha)
    		{
    			if (point != null)
    				_rect.setTo(point.x, point.y, w, h);
    			else
    				_rect.setTo(0, 0, w, h);

    			bmd.fillRect(_rect, FlxColor.TRANSPARENT);
    		}
    		else if (bmd == null)
    		{
    			bmd = new BitmapData(w, h, true, FlxColor.TRANSPARENT);
    		}

    		return bmd;
    	}
    public function clipTo(rect:FlxRect, ?clippedFrame:FlxFrame):FlxFrame
    	{
    		if (clippedFrame == null)
    			clippedFrame = new FlxFrame(parent, angle);

    		copyTo(clippedFrame);
    		return clippedFrame.clip(rect);
    	}
    public function copyTo(?clone:FlxFrame):FlxFrame
    	{
    		if (clone == null)
    		{
    			clone = new FlxFrame(parent, angle);
    		}
    		else
    		{
    			clone.parent = parent;
    			clone.angle = angle;
    			clone.frame = FlxDestroyUtil.put(clone.frame);
    		}

    		clone.offset.copyFrom(offset);
    		clone.flipX = flipX;
    		clone.flipY = flipY;
    		clone.sourceSize.copyFrom(sourceSize);
    		clone.frame = FlxRect.get().copyFrom(frame);
    		clone.type = type;
    		clone.name = name;
    		clone.duration = duration;
    		clone.cacheFrameMatrix();
    		return clone;
    	}
    public function destroy():Void
    	{
    		name = null;
    		parent = null;
    		sourceSize = FlxDestroyUtil.put(sourceSize);
    		offset = FlxDestroyUtil.put(offset);
    		frame = FlxDestroyUtil.put(frame);
    		uv = FlxDestroyUtil.put(uv);
    		blitMatrix = null;
    		tileMatrix = null;
    	}
    public function fillBlitMatrix():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.FlxFrame.fillBlitMatrix");
    }
    inline function getDrawFrameRect(mat:FlxMatrix, rect:Rectangle):Rectangle
    	{
    		final p1 = FlxPoint.weak(frame.x, frame.y);
    		final p2 = FlxPoint.weak(frame.right, frame.bottom);

    		p1.transform(mat);
    		p2.transform(mat);

    		final flxRect = FlxRect.get().fromTwoPoints(p1, p2);
    		flxRect.copyToFlash(rect);
    		flxRect.put();
    		return rect;
    	}
    public function new(parent:FlxGraphic, angle = FlxFrameAngle.ANGLE_0, flipX = false, flipY = false, duration = 0.0)
    	{
    		this.parent = parent;
    		this.angle = angle;
    		this.flipX = flipX;
    		this.flipY = flipY;
    		this.duration = duration;

    		type = FlxFrameType.REGULAR;

    		sourceSize = FlxPoint.get();
    		offset = FlxPoint.get();

    		blitMatrix = new MatrixVector();
    		if (FlxG.renderTile)
    			tileMatrix = new MatrixVector();
    	}
    public function paint(?bmd:BitmapData, ?point:Point, mergeAlpha = false, disposeIfNotEqual = false):BitmapData
    	{
    		bmd = checkInputBitmap(bmd, point, FlxFrameAngle.ANGLE_0, mergeAlpha, disposeIfNotEqual);

    		if (type == FlxFrameType.EMPTY)
    			return bmd;

    		if (angle == FlxFrameAngle.ANGLE_0)
    		{
    			offset.copyTo(_point);
    			if (point != null)
    				_point.offset(point.x, point.y);

    			bmd.copyPixels(parent.bitmap, frame.copyToFlash(_rect), _point, null, null, mergeAlpha);
    		}
    		else
    		{
    			blitMatrix.copyTo(_matrix);
    			if (point != null)
    				_matrix.translate(point.x, point.y);

    			bmd.draw(parent.bitmap, _matrix, null, null, getDrawFrameRect(_matrix, _rect));
    		}

    		return bmd;
    	}
    public function paintRotatedAndFlipped(?bmd:BitmapData, ?point:Point, rotation:FlxFrameAngle = FlxFrameAngle.ANGLE_0, flipX:Bool = false,
    			flipY:Bool = false, mergeAlpha:Bool = false, disposeIfNotEqual:Bool = false):BitmapData
    	{
    		if (type == FlxFrameType.EMPTY && rotation == FlxFrameAngle.ANGLE_0)
    			return paint(bmd, point, mergeAlpha, disposeIfNotEqual);

    		bmd = checkInputBitmap(bmd, point, rotation, mergeAlpha, disposeIfNotEqual);

    		if (type == FlxFrameType.EMPTY)
    			return bmd;

    		final doFlipX = flipX != this.flipX;
    		final doFlipY = flipY != this.flipY;

    		prepareTransformedBlitMatrix(_matrix, rotation, doFlipX, doFlipY);

    		if (point != null)
    			_matrix.translate(point.x, point.y);

    		bmd.draw(parent.bitmap, _matrix, null, null, getDrawFrameRect(_matrix, _rect));
    		return bmd;
    	}
    inline function prepareBlitMatrix(mat:FlxMatrix, blit = true):FlxMatrix
    	{
    		mat.identity();

    		if (blit)
    			mat.translate(-frame.x, -frame.y);

    		if (angle == FlxFrameAngle.ANGLE_90)
    		{
    			mat.rotateByPositive90();
    			mat.translate(frame.height, 0);
    		}
    		else if (angle == FlxFrameAngle.ANGLE_NEG_90)
    		{
    			mat.rotateByNegative90();
    			mat.translate(0, frame.width);
    		}

    		mat.translate(offset.x, offset.y);
    		return mat;
    	}
    public function prepareMatrix(mat:FlxMatrix, rotation:FlxFrameAngle = FlxFrameAngle.ANGLE_0, flipX:Bool = false, flipY:Bool = false):FlxMatrix
    	{
    		if (FlxG.renderBlit)
    		{
    			mat.identity();
    			return mat;
    		}

    		tileMatrix.copyTo(mat);

    		var doFlipX = flipX != this.flipX;
    		var doFlipY = flipY != this.flipY;

    		if (rotation == FlxFrameAngle.ANGLE_0 && !doFlipX && !doFlipY)
    			return mat;

    		return rotateAndFlip(mat, rotation, doFlipX, doFlipY);
    	}
    function prepareTransformedBlitMatrix(mat:FlxMatrix, rotation:FlxFrameAngle = FlxFrameAngle.ANGLE_0, flipX:Bool = false, flipY:Bool = false):FlxMatrix
    	{
    		blitMatrix.copyTo(mat);
    		return rotateAndFlip(mat, rotation, flipX, flipY);
    	}
    inline function rotateAndFlip(mat:FlxMatrix, rotation:FlxFrameAngle = FlxFrameAngle.ANGLE_0, flipX:Bool = false, flipY:Bool = false):FlxMatrix
    	{
    		var w:Int = Std.int(sourceSize.x);
    		var h:Int = Std.int(sourceSize.y);

    		// rotate frame transformation matrix if rotation isn't zero
    		if (rotation != FlxFrameAngle.ANGLE_0)
    		{
    			var t:Int = w;
    			w = h;
    			h = t;

    			if (rotation == FlxFrameAngle.ANGLE_90)
    			{
    				mat.rotateByPositive90();
    				mat.translate(sourceSize.y, 0);
    			}
    			else if (rotation == FlxFrameAngle.ANGLE_270 || rotation == FlxFrameAngle.ANGLE_NEG_90)
    			{
    				mat.rotateByNegative90();
    				mat.translate(0, sourceSize.x);
    			}
    		}

    		// flip frame transformation matrix
    		if (flipX)
    		{
    			mat.scale(-1, 1);
    			mat.translate(w, 0);
    		}

    		if (flipY)
    		{
    			mat.scale(1, -1);
    			mat.translate(0, h);
    		}

    		return mat;
    	}
    public function setBorderTo(border:FlxPoint, ?frameToFill:FlxFrame):FlxFrame
    	{
    		final rect = FlxRect.get(border.x, border.y, sourceSize.x - 2 * border.x, sourceSize.y - 2 * border.y);
    		frameToFill = this.subFrameTo(rect, frameToFill);
    		frameToFill.name = name;
    		FlxDestroyUtil.put(rect);
    		return frameToFill;
    	}
    function set_frame(value:FlxRect):FlxRect
    	{
    		frame = value;
    		updateUV();

    		return value;
    	}
    public static function sort(frames:Array<FlxFrame>, prefixLength:Int, suffixLength:Int, warn = true):Void
    	{
    		sortHelper(frames, prefixLength, suffixLength, warn);
    	}
    public static function sortByName(frame1:FlxFrame, frame2:FlxFrame, prefixLength:Int, suffixLength:Int):Int
    	{
    		inline function getNameOrder(name:String):Int
    		{
    			final num:Null<Int> = Std.parseInt(name.substring(prefixLength, name.length - suffixLength));
    			return if (num == null) 0 else FlxMath.absInt(num);
    		}

    		return getNameOrder(frame1.name) - getNameOrder(frame2.name);
    	}
    public function subFrameTo(rect:FlxRect, ?frameToFill:FlxFrame):FlxFrame
    	{
    		if (frameToFill == null)
    		{
    			frameToFill = new FlxFrame(parent, angle);
    		}
    		else
    		{
    			frameToFill.parent = parent;
    			frameToFill.angle = angle;
    			frameToFill.frame = FlxDestroyUtil.put(frameToFill.frame);
    		}

    		frameToFill.sourceSize.set(rect.width, rect.height);

    		// no need to make all calculations if original frame is empty...
    		if (type == FlxFrameType.EMPTY)
    		{
    			frameToFill.type = FlxFrameType.EMPTY;
    			frameToFill.offset.set(0, 0);
    			return frameToFill;
    		}

    		var clippedRect:FlxRect = FlxRect.get().setSize(frame.width, frame.height);
    		if (angle != FlxFrameAngle.ANGLE_0)
    		{
    			clippedRect.width = frame.height;
    			clippedRect.height = frame.width;
    		}

    		var ox:Float = Math.max(offset.x, 0);
    		var oy:Float = Math.max(offset.y, 0);

    		rect.offset(-ox, -oy);
    		var frameRect:FlxRect = clippedRect.intersection(rect);
    		clippedRect = FlxDestroyUtil.put(clippedRect);
    		rect.offset(ox, oy);

    		if (frameRect.isEmpty)
    		{
    			frameToFill.type = FlxFrameType.EMPTY;
    			frameRect.set(0, 0, 0, 0);
    			frameToFill.frame = frameRect;
    			frameToFill.offset.set(0, 0);
    		}
    		else
    		{
    			frameToFill.type = FlxFrameType.REGULAR;
    			frameToFill.offset.set(frameRect.x, frameRect.y).subtract(rect.x, rect.y).add(offset);

    			final p1 = FlxPoint.weak(frameRect.x, frameRect.y);
    			final p2 = FlxPoint.weak(frameRect.right, frameRect.bottom);

    			_matrix.identity();

    			if (angle == FlxFrameAngle.ANGLE_NEG_90)
    			{
    				_matrix.rotateByPositive90();
    				_matrix.translate(frame.width, 0);
    			}
    			else if (angle == FlxFrameAngle.ANGLE_90)
    			{
    				_matrix.rotateByNegative90();
    				_matrix.translate(0, frame.height);
    			}

    			if (angle != FlxFrameAngle.ANGLE_0)
    			{
    				p1.transform(_matrix);
    				p2.transform(_matrix);
    			}

    			frameRect.fromTwoPoints(p1, p2);
    			frameRect.offset(frame.x, frame.y);
    			frameToFill.frame = frameRect;
    			frameToFill.cacheFrameMatrix();
    		}

    		return frameToFill;
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([LabelValuePair.weak("name", name)]);
    	}
}
