package lime.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Vector2 {
    // ---- 字段（成员表实证，16 个）----
    public var add:Dynamic;
    public var clone:Dynamic;
    public var equals:Dynamic;
    public var normalize:Dynamic;
    public var offset:Dynamic;
    public var setTo:Dynamic;
    public var subtract:Dynamic;
    public var __toFlashPoint:Dynamic;
    public var get_length:Dynamic;
    public var get_lengthSquared:Dynamic;
    public var distance:Dynamic;
    public var interpolate:Dynamic;
    public var polar:Dynamic;
    public var distance:Dynamic;
    public var interpolate:Dynamic;
    public var polar:Dynamic;

    public function __toFlashPoint():Dynamic {
        throw new haxe.Exception("TODO lime.math.Vector2.__toFlashPoint");
    }
    public function add(v:Vector2, result:Vector2 = null):Vector2
    	{
    		if (result == null) result = new Vector2();
    		result.setTo(v.x + x, v.y + y);
    		return result;
    	}
    public function clone():Vector2
    	{
    		return new Vector2(x, y);
    	}
    public static function distance(pt1:Vector2, pt2:Vector2):Float
    	{
    		var dx = pt1.x - pt2.x;
    		var dy = pt1.y - pt2.y;
    		return Math.sqrt(dx * dx + dy * dy);
    	}
    public function equals(toCompare:Vector2):Bool
    	{
    		return toCompare != null && toCompare.x == x && toCompare.y == y;
    	}
    public function get_length():Dynamic {
        throw new haxe.Exception("TODO lime.math.Vector2.get_length");
    }
    public function get_lengthSquared():Dynamic {
        throw new haxe.Exception("TODO lime.math.Vector2.get_lengthSquared");
    }
    public static function interpolate(pt1:Vector2, pt2:Vector2, f:Float, result:Vector2 = null):Vector2
    	{
    		if (result == null) result = new Vector2();
    		result.setTo(pt2.x + f * (pt1.x - pt2.x), pt2.y + f * (pt1.y - pt2.y));
    		return result;
    	}
    public function new(x:Float = 0, y:Float = 0)
    	{
    		this.x = x;
    		this.y = y;
    	}
    public function normalize(thickness:Float):Void
    	{
    		if (x == 0 && y == 0)
    		{
    			return;
    		}
    		else
    		{
    			var norm = thickness / Math.sqrt(x * x + y * y);
    			x *= norm;
    			y *= norm;
    		}
    	}
    public function offset(dx:Float, dy:Float):Void
    	{
    		x += dx;
    		y += dy;
    	}
    public static function polar(len:Float, angle:Float, result:Vector2 = null):Vector2
    	{
    		if (result == null) result = new Vector2();
    		result.setTo(len * Math.cos(angle), len * Math.sin(angle));
    		return result;
    	}
    public inline function setTo(xa:Float, ya:Float):Void
    	{
    		x = xa;
    		y = ya;
    	}
    public function subtract(v:Vector2, result:Vector2 = null):Vector2
    	{
    		if (result == null) result = new Vector2();
    		result.setTo(x - v.x, y - v.y);
    		return result;
    	}
}
