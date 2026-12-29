package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Mutex {
    // ---- 字段（成员表实证，2 个）----
    public var acquire:Dynamic;
    public var release:Dynamic;

    public function acquire():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Mutex.acquire");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Mutex.new");
    }
    public function release():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Mutex.release");
    }
}
