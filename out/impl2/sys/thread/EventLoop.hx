package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EventLoop {
    // ---- 字段（成员表实证，5 个）----
    public var promise:Dynamic;
    public var run:Dynamic;
    public var runPromised:Dynamic;
    public var progress:Dynamic;
    public var loop:Dynamic;

    public function loop():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.loop");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.new");
    }
    public function progress():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.progress");
    }
    public function promise():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.promise");
    }
    public function run():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.run");
    }
    public function runPromised():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.runPromised");
    }
}
