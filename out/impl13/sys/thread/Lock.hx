package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Lock {

    public inline function new() {
    		semaphore = new Semaphore(0);
    	}
    public inline function release():Void {
    		semaphore.release();
    	}
    }
    public inline function wait(?timeout:Float):Bool {
    		return semaphore.acquire(true, timeout);
    	}
}
