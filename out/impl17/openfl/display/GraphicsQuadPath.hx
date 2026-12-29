package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsQuadPath {

    public function new(rects:Vector<Float> = null, indices:Vector<Int> = null, transforms:Vector<Float> = null)
    	{
    		this.rects = rects;
    		this.indices = indices;
    		this.transforms = transforms;

    		#if !flash
    		__graphicsDataType = QUAD_PATH;
    		#end
    	}
}
