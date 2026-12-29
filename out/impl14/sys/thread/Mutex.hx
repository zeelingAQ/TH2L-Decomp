package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Mutex {

    inline public function acquire():Void {
    		lock.acquire(true);
    	}
    inline public function new():Void {
    		lock = new RLock();
    	}
    public function release():Void {}
    }
}
