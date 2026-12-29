package sys.thread;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Deque {

    public function add(i:T) {
    		lock.acquire();
    		deque.append(i);
    		lock.notify();
    		lock.release();
    	}
    public function new() {
    		deque = new NativeDeque<T>();
    		lock = new Condition();
    	}
    public function pop(block:Bool):Null<T> {
    		var ret = null;
    		lock.acquire();
    		if (block) {
    			lock.wait_for(() -> deque.bool());
    			ret = deque.popleft();
    		} else if (deque.bool()) {
    			ret = deque.popleft();
    		}
    		lock.release();
    		return ret;
    	}
    }
    public function push(i:T) {
    		lock.acquire();
    		deque.appendleft(i);
    		lock.notify();
    		lock.release();
    	}
}
