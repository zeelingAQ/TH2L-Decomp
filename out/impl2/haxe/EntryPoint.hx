package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EntryPoint {
    // ---- 字段（成员表实证，4 个）----
    public var wakeup:Dynamic;
    public var runInMainThread:Dynamic;
    public var addThread:Dynamic;
    public var run:Dynamic;

    public function addThread():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.addThread");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.boot");
    }
    public function run():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.run");
    }
    public function runInMainThread():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.runInMainThread");
    }
    public function wakeup():Dynamic {
        throw new haxe.Exception("TODO haxe.EntryPoint.wakeup");
    }
}
