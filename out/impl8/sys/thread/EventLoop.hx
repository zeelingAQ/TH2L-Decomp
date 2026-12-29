package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EventLoop {

    public function loop() {
    		checkThread();
    		while (true) {
    			if (hasEvents(true)) {
    				var time = getNextTick();
    				// disable wait if we have our native loop alive
    				if( nativeLoop != null && time > 0 && nativeLoop.isAlive() )
    					time = -1;
    				if( time > 0 ) {
    					wait(time);
    					continue;
    				}
    				loopOnce(false);
    			} else if (promiseCount > 0 || hasRunningThreadTasks()) {
    				#if target.threaded
    				// wait till we get notified
    				lockTime.wait();
    				#else
    				// ?
    				#end
    			} else {
    				break;
    			}
    		}
    	}
    public function new() {
    		#if target.threaded
    		mutex = new sys.thread.Mutex();
    		lockTime = new sys.thread.Lock();
    		numPendingThreadTasks = new AtomicInt(0);
    		#end
    	}
    public function progress():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.progress");
    }
    public function promise() {
    		lock();
    		promiseCount++;
    		unlock();
    	}
    public function run( callb : Void -> Void, priority = 0 ) : Event {
    		var e : Event = new Event(this,priority);
    		e.start(function() { e.stop(); callb(); });
    		return e;
    	}
    public function runPromised():Dynamic {
        throw new haxe.Exception("TODO sys.thread.EventLoop.runPromised");
    }
}
