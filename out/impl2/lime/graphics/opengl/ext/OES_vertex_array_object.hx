package lime.graphics.opengl.ext;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OES_vertex_array_object {
    // ---- 字段（成员表实证，4 个）----
    public var createVertexArrayOES:Dynamic;
    public var deleteVertexArrayOES:Dynamic;
    public var isVertexArrayOES:Dynamic;
    public var bindVertexArrayOES:Dynamic;

    public function bindVertexArrayOES(arrayObject:Dynamic /*WebGLVertexArrayObject*/):Void {}
    public function createVertexArrayOES():Dynamic
    	{
    		return null;
    	}
    public function deleteVertexArrayOES(arrayObject:Dynamic /*WebGLVertexArrayObject*/):Void {}
    public function isVertexArrayOES(arrayObject:Dynamic /*WebGLVertexArrayObject*/):Bool
    	{
    		return false;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.ext.OES_vertex_array_object.new");
    }
}
