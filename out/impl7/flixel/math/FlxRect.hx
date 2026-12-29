package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxRect {
    // ---- 字段（成员表实证，1 个）----
    public var pool:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxRect.boot");
    }
    public inline function ceil():FlxRect
    	{
    		x = Math.ceil(x);
    		y = Math.ceil(y);
    		width = Math.ceil(width);
    		height = Math.ceil(height);
    		return this;
    	}
    public inline function containsPoint(point:FlxPoint):Bool
    	{
    		final result = containsXY(point.x, point.y);
    		point.putWeak();
    		return result;
    	}
    public inline function copyFrom(rect:FlxRect):FlxRect
    	{
    		x = rect.x;
    		y = rect.y;
    		width = rect.width;
    		height = rect.height;

    		rect.putWeak();
    		return this;
    	}
    public inline function copyFromFlash(FlashRect:Rectangle):FlxRect
    	{
    		x = FlashRect.x;
    		y = FlashRect.y;
    		width = FlashRect.width;
    		height = FlashRect.height;
    		return this;
    	}
    public inline function copyTo(rect:FlxRect):FlxRect
    	{
    		rect.x = x;
    		rect.y = y;
    		rect.width = width;
    		rect.height = height;

    		putWeak();
    		return rect;
    	}
    public inline function copyToFlash(?FlashRect:Rectangle):Rectangle
    	{
    		if (FlashRect == null)
    		{
    			FlashRect = new Rectangle();
    		}

    		FlashRect.x = x;
    		FlashRect.y = y;
    		FlashRect.width = width;
    		FlashRect.height = height;
    		return FlashRect;
    	}
    inline function destroy() return this.destroy();
    	inline function setSize(w, h) return this.setSize(w, h);
    	inline function setPosition(x, y) return this.setPosition(x, y);
    	inline function set(x = 0.0, y = 0.0, w = 0.0, h = 0.0) return this.set(x, y, w, h);
    	inline function setBounds(x1, y1, x2, y2) return this.setBounds(x1, y1, x2, y2);
    	inline function setAbs(x, y, w, h) return this.setAbs(x, y, w, h);
    	inline function setBoundsAbs(x1 = 0.0, y1 = 0.0, x2 = 0.0, y2 = 0.0) return this.setBoundsAbs(x1, y1, x2, y2);
    	inline function copyFrom(rect) return this.copyFrom(rect);
    	inline function copyFromFlash(rect) return this.copyFromFlash(rect);
    	inline function union(rect) return this.union(rect);
    	inline function floor() return this.floor();
    	inline function ceil() return this.ceil();
    	inline function round() return this.round();
    	inline function fromTwoPoints(p1, p2) return this.fromTwoPoints(p1, p2);
    	inline function unionWithPoint(p) return this.unionWithPoint(p);
    	inline function offset(dx, dy) return this.offset(dx, dy);
    	inline function clipTo(rect) return this.clipTo(rect);
    }
    public inline function equals(rect:FlxRect):Bool
    	{
    		var result = FlxMath.equal(x, rect.x) && FlxMath.equal(y, rect.y) && FlxMath.equal(width, rect.width) && FlxMath.equal(height, rect.height);
    		rect.putWeak();
    		return result;
    	}
    public inline function floor():FlxRect
    	{
    		x = Math.floor(x);
    		y = Math.floor(y);
    		width = Math.floor(width);
    		height = Math.floor(height);
    		return this;
    	}
    public inline function fromTwoPoints(Point1:FlxPoint, Point2:FlxPoint):FlxRect
    	{
    		var minX:Float = Math.min(Point1.x, Point2.x);
    		var minY:Float = Math.min(Point1.y, Point2.y);

    		var maxX:Float = Math.max(Point1.x, Point2.x);
    		var maxY:Float = Math.max(Point1.y, Point2.y);

    		Point1.putWeak();
    		Point2.putWeak();
    		return this.set(minX, minY, maxX - minX, maxY - minY);
    	}
    public static inline function get(x = 0.0, y = 0.0, width = 0.0, height = 0.0):FlxRect
    	{
    		return getPooled().set(x, y, width, height);
    	}
    public function getRotatedBounds(degrees:Float, ?origin:FlxPoint, ?newRect:FlxRect):FlxRect
    	{
    		if (origin == null)
    			origin = FlxPoint.weak(0, 0);

    		if (newRect == null)
    			newRect = FlxRect.get();

    		degrees = degrees % 360;
    		if (degrees == 0)
    		{
    			origin.putWeak();
    			return newRect.set(x, y, width, height);
    		}

    		if (degrees < 0)
    			degrees += 360;

    		var radians = FlxAngle.TO_RAD * degrees;
    		var cos = Math.cos(radians);
    		var sin = Math.sin(radians);

    		var left = -origin.x;
    		var top = -origin.y;
    		var right = -origin.x + width;
    		var bottom = -origin.y + height;
    		if (degrees < 90)
    		{
    			newRect.x = x + origin.x + cos * left - sin * bottom;
    			newRect.y = y + origin.y + sin * left + cos * top;
    		}
    		else if (degrees < 180)
    		{
    			newRect.x = x + origin.x + cos * right - sin * bottom;
    			newRect.y = y + origin.y + sin * left  + cos * bottom;
    		}
    		else if (degrees < 270)
    		{
    			newRect.x = x + origin.x + cos * right - sin * top;
    			newRect.y = y + origin.y + sin * right + cos * bottom;
    		}
    		else
    		{
    			newRect.x = x + origin.x + cos * left - sin * top;
    			newRect.y = y + origin.y + sin * right + cos * top;
    		}
    		// temp var, in case input rect is the output rect
    		var newHeight = Math.abs(cos * height) + Math.abs(sin * width );
    		newRect.width = Math.abs(cos * width ) + Math.abs(sin * height);
    		newRect.height = newHeight;

    		origin.putWeak();
    		return newRect;
    	}
    inline function get_bottom():Float
    	{
    		return y + height;
    	}
    inline function get_isEmpty():Bool
    	{
    		return width == 0 || height == 0;
    	}
    inline function set_left(Value:Float):Float
    	{
    		width -= Value - x;
    		return x = Value;
    	}
    static function get_pool():IFlxPool<FlxRect>
    	{
    		return _pool;
    	}
    inline function set_right(Value:Float):Float
    	{
    		width = Value - x;
    		return Value;
    	}
    inline function get_top():Float
    	{
    		return y;
    	}
    public function intersection(rect:FlxRect, ?result:FlxRect):FlxRect
    	{
    		if (result == null)
    			result = FlxRect.get();

    		final x0:Float = x < rect.x ? rect.x : x;
    		final x1:Float = right > rect.right ? rect.right : right;
    		final y0:Float = y < rect.y ? rect.y : y;
    		final y1:Float = bottom > rect.bottom ? rect.bottom : bottom;
    		rect.putWeak();

    		if (x1 <= x0 || y1 <= y0)
    			return result.set(0, 0, 0, 0);

    		return result.set(x0, y0, x1 - x0, y1 - y0);
    	}
    public function new(X:Float = 0, Y:Float = 0, Width:Float = 0, Height:Float = 0)
    	{
    		set(X, Y, Width, Height);
    	}
    public inline function offset(dx:Float, dy:Float):FlxRect
    	{
    		x += dx;
    		y += dy;
    		return this;
    	}
    public inline function overlaps(rect:FlxRect):Bool
    	{
    		final result = rect.right > left
    			&& rect.left < right
    			&& rect.bottom > top
    			&& rect.top < bottom;
    		rect.putWeak();
    		return result;
    	}
    public inline function put():Void
    	{
    		if (!_inPool)
    		{
    			_inPool = true;
    			_pool.putUnsafe(this);
    		}
    	}
    public inline function putWeak():Void
    	{
    		if (_weak)
    		{
    			put();
    		}
    	}
    public inline function round():FlxRect
    	{
    		x = Math.round(x);
    		y = Math.round(y);
    		width = Math.round(width);
    		height = Math.round(height);
    		return this;
    	}
    public inline function set(x = 0.0, y = 0.0, width = 0.0, height = 0.0):FlxRect
    	{
    		this.x = x;
    		this.y = y;
    		this.width = width;
    		this.height = height;
    		return this;
    	}
    public inline function setPosition(x:Float, y:Float):FlxRect
    	{
    		this.x = x;
    		this.y = y;
    		return this;
    	}
    public inline function setSize(Width:Float, Height:Float):FlxRect
    	{
    		width = Width;
    		height = Height;
    		return this;
    	}
    inline function set_bottom(Value:Float):Float
    	{
    		height = Value - y;
    		return Value;
    	}
    inline function set_left(Value:Float):Float
    	{
    		width -= Value - x;
    		return x = Value;
    	}
    inline function set_right(Value:Float):Float
    	{
    		width = Value - x;
    		return Value;
    	}
    inline function set_top(Value:Float):Float
    	{
    		height -= Value - y;
    		return y = Value;
    	}
    public inline function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("x", x),
    			LabelValuePair.weak("y", y),
    			LabelValuePair.weak("w", width),
    			LabelValuePair.weak("h", height)
    		]);
    	}
    public inline function union(Rect:FlxRect):FlxRect
    	{
    		var minX:Float = Math.min(x, Rect.x);
    		var minY:Float = Math.min(y, Rect.y);
    		var maxX:Float = Math.max(right, Rect.right);
    		var maxY:Float = Math.max(bottom, Rect.bottom);

    		Rect.putWeak();
    		return set(minX, minY, maxX - minX, maxY - minY);
    	}
    public inline function unionWithPoint(Point:FlxPoint):FlxRect
    	{
    		var minX:Float = Math.min(x, Point.x);
    		var minY:Float = Math.min(y, Point.y);
    		var maxX:Float = Math.max(right, Point.x);
    		var maxY:Float = Math.max(bottom, Point.y);

    		Point.putWeak();
    		return set(minX, minY, maxX - minX, maxY - minY);
    	}
    public static inline function weak(x = 0.0, y = 0.0, width = 0.0, height = 0.0):FlxRect
    	{
    		return getPooled(true).set(x, y, width, height);
    	}
}
