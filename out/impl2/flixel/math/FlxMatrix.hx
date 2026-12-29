package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMatrix {
    // ---- 字段（成员表实证，6 个）----
    public var rotateWithTrig:Dynamic;
    public var rotateBy180:Dynamic;
    public var rotateByPositive90:Dynamic;
    public var rotateByNegative90:Dynamic;
    public var transformX:Dynamic;
    public var transformY:Dynamic;

    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxMatrix.new");
    }
    public inline function rotateBy180():FlxMatrix
    	{
    		this.setTo(-a, -b, -c, -d, -tx, -ty);
    		return this;
    	}
    public inline function rotateByNegative90():FlxMatrix
    	{
    		this.setTo(b, -a, d, -c, ty, -tx);
    		return this;
    	}
    public inline function rotateByPositive90():FlxMatrix
    	{
    		this.setTo(-b, a, -d, c, -ty, tx);
    		return this;
    	}
    public inline function rotateWithTrig(cos:Float, sin:Float):FlxMatrix
    	{
    		var a1:Float = a * cos - b * sin;
    		b = a * sin + b * cos;
    		a = a1;

    		var c1:Float = c * cos - d * sin;
    		d = c * sin + d * cos;
    		c = c1;

    		var tx1:Float = tx * cos - ty * sin;
    		ty = tx * sin + ty * cos;
    		tx = tx1;

    		return this;
    	}
    public inline function transformX(px:Float, py:Float):Float
    	{
    		return px * a + py * c + tx;
    	}
    public inline function transformY(px:Float, py:Float):Float
    	{
    		return px * b + py * d + ty;
    	}
}
