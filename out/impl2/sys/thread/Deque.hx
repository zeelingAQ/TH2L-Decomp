package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Deque {
    // ---- 字段（成员表实证，3 个）----
    public var add:Dynamic;
    public var push:Dynamic;
    public var pop:Dynamic;

    public function add():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Deque.add");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Deque.new");
    }
    public function pop():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Deque.pop");
    }
    public function push():Dynamic {
        throw new haxe.Exception("TODO sys.thread.Deque.push");
    }
}
