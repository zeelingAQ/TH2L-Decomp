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
    @:noCompletion private function __setContent(content:DisplayObject, width:Int, height:Int):Void
    	{
    		this.content = content;

    		contentLoaderInfo.content = content;
    		contentLoaderInfo.width = width;
    		contentLoaderInfo.height = height;

    		if (content != null)
    		{
    			super.addChildAt(content, 0);
    		}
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
    @:noCompletion private function loader_onComplete(event:Event):Void
    	{
    		// TODO: Dispatch HTTPStatusEvent

    		var loader:URLLoader = cast event.target;

    		#if lime
    		if (contentLoaderInfo.contentType != null && contentLoaderInfo.contentType.indexOf("/json") > -1)
    		{
    			var manifest = AssetManifest.parse(loader.data, Path.directory(__path));

    			if (manifest == null)
    			{
    				__dispatchError("Cannot parse asset manifest");
    				return;
    			}

    			var library = LimeAssetLibrary.fromManifest(manifest);

    			if (library == null)
    			{
    				__dispatchError("Cannot open library");
    				return;
    			}

    			if ((library is AssetLibrary))
    			{
    				library.load().onComplete(function(_)
    				{
    					__library = cast library;
    					Assets.registerLibrary(contentLoaderInfo.url, __library);

    					if (manifest.name != null && !Assets.hasLibrary(manifest.name))
    					{
    						Assets.registerLibrary(manifest.name, __library);
    					}

    					var clip = __library.getMovieClip("");
    					__setContent(clip, Std.int(clip.width), Std.int(clip.height));

    					contentLoaderInfo.dispatchEvent(new Event(Event.COMPLETE));
    				}).onError(function(e)
    				{
    					__dispatchError(e);
    				});
    			}
    		}
    		else
    		#end
    		if (contentLoaderInfo.contentType != null
    			&& (contentLoaderInfo.contentType.indexOf("/javascript") > -1 || contentLoaderInfo.contentType.indexOf("/ecmascript") > -1))
    		{
    			__setContent(new Sprite(), 0, 0);

    			#if (js && html5)
    			// var script:ScriptElement = cast Browser.document.createElement ("script");
    			// script.innerHTML = loader.data;
    			// Browser.document.head.appendChild (script);

    			untyped #if haxe4 js.Syntax.code #else __js__ #end ("eval")("(function () {" + loader.data + "})()");
    			#end

    			contentLoaderInfo.dispatchEvent(new Event(Event.COMPLETE));
    		}
    		else
    		{
    			contentLoaderInfo.bytes = loader.data;
    			BitmapData.loadFromBytes(loader.data).onComplete(BitmapData_onLoad).onError(BitmapData_onError);
    		}
    	}
    @:noCompletion private function loader_onError(event:IOErrorEvent):Void
    	{
    		// TODO: Dispatch HTTPStatusEvent

    		event.target = contentLoaderInfo;
    		contentLoaderInfo.dispatchEvent(event);
    	}
    @:noCompletion private function loader_onProgress(event:ProgressEvent):Void
    	{
    		event.target = contentLoaderInfo;
    		contentLoaderInfo.dispatchEvent(event);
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
