package lime.graphics.opengl.ext;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ANGLE_instanced_arrays {
    // ---- 字段（成员表实证，3 个）----
    public var drawArraysInstancedANGLE:Dynamic;
    public var drawElementsInstancedANGLE:Dynamic;
    public var vertexAttribDivisorANGLE:Dynamic;

    public function drawArraysInstancedANGLE(mode:Int, first:Int, count:Int, primcount:Int):Void {}
    public function drawElementsInstancedANGLE(mode:Int, count:Int, type:Int, offset:Int, primcount:Int):Void {}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.ext.ANGLE_instanced_arrays.new");
    }
    public function vertexAttribDivisorANGLE(index:Int, divisor:Int):Void {}
}
