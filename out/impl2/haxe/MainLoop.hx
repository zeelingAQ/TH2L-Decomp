package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MainLoop {
    // ---- 字段（成员表实证，5 个）----
    public var hasEvents:Dynamic;
    public var addThread:Dynamic;
    public var runInMainThread:Dynamic;
    public var sortEvents:Dynamic;
    public var tick:Dynamic;

    public function addThread():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.addThread");
    }
    public function hasEvents():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.hasEvents");
    }
    public function runInMainThread():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.runInMainThread");
    }
    public function sortEvents():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.sortEvents");
    }
    public function tick():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.tick");
    }
}
