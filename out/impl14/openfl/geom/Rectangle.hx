package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Rectangle {
    // ---- 字段（成员表实证，2 个）----
    public var left:Dynamic;
    public var right:Dynamic;

    @:noCompletion private function __contract(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		if (this.width == 0 && this.height == 0)
    		{
    			return;
    		}

    		var offsetX = 0.0;
    		var offsetY = 0.0;
    		var offsetRight = 0.0;
    		var offsetBottom = 0.0;

    		if (this.x < x) offsetX = x - this.x;
    		if (this.y < y) offsetY = y - this.y;
    		if (this.right > x + width) offsetRight = (x + width) - this.right;
    		if (this.bottom > y + height) offsetBottom = (y + height) - this.bottom;

    		this.x += offsetX;
    		this.y += offsetY;
    		this.width += offsetRight - offsetX;
    		this.height += offsetBottom - offsetY;
    	}
    @:noCompletion private function __expand(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		if (this.width == 0 && this.height == 0)
    		{
    			this.x = x;
    			this.y = y;
    			this.width = width;
    			this.height = height;
    			return;
    		}

    		var cacheRight = right;
    		var cacheBottom = bottom;

    		if (this.x > x)
    		{
    			this.x = x;
    			this.width = cacheRight - x;
    		}
    		if (this.y > y)
    		{
    			this.y = y;
    			this.height = cacheBottom - y;
    		}
    		if (cacheRight < x + width) this.width = x + width - this.x;
    		if (cacheBottom < y + height) this.height = y + height - this.y;
    	}
    @:noCompletion private function __toLimeRectangle():LimeRectangle
    	{
    		if (__limeRectangle == null)
    		{
    			__limeRectangle = new LimeRectangle();
    		}

    		__limeRectangle.setTo(x, y, width, height);
    		return __limeRectangle;
    	}
    @:noCompletion private function __transform(rect:Rectangle, m:Matrix):Void
    	{
    		var tx0 = m.a * x + m.c * y;
    		var tx1 = tx0;
    		var ty0 = m.b * x + m.d * y;
    		var ty1 = ty0;

    		var tx = m.a * (x + width) + m.c * y;
    		var ty = m.b * (x + width) + m.d * y;

    		if (tx < tx0) tx0 = tx;
    		if (ty < ty0) ty0 = ty;
    		if (tx > tx1) tx1 = tx;
    		if (ty > ty1) ty1 = ty;

    		tx = m.a * (x + width) + m.c * (y + height);
    		ty = m.b * (x + width) + m.d * (y + height);

    		if (tx < tx0) tx0 = tx;
    		if (ty < ty0) ty0 = ty;
    		if (tx > tx1) tx1 = tx;
    		if (ty > ty1) ty1 = ty;

    		tx = m.a * x + m.c * (y + height);
    		ty = m.b * x + m.d * (y + height);

    		if (tx < tx0) tx0 = tx;
    		if (ty < ty0) ty0 = ty;
    		if (tx > tx1) tx1 = tx;
    		if (ty > ty1) ty1 = ty;

    		rect.setTo(tx0 + m.tx, ty0 + m.ty, tx1 - tx0, ty1 - ty0);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.boot");
    }
    public function clone():Rectangle
    	{
    		return new Rectangle(x, y, width, height);
    	}
    public function contains(x:Float, y:Float):Bool
    	{
    		return x >= this.x && y >= this.y && x < right && y < bottom;
    	}
    public function containsPoint(point:Point):Bool
    	{
    		return contains(point.x, point.y);
    	}
    public function containsRect(rect:Rectangle):Bool
    	{
    		if (rect.width <= 0 || rect.height <= 0)
    		{
    			return rect.x > x && rect.y > y && rect.right < right && rect.bottom < bottom;
    		}
    		else
    		{
    			return rect.x >= x && rect.y >= y && rect.right <= right && rect.bottom <= bottom;
    		}
    	}
    public function copyFrom(sourceRect:Rectangle):Void
    	{
    		x = sourceRect.x;
    		y = sourceRect.y;
    		width = sourceRect.width;
    		height = sourceRect.height;
    	}
    public function equals(toCompare:Rectangle):Bool
    	{
    		return toCompare != null && x == toCompare.x && y == toCompare.y && width == toCompare.width && height == toCompare.height;
    	}
    private function get_bottom():Float;
    	private function get_bottomRight():Point;
    	private function get_left():Float;
    	private function get_right():Float;
    	private function get_size():Point;
    	private function get_top():Float;
    	private function get_topLeft():Point;
    	private function set_bottom(value:Float):Float;
    	private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    private function get_bottomRight():Point;
    	private function get_left():Float;
    	private function get_right():Float;
    	private function get_size():Point;
    	private function get_top():Float;
    	private function get_topLeft():Point;
    	private function set_bottom(value:Float):Float;
    	private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    public function get_left():Dynamic {
        return left;
    }
    public function get_right():Dynamic {
        return right;
    }
    private function get_size():Point;
    	private function get_top():Float;
    	private function get_topLeft():Point;
    	private function set_bottom(value:Float):Float;
    	private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    private function get_top():Float;
    	private function get_topLeft():Point;
    	private function set_bottom(value:Float):Float;
    	private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    private function get_topLeft():Point;
    	private function set_bottom(value:Float):Float;
    	private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    public function inflate(dx:Float, dy:Float):Void
    	{
    		x -= dx;
    		width += dx * 2;
    		y -= dy;
    		height += dy * 2;
    	}
    public function inflatePoint(point:Point):Void
    	{
    		inflate(point.x, point.y);
    	}
    public function intersection(toIntersect:Rectangle, result:Rectangle = null):Rectangle
    	{
    		if (result == null) result = new Rectangle();

    		var x0 = x < toIntersect.x ? toIntersect.x : x;
    		var x1 = right > toIntersect.right ? toIntersect.right : right;

    		if (x1 <= x0)
    		{
    			result.setEmpty();
    			return result;
    		}

    		var y0 = y < toIntersect.y ? toIntersect.y : y;
    		var y1 = bottom > toIntersect.bottom ? toIntersect.bottom : bottom;

    		if (y1 <= y0)
    		{
    			result.setEmpty();
    			return result;
    		}

    		result.x = x0;
    		result.y = y0;
    		result.width = x1 - x0;
    		result.height = y1 - y0;
    		return result;
    	}
    public function intersects(toIntersect:Rectangle):Bool
    	{
    		var x0 = x < toIntersect.x ? toIntersect.x : x;
    		var x1 = right > toIntersect.right ? toIntersect.right : right;

    		if (x1 <= x0)
    		{
    			return false;
    		}

    		var y0 = y < toIntersect.y ? toIntersect.y : y;
    		var y1 = bottom > toIntersect.bottom ? toIntersect.bottom : bottom;

    		return y1 > y0;
    	}
    public function isEmpty():Bool
    	{
    		return (width <= 0 || height <= 0);
    	}
    public function new(x:Float = 0, y:Float = 0, width:Float = 0, height:Float = 0):Void
    	{
    		this.x = x;
    		this.y = y;
    		this.width = width;
    		this.height = height;
    	}
    public function offset(dx:Float, dy:Float):Void
    	{
    		x += dx;
    		y += dy;
    	}
    public function offsetPoint(point:Point):Void
    	{
    		x += point.x;
    		y += point.y;
    	}
    public function setEmpty():Void
    	{
    		x = y = width = height = 0;
    	}
    public function setTo(xa:Float, ya:Float, widtha:Float, heighta:Float):Void
    	{
    		x = xa;
    		y = ya;
    		width = widtha;
    		height = heighta;
    	}
    private function set_bottom(value:Float):Float;
    	private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    private function set_bottomRight(value:Point):Point;
    	private function set_left(value:Float):Float;
    	private function set_right(value:Float):Float;
    	private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    public function set_left(v:Dynamic):Dynamic {
        return left = v;
    }
    public function set_right(v:Dynamic):Dynamic {
        return right = v;
    }
    private function set_size(value:Point):Point;
    	private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    private function set_top(value:Float):Float;
    	private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    private function set_topLeft(value:Point):Point;
    	#end
    }
    #else
    typedef Rectangle = openfl.geom.Rectangle;
    #end
    public function toString():String
    	{
    		return '(x=$x, y=$y, width=$width, height=$height)';
    	}
    public function union(toUnion:Rectangle, result:Rectangle = null):Rectangle
    	{
    		if (result == null) result = new Rectangle();

    		if (width == 0 || height == 0)
    		{
    			result.copyFrom(toUnion);
    		}
    		else if (toUnion.width == 0 || toUnion.height == 0)
    		{
    			result.copyFrom(this);
    		}
    		else
    		{
    			var x0 = x > toUnion.x ? toUnion.x : x;
    			var x1 = right < toUnion.right ? toUnion.right : right;
    			var y0 = y > toUnion.y ? toUnion.y : y;
    			var y1 = bottom < toUnion.bottom ? toUnion.bottom : bottom;

    			result.setTo(x0, y0, x1 - x0, y1 - y0);
    		}

    		return result;
    	}
}
