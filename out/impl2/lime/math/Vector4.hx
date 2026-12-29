package lime.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Vector4 {
    // ---- 字段（成员表实证，64 个）----
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var add:Dynamic;
    public var clone:Dynamic;
    public var copyFrom:Dynamic;
    public var crossProduct:Dynamic;
    public var decrementBy:Dynamic;
    public var dotProduct:Dynamic;
    public var equals:Dynamic;
    public var incrementBy:Dynamic;
    public var nearEquals:Dynamic;
    public var negate:Dynamic;
    public var normalize:Dynamic;
    public var project:Dynamic;
    public var scaleBy:Dynamic;
    public var setTo:Dynamic;
    public var subtract:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var get_lengthSquared:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var subtract:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var add:Dynamic;
    public var clone:Dynamic;
    public var copyFrom:Dynamic;
    public var crossProduct:Dynamic;
    public var decrementBy:Dynamic;
    public var dotProduct:Dynamic;
    public var equals:Dynamic;
    public var incrementBy:Dynamic;
    public var nearEquals:Dynamic;
    public var negate:Dynamic;
    public var normalize:Dynamic;
    public var project:Dynamic;
    public var scaleBy:Dynamic;
    public var setTo:Dynamic;
    public var subtract:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var get_lengthSquared:Dynamic;
    public var angleBetween:Dynamic;
    public var distance:Dynamic;
    public var distanceSquared:Dynamic;
    public var get_X_AXIS:Dynamic;
    public var get_Y_AXIS:Dynamic;
    public var get_Z_AXIS:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var length:Dynamic;
    public var toString:Dynamic;

    public inline function add(a:Vector4, result:Vector4 = null):Vector4
    	{
    		if (result == null) result = new Vector4();
    		result.setTo(this.x + a.x, this.y + a.y, this.z + a.z);
    		return result;
    	}
    public static inline function angleBetween(a:Vector4, b:Vector4):Float
    	{
    		var a0 = a.clone();
    		a0.normalize();
    		var b0 = b.clone();
    		b0.normalize();

    		return Math.acos(a0.dotProduct(b0));
    	}
    public inline function clone():Vector4
    	{
    		return new Vector4(x, y, z, w);
    	}
    public inline function copyFrom(sourceVector4:Vector4):Void
    	{
    		x = sourceVector4.x;
    		y = sourceVector4.y;
    		z = sourceVector4.z;
    	}
    public inline function crossProduct(a:Vector4, result:Vector4 = null):Vector4
    	{
    		if (result == null) result = new Vector4();
    		result.setTo(y * a.z - z * a.y, z * a.x - x * a.z, x * a.y - y * a.x);
    		result.w = 1;
    		return result;
    	}
    public inline function decrementBy(a:Vector4):Void
    	{
    		x -= a.x;
    		y -= a.y;
    		z -= a.z;
    	}
    public inline static function distance(pt1:Vector4, pt2:Vector4):Float
    	{
    		var x = pt2.x - pt1.x;
    		var y = pt2.y - pt1.y;
    		var z = pt2.z - pt1.z;

    		return Math.sqrt(x * x + y * y + z * z);
    	}
    public inline static function distanceSquared(pt1:Vector4, pt2:Vector4):Float
    	{
    		var x = pt2.x - pt1.x;
    		var y = pt2.y - pt1.y;
    		var z = pt2.z - pt1.z;

    		return x * x + y * y + z * z;
    	}
    public inline function dotProduct(a:Vector4):Float
    	{
    		return x * a.x + y * a.y + z * a.z;
    	}
    public inline function equals(toCompare:Vector4, ?allFour:Bool = false):Bool
    	{
    		return x == toCompare.x && y == toCompare.y && z == toCompare.z && (!allFour || w == toCompare.w);
    	}
    private inline static function get_X_AXIS():Vector4
    	{
    		return new Vector4(1, 0, 0);
    	}
    private inline static function get_Y_AXIS():Vector4
    	{
    		return new Vector4(0, 1, 0);
    	}
    private inline static function get_Z_AXIS():Vector4
    	{
    		return new Vector4(0, 0, 1);
    	}
    public function get_length():Dynamic {
        throw new haxe.Exception("TODO lime.math.Vector4.get_length");
    }
    public function get_lengthSquared():Dynamic {
        throw new haxe.Exception("TODO lime.math.Vector4.get_lengthSquared");
    }
    public inline function incrementBy(a:Vector4):Void
    	{
    		x += a.x;
    		y += a.y;
    		z += a.z;
    	}
    public inline function nearEquals(toCompare:Vector4, tolerance:Float, ?allFour:Bool = false):Bool
    	{
    		return Math.abs(x - toCompare.x) < tolerance
    			&& Math.abs(y - toCompare.y) < tolerance
    			&& Math.abs(z - toCompare.z) < tolerance
    			&& (!allFour || Math.abs(w - toCompare.w) < tolerance);
    	}
    public inline function negate():Void
    	{
    		x *= -1;
    		y *= -1;
    		z *= -1;
    	}
    public function new(x:Float = 0., y:Float = 0., z:Float = 0., w:Float = 0.)
    	{
    		this.w = w;
    		this.x = x;
    		this.y = y;
    		this.z = z;
    	}
    public inline function normalize():Float
    	{
    		var l = length;

    		if (l != 0)
    		{
    			x /= l;
    			y /= l;
    			z /= l;
    		}

    		return l;
    	}
    public inline function project():Void
    	{
    		x /= w;
    		y /= w;
    		z /= w;
    	}
    public inline function scaleBy(s:Float):Void
    	{
    		x *= s;
    		y *= s;
    		z *= s;
    	}
    public inline function setTo(xa:Float, ya:Float, za:Float):Void
    	{
    		x = xa;
    		y = ya;
    		z = za;
    	}
    public inline function subtract(a:Vector4, result:Vector4 = null):Vector4
    	{
    		if (result == null) result = new Vector4();
    		result.setTo(x - a.x, y - a.y, z - a.z);
    		return result;
    	}
    public function toString():Dynamic {
        throw new haxe.Exception("TODO lime.math.Vector4.toString");
    }
}
