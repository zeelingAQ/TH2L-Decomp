package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ThreadPool {
    // ---- 字段（成员表实证，7 个）----
    public var queue:Dynamic;
    public var sendComplete:Dynamic;
    public var sendError:Dynamic;
    public var sendProgress:Dynamic;
    public var runWork:Dynamic;
    public var __doWork:Dynamic;
    public var __update:Dynamic;

    public function __doWork():Dynamic {
        throw new haxe.Exception("TODO lime.system.ThreadPool.__doWork");
    }
    public function __update():Dynamic {
        throw new haxe.Exception("TODO lime.system.ThreadPool.__update");
    }
    public function new(minThreads:Int = 0, maxThreads:Int = 1)
    	{
    		this.minThreads = minThreads;
    		this.maxThreads = maxThreads;

    		currentThreads = 0;

    		#if (cpp || neko)
    		__workQueued = 0;
    		__workCompleted = 0;
    		#end

    		#if (emscripten || force_synchronous)
    		__synchronous = true;
    		#end
    	}
    public function queue(state:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		// TODO: Better way to handle this?

    		if (Application.current != null && Application.current.window != null && !__synchronous)
    		{
    			__workIncoming.add(new ThreadPoolMessage(WORK, state));
    			__workQueued++;

    			if (currentThreads < maxThreads && currentThreads < (__workQueued - __workCompleted))
    			{
    				currentThreads++;
    				Thread.create(__doWork);
    			}

    			if (!Application.current.onUpdate.has(__update))
    			{
    				Application.current.onUpdate.add(__update);
    			}
    		}
    		else
    		{
    			__synchronous = true;
    			runWork(state);
    		}
    		#else
    		runWork(state);
    		#end
    	}
    public function runWork():Dynamic {
        throw new haxe.Exception("TODO lime.system.ThreadPool.runWork");
    }
    public function sendComplete(state:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		if (!__synchronous)
    		{
    			__workResult.add(new ThreadPoolMessage(COMPLETE, state));
    			return;
    		}
    		#end

    		onComplete.dispatch(state);
    	}
    public function sendError(state:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		if (!__synchronous)
    		{
    			__workResult.add(new ThreadPoolMessage(ERROR, state));
    			return;
    		}
    		#end

    		onError.dispatch(state);
    	}
    public function sendProgress(state:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		if (!__synchronous)
    		{
    			__workResult.add(new ThreadPoolMessage(PROGRESS, state));
    			return;
    		}
    		#end

    		onProgress.dispatch(state);
    	}
}
