package flxanimate.effects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAdvanced {

    inline function get_colorTransform()
    	{
    		return c_Transform;
    	}
    public function new(colorTransform:ColorTransform)
    	{
    		super();
    		this.colorTransform = colorTransform;
    	}
    function set_colorTransform(value:ColorTransform)
    	{
    		c_Transform.__copyFrom(value);
    		//c_Transform.redMultiplier = value.redMultiplier;
    		//c_Transform.greenMultiplier = value.greenMultiplier;
    		//c_Transform.blueMultiplier = value.blueMultiplier;
    		//c_Transform.alphaMultiplier = value.alphaMultiplier;

    		//c_Transform.redOffset = value.redOffset;
    		//c_Transform.greenOffset = value.greenOffset;
    		//c_Transform.blueOffset = value.blueOffset;
    		//c_Transform.alphaOffset = value.alphaOffset;
    		return value;
    	}
}
