package haxe.crypto;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BaseCode {
    // ---- 字段（成员表实证，3 个）----
    public var initTable:Dynamic;
    public var decodeBytes:Dynamic;
    public var decodeString:Dynamic;

    public function decodeBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.crypto.BaseCode.decodeBytes");
    }
    public function decodeString():Dynamic {
        throw new haxe.Exception("TODO haxe.crypto.BaseCode.decodeString");
    }
    public function initTable():Dynamic {
        throw new haxe.Exception("TODO haxe.crypto.BaseCode.initTable");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO haxe.crypto.BaseCode.new");
    }
}
