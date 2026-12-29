package lime.app;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Future {
    // ---- 字段（成员表实证，9 个）----
    public var onComplete:Dynamic;
    public var onError:Dynamic;
    public var onProgress:Dynamic;
    public var ready:Dynamic;
    public var result:Dynamic;
    public var then:Dynamic;
    public var ofEvents:Dynamic;
    public var withError:Dynamic;
    public var withValue:Dynamic;

    public function new(work:Void->T = null, async:Bool = false)
    	{
    		if (work != null)
    		{
    			if (async)
    			{
    				var promise = new Promise<T>();
    				promise.future = this;

    				FutureWork.queue({promise: promise, work: work});
    			}
    			else
    			{
    				try
    				{
    					value = work();
    					isComplete = true;
    				}
    				catch (e:Dynamic)
    				{
    					error = e;
    					isError = true;
    				}
    			}
    		}
    	}
    public function ofEvents():Dynamic {
        throw new haxe.Exception("TODO lime.app.Future.ofEvents");
    }
    public function onComplete(listener:T->Void):Future<T>
    	{
    		if (listener != null)
    		{
    			if (isComplete)
    			{
    				listener(value);
    			}
    			else if (!isError)
    			{
    				if (__completeListeners == null)
    				{
    					__completeListeners = new Array();
    				}

    				__completeListeners.push(listener);
    			}
    		}

    		return this;
    	}
    public function onError(listener:Dynamic->Void):Future<T>
    	{
    		if (listener != null)
    		{
    			if (isError)
    			{
    				listener(error);
    			}
    			else if (!isComplete)
    			{
    				if (__errorListeners == null)
    				{
    					__errorListeners = new Array();
    				}

    				__errorListeners.push(listener);
    			}
    		}

    		return this;
    	}
    public function onProgress(listener:Int->Int->Void):Future<T>
    	{
    		if (listener != null)
    		{
    			if (__progressListeners == null)
    			{
    				__progressListeners = new Array();
    			}

    			__progressListeners.push(listener);
    		}

    		return this;
    	}
    public function ready(waitTime:Int = -1):Future<T>
    	{
    		#if js
    		if (isComplete || isError)
    		{
    			return this;
    		}
    		else
    		{
    			Log.warn("Cannot block thread in JavaScript");
    			return this;
    		}
    		#else
    		if (isComplete || isError)
    		{
    			return this;
    		}
    		else
    		{
    			var time = System.getTimer();
    			var end = time + waitTime;

    			while (!isComplete && !isError && time <= end)
    			{
    				#if sys
    				Sys.sleep(0.01);
    				#end

    				time = System.getTimer();
    			}

    			return this;
    		}
    		#end
    	}
    public function result(waitTime:Int = -1):Null<T>
    	{
    		ready(waitTime);

    		if (isComplete)
    		{
    			return value;
    		}
    		else
    		{
    			return null;
    		}
    	}
    public function then():Dynamic {
        throw new haxe.Exception("TODO lime.app.Future.then");
    }
    public static function withError(error:Dynamic):Future<Dynamic>
    	{
    		var future = new Future<Dynamic>();
    		future.isError = true;
    		future.error = error;
    		return future;
    	}
    public function withValue():Dynamic {
        throw new haxe.Exception("TODO lime.app.Future.withValue");
    }
}
