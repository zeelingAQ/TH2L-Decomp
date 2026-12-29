package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsTrianglePath {

    public function new(vertices:Vector<Float> = null, indices:Vector<Int> = null, uvtData:Vector<Float> = null, culling:TriangleCulling = NONE)
    	{
    		this.vertices = vertices;
    		this.indices = indices;
    		this.uvtData = uvtData;
    		this.culling = culling;
    		__graphicsDataType = TRIANGLE_PATH;
    	}
}
