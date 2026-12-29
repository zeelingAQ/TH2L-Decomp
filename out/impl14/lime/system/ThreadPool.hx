package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ThreadPool {

    @:noCompletion private function __doWork():Void
    	{
    		while (true)
    		{
    			var message = __workIncoming.pop(true);

    			if (message.type == WORK)
    			{
    				runWork(message.state);
    			}
    			else if (message.type == EXIT)
    			{
    				break;
    			}
    		}
    	}
    @:noCompletion private function __update(deltaTime:Int):Void
    	{
    		if (__workQueued > __workCompleted)
    		{
    			var message = __workResult.pop(false);

    			while (message != null)
    			{
    				switch (message.type)
    				{
    					case WORK:
    						onRun.dispatch(message.state);

    					case PROGRESS:
    						onProgress.dispatch(message.state);

    					case COMPLETE, ERROR:
    						__workCompleted++;

    						if ((currentThreads > (__workQueued - __workCompleted) && currentThreads > minThreads)
    							|| currentThreads > maxThreads)
    						{
    							currentThreads--;
    							__workIncoming.add(new ThreadPoolMessage(EXIT, null));
    						}

    						if (message.type == COMPLETE)
    						{
    							onComplete.dispatch(message.state);
    						}
    						else
    						{
    							onError.dispatch(message.state);
    						}

    					default:
    				}

    				message = __workResult.pop(false);
    			}
    		}
    		else
    		{
    			// TODO: Add sleep if keeping minThreads running with no work?

    			if (currentThreads == 0 && minThreads <= 0 && Application.current != null)
    			{
    				Application.current.onUpdate.remove(__update);
    			}
    		}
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
    @:noCompletion private function runWork(state:Dynamic = null):Void
    	{
    		#if (cpp || neko)
    		if (!__synchronous)
    		{
    			__workResult.add(new ThreadPoolMessage(WORK, state));
    			doWork.dispatch(state);
    			return;
    		}
    		#end

    		onRun.dispatch(state);
    		doWork.dispatch(state);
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
