package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsBitmapFill {

    public function new(bitmapData:BitmapData = null, matrix:Matrix = null, repeat:Bool = true, smooth:Bool = false)
    	{
    		this.bitmapData = bitmapData;
    		this.matrix = matrix;
    		this.repeat = repeat;
    		this.smooth = smooth;

    		this.__graphicsDataType = BITMAP;
    		this.__graphicsFillType = BITMAP_FILL;
    	}
}
