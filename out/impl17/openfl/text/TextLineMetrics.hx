package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TextLineMetrics {

    public function new(x:Float, width:Float, height:Float, ascent:Float, descent:Float, leading:Float)
    	{
    		this.x = x;
    		this.width = width;
    		this.height = height;
    		this.ascent = ascent;
    		this.descent = descent;
    		this.leading = leading;
    	}
}
