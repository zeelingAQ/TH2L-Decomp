package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MainLoop {

    public static inline function addThread(f:Void->Void):Void
    	{
    		haxe.EventLoop.addTask(f);
    	}
    public function hasEvents():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.hasEvents");
    }
    public static inline function runInMainThread(f:Void->Void):Void
    	{
    		haxe.EventLoop.main.run(f);
    	}
    public function sortEvents():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.sortEvents");
    }
    public function tick():Dynamic {
        throw new haxe.Exception("TODO haxe.MainLoop.tick");
    }
}
