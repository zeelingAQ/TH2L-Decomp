package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeStackTrace {
    // ---- 字段（成员表实证，2 个）----
    public var saveStack:Dynamic;
    public var toHaxe:Dynamic;

    public function saveStack():Dynamic {
        throw new haxe.Exception("TODO haxe.NativeStackTrace.saveStack");
    }
    public function toHaxe():Dynamic {
        throw new haxe.Exception("TODO haxe.NativeStackTrace.toHaxe");
    }
}
