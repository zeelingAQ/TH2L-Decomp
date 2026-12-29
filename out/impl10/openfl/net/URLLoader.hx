package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class URLLoader {

    public function __dispatchResponseStatus():Dynamic {
        throw new haxe.Exception("TODO openfl.net.URLLoader.__dispatchResponseStatus");
    }
    @:noCompletion private function __dispatchStatus():Void
    	{
    		var statusEvent = new HTTPStatusEvent(HTTPStatusEvent.HTTP_STATUS, false, false, __httpRequest.responseStatus);
    		dispatchEvent(statusEvent);
    	}
    public function __prepareRequest():Dynamic {
        throw new haxe.Exception("TODO openfl.net.URLLoader.__prepareRequest");
    }
    public function close():Void
    	{
    		if (__httpRequest != null)
    		{
    			__httpRequest.cancel();
    		}
    	}
    public function httpRequest_onError():Dynamic {
        throw new haxe.Exception("TODO openfl.net.URLLoader.httpRequest_onError");
    }
    public function httpRequest_onProgress():Dynamic {
        throw new haxe.Exception("TODO openfl.net.URLLoader.httpRequest_onProgress");
    }
    public function load(request:URLRequest):Void
    	{
    		#if (lime && !macro)
    		#if openfl_pool_events
    		var openEvent = Event.__pool.get();
    		openEvent.type = Event.OPEN;
    		#else
    		var openEvent = new Event(Event.OPEN);
    		#end

    		dispatchEvent(openEvent);

    		#if openfl_pool_events
    		Event.__pool.release(openEvent);
    		#end

    		if (dataFormat == BINARY)
    		{
    			var httpRequest = new HTTPRequest<ByteArray>();
    			__prepareRequest(httpRequest, request);

    			httpRequest.load()
    				.onProgress(httpRequest_onProgress)
    				.onError(httpRequest_onError)
    				.onComplete(function(data:ByteArray):Void
    				{
    					__dispatchResponseStatus();
    					__dispatchStatus();
    					this.data = data;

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
    				});
    		}
    		else
    		{
    			var httpRequest = new HTTPRequest<String>();
    			__prepareRequest(httpRequest, request);

    			httpRequest.load()
    				.onProgress(httpRequest_onProgress)
    				.onError(httpRequest_onError)
    				.onComplete(function(data:String):Void
    				{
    					__dispatchResponseStatus();
    					__dispatchStatus();

    					if (dataFormat == VARIABLES)
    					{
    						this.data = new URLVariables(data);
    					}
    					else
    					{
    						this.data = data;
    					}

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
    				});
    		}
    		#end
    	}
    public function new(request:URLRequest = null)
    	{
    		super();

    		bytesLoaded = 0;
    		bytesTotal = 0;
    		dataFormat = URLLoaderDataFormat.TEXT;

    		if (request != null)
    		{
    			load(request);
    		}
    	}
}
