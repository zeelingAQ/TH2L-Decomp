package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Input {
    // ---- 字段（成员表实证，10 个）----
    public var readByte:Dynamic;
    public var readBytes:Dynamic;
    public var close:Dynamic;
    public var readFullBytes:Dynamic;
    public var read:Dynamic;
    public var readLine:Dynamic;
    public var readInt16:Dynamic;
    public var readUInt16:Dynamic;
    public var readInt32:Dynamic;
    public var readString:Dynamic;

    public function close():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.close");
    }
    public function read():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.read");
    }
    public function readByte():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readByte");
    }
    public function readBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readBytes");
    }
    public function readFullBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readFullBytes");
    }
    public function readInt16():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readInt16");
    }
    public function readInt32():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readInt32");
    }
    public function readLine():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readLine");
    }
    public function readString():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readString");
    }
    public function readUInt16():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readUInt16");
    }
}
