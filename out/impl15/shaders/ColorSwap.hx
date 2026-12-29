package shaders;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ColorSwap {

    public function new()
    	{
    		shader.uTime.value = [0, 0, 0];
    		shader.awesomeOutline.value = [false];
    	}
    private function set_brightness(value:Float) {
    		brightness = value;
    		shader.uTime.value[2] = brightness;
    		return brightness;
    	}
    private function set_hue(value:Float) {
    		hue = value;
    		shader.uTime.value[0] = hue;
    		return hue;
    	}
    private function set_saturation(value:Float) {
    		saturation = value;
    		shader.uTime.value[1] = saturation;
    		return saturation;
    	}
}
