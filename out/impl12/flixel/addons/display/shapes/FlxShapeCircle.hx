package flixel.addons.display.shapes;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxShapeCircle {
    // ---- 字段（成员表实证，1 个）----
    public var radius:Dynamic;

    override public inline function drawSpecificShape(?matrix:Matrix):Void
    	{
    		FlxSpriteUtil.drawCircle(this, radius, radius, radius, fillColor, lineStyle, {matrix: matrix});
    	}
    function getStrokeOffsetX():Float
    	{
    		return strokeBuffer / 2;
    	}
    function getStrokeOffsetY():Float
    	{
    		return strokeBuffer / 2;
    	}
    public function get_strokeBuffer():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShapeCircle.get_strokeBuffer");
    }
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShapeCircle.new");
    }
    public function set_radius(v:Dynamic):Dynamic {
        return radius = v;
    }
}
