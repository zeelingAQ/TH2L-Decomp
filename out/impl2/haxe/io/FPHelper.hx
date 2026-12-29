package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FPHelper {
    // ---- 字段（成员表实证，4 个）----
    public var i32ToFloat:Dynamic;
    public var floatToI32:Dynamic;
    public var i64ToDouble:Dynamic;
    public var doubleToI64:Dynamic;

    public function doubleToI64():Dynamic {
        throw new haxe.Exception("TODO haxe.io.FPHelper.doubleToI64");
    }
    public function floatToI32():Dynamic {
        throw new haxe.Exception("TODO haxe.io.FPHelper.floatToI32");
    }
    public function i32ToFloat():Dynamic {
        throw new haxe.Exception("TODO haxe.io.FPHelper.i32ToFloat");
    }
    public function i64ToDouble():Dynamic {
        throw new haxe.Exception("TODO haxe.io.FPHelper.i64ToDouble");
    }
}
