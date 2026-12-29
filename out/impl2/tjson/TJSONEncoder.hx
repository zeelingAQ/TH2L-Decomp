package tjson;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TJSONEncoder {
    // ---- 字段（成员表实证，6 个）----
    public var doEncode:Dynamic;
    public var encodeObject:Dynamic;
    public var encodeMap:Dynamic;
    public var encodeIterable:Dynamic;
    public var cacheEncode:Dynamic;
    public var encodeValue:Dynamic;

    public function cacheEncode():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.cacheEncode");
    }
    public function doEncode():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.doEncode");
    }
    public function encodeIterable():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.encodeIterable");
    }
    public function encodeMap():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.encodeMap");
    }
    public function encodeObject():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.encodeObject");
    }
    public function encodeValue():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.encodeValue");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONEncoder.new");
    }
}
