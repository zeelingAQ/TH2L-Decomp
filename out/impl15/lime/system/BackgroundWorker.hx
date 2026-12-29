package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BackgroundWorker {

    @:noCompletion private function __doWork():Void
    	{
    		doWork.dispatch(__runMessage);

    		// #if (cpp || neko)
    		//
    		// __messageQueue.add (MESSAGE_COMPLETE);
    		//
    		// #else
    		//
    		// if (!canceled) {
    		//
    		// canceled = true;
    		// onComplete.dispatch (null);
    		//
    		// }
    		//
    		// #end
    	}
    @:noCompletion private function __update(deltaTime:Int):Void
    	{
    		#if (cpp || neko || (haxe4 && hl))
    		var message = __messageQueue.pop(false);

    		if (message != null)
    		{
    			if (message == MESSAGE_ERROR)
    			{
    				Application.current.onUpdate.remove(__update);

    				if (!canceled)
    				{
    					canceled = true;
    					onError.dispatch(__messageQueue.pop(false));
    				}
    			}
    			else if (message == MESSAGE_COMPLETE)
    			{
    				Application.current.onUpdate.remove(__update);

    				if (!canceled)
    				{
    					canceled = true;
    					onComplete.dispatch(__messageQueue.pop(false));
    				}
    			}
    			else
    			{
    				if (!canceled)
    				{
    					onProgress.dispatch(message);
    				}
    			}
    		}
    		#end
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
    public function new() {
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
