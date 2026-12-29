package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Output {
    // ---- 字段（成员表实证，10 个）----
    public var writeByte:Dynamic;
    public var writeBytes:Dynamic;
    public var close:Dynamic;
    public var writeByte:Dynamic;
    public var writeBytes:Dynamic;
    public var close:Dynamic;
    public var write:Dynamic;
    public var writeFullBytes:Dynamic;
    public var writeInput:Dynamic;
    public var writeString:Dynamic;

    public function close():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.close");
    }
    public function write():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.write");
    }
    public function writeByte():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.writeByte");
    }
    public function writeBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.writeBytes");
    }
    public function writeFullBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.writeFullBytes");
    }
    public function writeInput():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.writeInput");
    }
    public function writeString():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Output.writeString");
    }
}
