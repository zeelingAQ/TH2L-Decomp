package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Loader {

    @:noCompletion private function __dispatchError(error:Dynamic):Void
    	{
    		if (#if (haxe_ver >= 4.2) Std.isOfType #else Std.is #end (error, Event))
    		{
    			contentLoaderInfo.dispatchEvent(cast error);
    		}
    		else
    		{
    			var event = new IOErrorEvent(IOErrorEvent.IO_ERROR);
    			event.text = Std.string(error);
    			contentLoaderInfo.dispatchEvent(event);
    		}
    	}
    public function __setContent():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Loader.__setContent");
    }
    public function addChild(child:DisplayObject):DisplayObject
    	{
    		throw new Error("Error #2069: The Loader class does not implement this method.", 2069);
    		return null;
    	}
    public function addChildAt(child:DisplayObject, index:Int):DisplayObject
    	{
    		throw new Error("Error #2069: The Loader class does not implement this method.", 2069);
    		return null;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Loader.boot");
    }
    public function close():Void
    	{
    		openfl.utils._internal.Lib.notImplemented();
    	}
    public function load(request:URLRequest, context:LoaderContext = null):Void
    	{
    		unload();

    		var openEvent:Event = new Event(Event.OPEN);
    		contentLoaderInfo.dispatchEvent(openEvent);

    		contentLoaderInfo.loaderURL = Lib.current.loaderInfo.url;
    		contentLoaderInfo.url = request.url;
    		__unloaded = false;

    		if (request.contentType == null || request.contentType == "")
    		{
    			var extension = "";
    			var path = request.url;

    			var queryIndex = path.indexOf("?");
    			if (queryIndex > -1)
    			{
    				path = path.substring(0, queryIndex);
    			}

    			while (StringTools.endsWith(path, "/"))
    			{
    				path = path.substring(0, path.length - 1);
    			}

    			if (StringTools.endsWith(path, ".bundle"))
    			{
    				path += "/library.json";

    				if (queryIndex > -1)
    				{
    					request.url = path + request.url.substring(queryIndex);
    				}
    				else
    				{
    					request.url = path;
    				}
    			}

    			var extIndex = path.lastIndexOf(".");
    			if (extIndex > -1)
    			{
    				extension = path.substring(extIndex + 1);
    			}

    			contentLoaderInfo.contentType = switch (extension)
    			{
    				case "json": "application/json";
    				case "swf": "application/x-shockwave-flash";
    				case "jpg", "jpeg": "image/jpeg";
    				case "png": "image/png";
    				case "gif": "image/gif";
    				case "js": "application/javascript";
    				default:
    					"application/x-www-form-urlencoded"; /*throw "Unrecognized file " + request.url;*/
    			}
    		}
    		else
    		{
    			contentLoaderInfo.contentType = request.contentType;
    		}

    		var future:Future<DisplayObject> = null;
    		var i = __registeredLoaders.length;
    		var loader:IDisplayObjectLoader = null;

    		while (i > 0)
    		{
    			i--;
    			loader = __registeredLoaders[i];
    			future = loader.load(request, context, contentLoaderInfo);
    			if (future != null) break;
    		}

    		if (future != null)
    		{
    			future.onComplete(Loader_onComplete);
    			future.onProgress(Loader_onProgress);
    			future.onError(Loader_onError);
    		}
    		else
    		{
    			__dispatchError("No DisplayObject loader found");
    		}
    	}
    public function loadBytes(buffer:ByteArray, context:LoaderContext = null):Void
    	{
    		var future:Future<DisplayObject> = null;
    		var i = __registeredLoaders.length;
    		var loader:IDisplayObjectLoader = null;

    		while (i > 0)
    		{
    			i--;
    			loader = __registeredLoaders[i];
    			future = loader.loadBytes(buffer, context, contentLoaderInfo);
    			if (future != null) break;
    		}

    		if (future != null)
    		{
    			future.onComplete(Loader_onComplete);
    			future.onProgress(Loader_onProgress);
    			future.onError(Loader_onError);
    		}
    		else
    		{
    			__dispatchError("No DisplayObject loader found");
    		}
    	}
    public function loader_onComplete():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Loader.loader_onComplete");
    }
    public function loader_onError():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Loader.loader_onError");
    }
    public function loader_onProgress():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Loader.loader_onProgress");
    }
    public function new()
    	{
    		super();

    		// Perhaps there should be a LOADER drawable type to make this clearer.
    		__drawableType = SPRITE;
    		contentLoaderInfo = LoaderInfo.create(this);
    		uncaughtErrorEvents = contentLoaderInfo.uncaughtErrorEvents;
    		__unloaded = true;
    	}
    public function removeChild(child:DisplayObject):DisplayObject
    	{
    		// TODO: Allow `displayObjectContainer.addChild(loader.content)` without
    		// the following work-around
    		if (child == content)
    		{
    			return __removeChild(content);
    		}
    		else
    		{
    			throw new Error("Error #2069: The Loader class does not implement this method.", 2069);
    			return null;
    		}
    	}
    public function removeChildAt(index:Int):DisplayObject
    	{
    		throw new Error("Error #2069: The Loader class does not implement this method.", 2069);
    		return null;
    	}
    public function setChildIndex(child:DisplayObject, index:Int):Void
    	{
    		throw new Error("Error #2069: The Loader class does not implement this method.", 2069);
    	}
    public function unload():Void
    	{
    		if (!__unloaded)
    		{
    			if (content != null && content.parent == this)
    			{
    				__removeChild(content);
    			}

    			if (__library != null)
    			{
    				Assets.unloadLibrary(contentLoaderInfo.url);
    				__library = null;
    			}

    			if (content != null && content.__loaderInfo == contentLoaderInfo)
    			{
    				content.__loaderInfo = null;
    			}

    			content = null;
    			contentLoaderInfo.url = null;
    			contentLoaderInfo.contentType = null;
    			contentLoaderInfo.content = null;
    			contentLoaderInfo.bytesLoaded = 0;
    			contentLoaderInfo.bytesTotal = 0;
    			contentLoaderInfo.width = 0;
    			contentLoaderInfo.height = 0;
    			__unloaded = true;

    			#if openfl_pool_events
    			var unloadEvent = Event.__pool.get();
    			unloadEvent.type = Event.UNLOAD;
    			#else
    			var unloadEvent = new Event(Event.UNLOAD);
    			#end

    			contentLoaderInfo.dispatchEvent(unloadEvent);

    			#if openfl_pool_events
    			Event.__pool.release(unloadEvent);
    			#end
    		}
    	}
    public function unloadAndStop(gc:Bool = true):Void
    	{
    		if (content != null)
    		{
    			content.__stopAllMovieClips();
    		}

    		for (i in 0...__children.length)
    		{
    			__children[i].__stopAllMovieClips();
    		}

    		unload();

    		if (gc)
    		{
    			#if cpp
    			cpp.vm.Gc.run(false);
    			#elseif neko
    			neko.vm.Gc.run(false);
    			#end
    		}
    	}
}
