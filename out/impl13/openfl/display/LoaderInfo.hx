package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LoaderInfo {

    @:noCompletion private function __complete():Void
    	{
    		if (!__completed)
    		{
    			var listeners = __eventMap != null ? __eventMap.get(Event.COMPLETE) : null;
    			__completeListeners = listeners != null ? [for (listener in listeners) listener] : null;

    			if (bytesLoaded < bytesTotal)
    			{
    				bytesLoaded = bytesTotal;
    			}

    			__update(bytesLoaded, bytesTotal);
    			__completed = true;

    			#if openfl_pool_events
    			var completeEvent = Event.__pool.get();
    			completeEvent.type = Event.COMPLETE;
    			#else
    			var completeEvent = new Event(Event.COMPLETE);
    			#end

    			dispatchEvent(completeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(completeEvent);
    			#end
    		}
    	}
    @:noCompletion private function __update(bytesLoaded:Int, bytesTotal:Int):Void
    	{
    		this.bytesLoaded = bytesLoaded;
    		this.bytesTotal = bytesTotal;

    		#if openfl_pool_events
    		var progressEvent = ProgressEvent.__pool.get();
    		progressEvent.type = ProgressEvent.PROGRESS;
    		progressEvent.bytesLoaded = bytesLoaded;
    		progressEvent.bytesTotal = bytesTotal;
    		#else
    		var progressEvent = new ProgressEvent(ProgressEvent.PROGRESS, false, false, bytesLoaded, bytesTotal);
    		#end

    		dispatchEvent(progressEvent);

    		#if openfl_pool_events
    		ProgressEvent.__pool.release(progressEvent);
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.LoaderInfo.boot");
    }
    @SuppressWarnings("checkstyle:FieldDocComment")
    	public static function create(loader:Loader):LoaderInfo
    	{
    		var loaderInfo = new LoaderInfo();
    		loaderInfo.uncaughtErrorEvents = new UncaughtErrorEvents();

    		if (loader != null)
    		{
    			loaderInfo.loader = loader;
    		}
    		else
    		{
    			loaderInfo.url = __rootURL;
    		}

    		return loaderInfo;
    	}
    private function new();
    	public static function getLoaderInfoByDefinition(object:Dynamic):LoaderInfo;
}
