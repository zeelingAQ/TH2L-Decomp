package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BackgroundWorker {
    // ---- 字段（成员表实证，7 个）----
    public var cancel:Dynamic;
    public var run:Dynamic;
    public var sendComplete:Dynamic;
    public var sendError:Dynamic;
    public var sendProgress:Dynamic;
    public var __doWork:Dynamic;
    public var __update:Dynamic;

    public function __doWork():Dynamic {
        throw new haxe.Exception("TODO lime.system.BackgroundWorker.__doWork");
    }
    public function __update():Dynamic {
        throw new haxe.Exception("TODO lime.system.BackgroundWorker.__update");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.system.BackgroundWorker.boot");
    }
    public function cancel():Void
    	{
    		canceled = true;

    		#if (cpp || neko)
    		__workerThread = null;
    		#end
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.system.BackgroundWorker.new");
    }
    public function run(message:Dynamic = null):Void
    	{
    		canceled = false;
    		completed = false;
    		__runMessage = message;

    		#if (cpp || neko)
    		__messageQueue = new Deque<Dynamic>();
    		__workerThread = Thread.create(__doWork);

    		// TODO: Better way to do this

    		if (Application.current != null)
    		{
    			Application.current.onUpdate.add(__update);
    		}
    		#else
    		__doWork();
    		#end
    	}
    public function sendComplete(message:Dynamic = null):Void
    	{
    		completed = true;

    		#if (cpp || neko)
    		__messageQueue.add(MESSAGE_COMPLETE);
    		__messageQueue.add(message);
    		#else
    		if (!canceled)
    		{
    			canceled = true;
    			onComplete.dispatch(message);
    		}
    		#end
    	}
    public function sendError(message:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		__messageQueue.add(MESSAGE_ERROR);
    		__messageQueue.add(message);
    		#else
    		if (!canceled)
    		{
    			canceled = true;
    			onError.dispatch(message);
    		}
    		#end
    	}
    public function sendProgress(message:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		__messageQueue.add(message);
    		#else
    		if (!canceled)
    		{
    			onProgress.dispatch(message);
    		}
    		#end
    	}
}
