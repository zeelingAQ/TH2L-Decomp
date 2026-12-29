package shaders;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class RGBPalette {

    public function new()
    	{
    		r = 0xFFFF0000;
    		g = 0xFF00FF00;
    		b = 0xFF0000FF;
    		mult = 1.0;
    	}
    private function set_b(color:FlxColor) {
    		b = color;
    		shader.b.value = [color.redFloat, color.greenFloat, color.blueFloat];
    		return color;
    	}
    private function set_g(color:FlxColor) {
    		g = color;
    		shader.g.value = [color.redFloat, color.greenFloat, color.blueFloat];
    		return color;
    	}
    private function set_mult(value:Float) {
    		mult = FlxMath.bound(value, 0, 1);
    		shader.mult.value = [mult];
    		return mult;
    	}
    private function set_r(color:FlxColor) {
    		r = color;
    		shader.r.value = [color.redFloat, color.greenFloat, color.blueFloat];
    		return color;
    	}
}
