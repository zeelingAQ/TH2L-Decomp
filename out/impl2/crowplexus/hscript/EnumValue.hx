package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EnumValue {
    // ---- 字段（成员表实证，4 个）----
    public var toString:Dynamic;
    public var getEnumName:Dynamic;
    public var getConstructorArgs:Dynamic;
    public var compare:Dynamic;

    public function compare():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.EnumValue.compare");
    }
    public function getConstructorArgs():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.EnumValue.getConstructorArgs");
    }
    public function getEnumName():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.EnumValue.getEnumName");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.EnumValue.new");
    }
    public function toString():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.EnumValue.toString");
    }
}
