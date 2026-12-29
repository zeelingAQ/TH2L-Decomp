package lime.app;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Promise {

    public function complete(data:T):Promise<T>
    	{
    		if (!future.isError)
    		{
    			future.isComplete = true;
    			future.value = data;

    			if (future.__completeListeners != null)
    			{
    				for (listener in future.__completeListeners)
    				{
    					listener(data);
    				}

    				future.__completeListeners = null;
    			}
    		}

    		return this;
    	}
    public function completeWith(future:Future<T>):Promise<T>
    	{
    		future.onComplete(complete);
    		future.onError(error);
    		future.onProgress(progress);

    		return this;
    	}
    public function error(msg:Dynamic):Promise<T>
    	{
    		if (!future.isComplete)
    		{
    			future.isError = true;
    			future.error = msg;

    			if (future.__errorListeners != null)
    			{
    				for (listener in future.__errorListeners)
    				{
    					listener(msg);
    				}

    				future.__errorListeners = null;
    			}
    		}

    		return this;
    	}
    public function get_isComplete():Dynamic {
        throw new haxe.Exception("TODO lime.app.Promise.get_isComplete");
    }
    public function get_isError():Dynamic {
        throw new haxe.Exception("TODO lime.app.Promise.get_isError");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.app.Promise.new");
    }
    public function progress(progress:Int, total:Int):Promise<T>
    	{
    		if (!future.isError && !future.isComplete)
    		{
    			if (future.__progressListeners != null)
    			{
    				for (listener in future.__progressListeners)
    				{
    					listener(progress, total);
    				}
    			}
    		}

    		return this;
    	}
}
