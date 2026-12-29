package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsSolidFill {

    public function new(color:UInt = 0, alpha:Float = 1)
    	{
    		this.alpha = alpha;
    		this.color = color;
    		this.__graphicsDataType = SOLID;
    		this.__graphicsFillType = SOLID_FILL;
    	}
}
