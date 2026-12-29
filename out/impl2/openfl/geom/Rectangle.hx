package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Rectangle {
    // ---- 字段（成员表实证，38 个）----
    public var clone:Dynamic;
    public var contains:Dynamic;
    public var containsPoint:Dynamic;
    public var containsRect:Dynamic;
    public var copyFrom:Dynamic;
    public var equals:Dynamic;
    public var inflate:Dynamic;
    public var inflatePoint:Dynamic;
    public var intersection:Dynamic;
    public var intersects:Dynamic;
    public var isEmpty:Dynamic;
    public var offset:Dynamic;
    public var offsetPoint:Dynamic;
    public var setEmpty:Dynamic;
    public var setTo:Dynamic;
    public var toString:Dynamic;
    public var union:Dynamic;
    public var __contract:Dynamic;
    public var __expand:Dynamic;
    public var __toLimeRectangle:Dynamic;
    public var __transform:Dynamic;
    public var get_bottom:Dynamic;
    public var set_bottom:Dynamic;
    public var get_bottomRight:Dynamic;
    public var set_bottomRight:Dynamic;
    public var get_left:Dynamic;
    public var set_left:Dynamic;
    public var get_right:Dynamic;
    public var set_right:Dynamic;
    public var get_size:Dynamic;
    public var set_size:Dynamic;
    public var get_top:Dynamic;
    public var set_top:Dynamic;
    public var get_topLeft:Dynamic;
    public var set_topLeft:Dynamic;
    public var left:Dynamic;
    public var right:Dynamic;
    public var toString:Dynamic;

    public function __contract():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.__contract");
    }
    public function __expand():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.__expand");
    }
    public function __toLimeRectangle():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.__toLimeRectangle");
    }
    public function __transform():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.__transform");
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
    public function containsPoint():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.containsPoint");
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
    public function get_bottom():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_bottom");
    }
    public function get_bottomRight():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_bottomRight");
    }
    public function get_left():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_left");
    }
    public function get_right():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_right");
    }
    public function get_size():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_size");
    }
    public function get_top():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_top");
    }
    public function get_topLeft():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.get_topLeft");
    }
    public function inflate(dx:Float, dy:Float):Void
    	{
    		x -= dx;
    		width += dx * 2;
    		y -= dy;
    		height += dy * 2;
    	}
    public function inflatePoint():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.inflatePoint");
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
    public function offsetPoint():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.offsetPoint");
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
    public function set_bottom():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_bottom");
    }
    public function set_bottomRight():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_bottomRight");
    }
    public function set_left():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_left");
    }
    public function set_right():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_right");
    }
    public function set_size():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_size");
    }
    public function set_top():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_top");
    }
    public function set_topLeft():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.set_topLeft");
    }
    public function toString():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Rectangle.toString");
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
