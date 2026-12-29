package flxanimate.effects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBrightness {
    // ---- 字段（成员表实证，1 个）----
    public var brightness:Dynamic;

    public function new(brightness:Float)
    	{
    		this.brightness = brightness;


    		super();
    	}
    override function process()
    	{
    		c_Transform.redMultiplier = c_Transform.greenMultiplier = c_Transform.blueMultiplier =  1 - Math.abs(brightness);

    		if (brightness >= 0)
    			c_Transform.redOffset = c_Transform.greenOffset = c_Transform.blueOffset = 255 * brightness;
    	}
    public function set_brightness(v:Dynamic):Dynamic {
        return brightness = v;
    }
}
