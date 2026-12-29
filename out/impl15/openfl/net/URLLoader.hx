package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class URLLoader {

    @:noCompletion private function __dispatchResponseStatus():Void
    	{
    		var responseStatusEvent = new HTTPStatusEvent(HTTPStatusEvent.HTTP_RESPONSE_STATUS, false, false, __httpRequest.responseStatus);
    		responseStatusEvent.responseURL = __httpRequest.uri;

    		var headers = new Array<URLRequestHeader>();
    		#if (lime && !display && !macro && !doc_gen)
    		if (__httpRequest.enableResponseHeaders && __httpRequest.responseHeaders != null)
    		{
    			for (header in __httpRequest.responseHeaders)
    			{
    				headers.push(new URLRequestHeader(header.name, header.value));
    			}
    		}
    		#end
    		responseStatusEvent.responseHeaders = headers;
    		dispatchEvent(responseStatusEvent);
    	}
    @:noCompletion private function __dispatchStatus():Void
    	{
    		var statusEvent = new HTTPStatusEvent(HTTPStatusEvent.HTTP_STATUS, false, false, __httpRequest.responseStatus);
    		dispatchEvent(statusEvent);
    	}
    @:noCompletion private function __prepareRequest(httpRequest:#if (!lime || display || macro || doc_gen) Dynamic #else _IHTTPRequest #end,
    			request:URLRequest):Void
    	{
    		#if lime
    		__httpRequest = httpRequest;
    		__httpRequest.uri = request.url;
    		__httpRequest.method = request.method;

    		if (request.data != null)
    		{
    			if (Type.typeof(request.data) == Type.ValueType.TObject)
    			{
    				var fields = Reflect.fields(request.data);

    				for (field in fields)
    				{
    					__httpRequest.formData.set(field, Reflect.field(request.data, field));
    				}
    			}
    			else if ((request.data is Bytes))
    			{
    				__httpRequest.data = request.data;
    			}
    			else
    			{
    				__httpRequest.data = Bytes.ofString(Std.string(request.data));
    			}
    		}

    		__httpRequest.contentType = request.contentType;

    		if (request.requestHeaders != null)
    		{
    			for (header in request.requestHeaders)
    			{
    				__httpRequest.headers.push(new HTTPRequestHeader(header.name, header.value));
    			}
    		}

    		__httpRequest.followRedirects = request.followRedirects;
    		__httpRequest.timeout = Std.int(request.idleTimeout);
    		#if (lime >= "8.0.0")
    		__httpRequest.manageCookies = request.manageCookies;
    		#end
    		__httpRequest.withCredentials = request.withCredentials;

    		// TODO: Better user agent?
    		var userAgent = request.userAgent;
    		if (userAgent == null) userAgent = "Mozilla/5.0 (Windows; U; en) AppleWebKit/420+ (KHTML, like Gecko) OpenFL/1.0";

    		__httpRequest.userAgent = request.userAgent;
    		__httpRequest.enableResponseHeaders = true;
    		#end
    	}
    public function close():Void
    	{
    		if (__httpRequest != null)
    		{
    			__httpRequest.cancel();
    		}
    	}
    @:noCompletion private function httpRequest_onError(error:Dynamic):Void
    	{
    		__dispatchResponseStatus();
    		__dispatchStatus();

    		#if (lime && !doc_gen)
    		// some targets won't allow us to cast to HTTPRequest<Dynamic>
    		if (#if (haxe_ver >= 4.2) Std.isOfType #else Std.is #end (__httpRequest, _HTTPRequest_Bytes))
    		{
    			var bytesRequest:_HTTPRequest_Bytes<Bytes> = cast __httpRequest;
    			data = bytesRequest.responseData;
    		}
    		else if (#if (haxe_ver >= 4.2) Std.isOfType #else Std.is #end (__httpRequest, _HTTPRequest_String))
    		{
    			var stringRequest:_HTTPRequest_String<String> = cast __httpRequest;
    			data = stringRequest.responseData;
    		}
    		#end
    		#if !hl
    		// can't compare a string against an integer in HashLink
    		if (error == 403)
    		{
    			var event = new SecurityErrorEvent(SecurityErrorEvent.SECURITY_ERROR);
    			event.text = Std.string(error);
    			dispatchEvent(event);
    		}
    		else
    		#end
    		{
    			var event = new IOErrorEvent(IOErrorEvent.IO_ERROR);
    			event.text = Std.string(error);
    			dispatchEvent(event);
    		}
    	}
    @:noCompletion private function httpRequest_onProgress(bytesLoaded:Int, bytesTotal:Int):Void
    	{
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
