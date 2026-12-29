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
    private function __update(deltaTime:Int):Void
    	{
    		if (!isMainThread())
    		{
    			return;
    		}

    		// Run single-threaded jobs.
    		var endTime:Float = timestamp();
    		if (__totalWorkPriority > 0)
    		{
    			// Lime may be run without a window.
    			var frameRate:Float = 60;
    			if (Application.current.window != null)
    			{
    				frameRate = Application.current.window.frameRate;
    			}

    			// `workLoad / frameRate` is the total time that pools may use per frame.
    			// `workPriority / __totalWorkPriority` is this pool's fraction of that total.
    			// Multiply together to get how much time this pool can spend.
    			endTime += workLoad * workPriority / (frameRate * __totalWorkPriority);
    		}

    		var jobStartTime:Float;
    		while (__singleThreadedJobs.length > 0 && (jobStartTime = timestamp()) < endTime)
    		{
    			activeJob = __singleThreadedJobs.first();

    			if (!activeJob.started)
    			{
    				activeJob.startTime = jobStartTime;
    				onRun.dispatch(activeJob.state);
    			}

    			__jobComplete.value = false;
    			workIterations.value = 0;

    			try
    			{
    				do
    				{
    					workIterations.value = workIterations.value + 1;
    					activeJob.doWork.dispatch(activeJob.state, this);
    				}
    				while (!__jobComplete.value && timestamp() < endTime);
    			}
    			catch (e:#if (haxe_ver >= 4.1) Exception #else Dynamic #end)
    			{
    				__jobComplete.value = true;
    				__dispatchJobOutput({event: UNCAUGHT_ERROR, message: e, jobID: activeJob.id});
    			}

    			var jobEndTime:Float = timestamp();

    			activeJob.duration += jobEndTime - jobStartTime;

    			activeJob = null;

    			if (__jobComplete.value)
    			{
    				__singleThreadedJobs.shift();
    				__singleThreadedJobRunning = __singleThreadedJobs.length > 0;
    			}
    		}

    		#if (lime_threads && !lime_threads_deque)
    		__runMultiThreadedJobs();
    		#end

    		// Process events.
    		var threadEvent:ThreadEvent;
    		while ((threadEvent = __jobOutput.pop(false)) != null)
    		{
    			__dispatchJobOutput(threadEvent);
    		}

    		if (activeJobs #if lime_threads + __queuedExitEvents #if lime_threads_deque + __queuedWorkEvents #end #end
    			<= 0)
    		{
    			Application.current.onUpdate.remove(__update);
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
