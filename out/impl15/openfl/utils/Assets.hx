package openfl.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Assets {

    public static function addEventListener(type:String, listener:Dynamic, useCapture:Bool = false, priority:Int = 0, useWeakReference:Bool = false):Void
    	{
    		#if lime
    		if (!LimeAssets.onChange.has(LimeAssets_onChange))
    		{
    			LimeAssets.onChange.add(LimeAssets_onChange);
    		}
    		#end

    		dispatcher.addEventListener(type, listener, useCapture, priority, useWeakReference);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.boot");
    }
    public static function dispatchEvent(event:Event):Bool
    	{
    		return dispatcher.dispatchEvent(event);
    	}
    public static function exists(id:String, type:AssetType = null):Bool
    	{
    		#if (tools && !display)
    		if (type == null)
    		{
    			type = BINARY;
    		}

    		var symbol = new LibrarySymbol(id);

    		if (symbol.library != null)
    		{
    			return symbol.exists(type);
    		}
    		#end

    		return false;
    	}
    public static function getBitmapData(id:String, useCache:Bool = true):BitmapData
    	{
    		#if (lime && tools && !display)
    		if (useCache && cache.enabled && cache.hasBitmapData(id))
    		{
    			var bitmapData = cache.getBitmapData(id);

    			if (isValidBitmapData(bitmapData))
    			{
    				return bitmapData;
    			}
    		}

    		var image = LimeAssets.getImage(id, false);

    		if (image != null)
    		{
    			#if flash
    			var bitmapData = image.src;
    			#else
    			var bitmapData = BitmapData.fromImage(image);
    			bitmapData.__asset = true;
    			#end

    			if (useCache && cache.enabled)
    			{
    				cache.setBitmapData(id, bitmapData);
    			}

    			return bitmapData;
    		}
    		#end

    		return null;
    	}
    public static function getBytes(id:String):Bytes
    	{
    		return cast getAsset(id, BINARY, false);
    	}
    public static function getFont(id:String, useCache:Bool = true):Font
    	{
    		return getAsset(id, FONT, useCache);
    	}
    public static function getLibrary(name:String):AssetLibrary
    	{
    		if (name == null || name == "")
    		{
    			name = "default";
    		}

    		return libraries.get(name);
    	}
    public static function getMovieClip(id:String):MovieClip
    	{
    		#if (lime && tools && !display)
    		var libraryName = id.substring(0, id.indexOf(":"));
    		var symbolName = id.substr(id.indexOf(":") + 1);
    		var limeLibrary = getLibrary(libraryName);

    		if (limeLibrary != null)
    		{
    			if ((limeLibrary is AssetLibrary))
    			{
    				var library:AssetLibrary = cast limeLibrary;

    				if (library.exists(symbolName, cast AssetType.MOVIE_CLIP))
    				{
    					if (library.isLocal(symbolName, cast AssetType.MOVIE_CLIP))
    					{
    						return library.getMovieClip(symbolName);
    					}
    					else
    					{
    						Log.error("MovieClip asset \"" + id + "\" exists, but only asynchronously");
    						return null;
    					}
    				}
    			}

    			Log.error("There is no MovieClip asset with an ID of \"" + id + "\"");
    		}
    		else
    		{
    			Log.error("There is no asset library named \"" + libraryName + "\"");
    		}
    		#end

    		return null;
    	}
    public static function getMusic(id:String, useCache:Bool = true):Sound
    	{
    		#if (lime_vorbis && lime > "7.9.0")
    		var path = getPath(id);
    		var vorbisFile = VorbisFile.fromFile(path);
    		if (vorbisFile != null)
    		{
    			var buffer = AudioBuffer.fromVorbisFile(vorbisFile);
    			return Sound.fromAudioBuffer(buffer);
    		}
    		else
    		{
    			// TODO: Streaming sound
    			return getSound(id, useCache);
    		}
    		#else
    		// TODO: Streaming sound
    		return getSound(id, useCache);
    		#end
    	}
    public static function getPath(id:String):String
    	{
    		#if (tools && !display)
    		var symbol = new LibrarySymbol(id);

    		if (symbol.library != null)
    		{
    			if (symbol.exists())
    			{
    				return symbol.library.getPath(symbol.symbolName);
    			}
    			else
    			{
    				Log.error("There is no asset with an ID of \"" + id + "\"");
    			}
    		}
    		else
    		{
    			Log.error(__libraryNotFound(symbol.libraryName));
    		}
    		#end

    		return null;
    	}
    public static function getSound(id:String, useCache:Bool = true):Sound
    	{
    		#if (lime && tools && !display)
    		if (useCache && cache.enabled && cache.hasSound(id))
    		{
    			var sound = cache.getSound(id);

    			if (isValidSound(sound))
    			{
    				return sound;
    			}
    		}

    		var buffer = LimeAssets.getAudioBuffer(id, false);

    		if (buffer != null)
    		{
    			#if flash
    			var sound = buffer.src;
    			#else
    			var sound = Sound.fromAudioBuffer(buffer);
    			#end

    			if (useCache && cache.enabled)
    			{
    				cache.setSound(id, sound);
    			}

    			return sound;
    		}
    		#end

    		return null;
    	}
    public static function getText(id:String):String
    	{
    		return getAsset(id, TEXT, false);
    	}
    public static function hasEventListener(type:String):Bool
    	{
    		return dispatcher.hasEventListener(type);
    	}
    public static function hasLibrary(name:String):Bool
    	{
    		if (name == null || name == "")
    		{
    			name = "default";
    		}

    		return libraries.exists(name);
    	}
    public static function initBinding(className:String, instance:Dynamic = null):Void
    	{
    		if (libraryBindings.exists(className))
    		{
    			var library = libraryBindings.get(className);
    			#if !flash
    			if (instance == null)
    			{
    				Sprite.__constructor = function(instance:Sprite)
    				{
    					instance.__bind(library, className);
    				}
    			}
    			else
    			{
    				Sprite.__constructor = null;
    				instance.__bind(library, className);
    			}
    			#else
    			// TODO: Consolidate behavior
    			library.bind(className);
    			#end
    		}
    		else
    		{
    			Log.warn("No asset is registered as \"" + className + "\"");
    		}
    	}
    public static function isLocal(id:String, type:AssetType = null, useCache:Bool = true):Bool
    	{
    		#if (tools && !display)
    		if (useCache && cache.enabled)
    		{
    			if (cache.exists(id, type)) return true;
    		}

    		var symbol = new LibrarySymbol(id);
    		return symbol.library != null && symbol.isLocal(type);
    		#else
    		return false;
    		#end
    	}
    @:analyzer(ignore) private static function isValidBitmapData(bitmapData:BitmapData):Bool
    	{
    		#if (lime && tools && !display)
    		#if flash
    		try
    		{
    			bitmapData.width;
    			return true;
    		}
    		catch (e:Dynamic)
    		{
    			return false;
    		}
    		#else
    		return (bitmapData != null && #if !lime_hybrid bitmapData.image != null #else bitmapData.__handle != null #end);
    		#end
    		#else
    		return true;
    		#end
    	}
    @:noCompletion private static function isValidSound(sound:Sound):Bool
    	{
    		#if ((tools && !display) && (cpp || neko || nodejs))
    		return true;
    		// return (sound.__handle != null && sound.__handle != 0);
    		#else
    		return true;
    		#end
    	}
    public static function list(type:AssetType = null):Array<String>
    	{
    		var items = [];

    		for (library in libraries)
    		{
    			var libraryItems = library.list(type);

    			if (libraryItems != null)
    			{
    				items = items.concat(libraryItems);
    			}
    		}

    		return items;
    	}
    public static function loadBitmapData(id:String, useCache:Null<Bool> = true):Future<BitmapData>
    	{
    		if (useCache == null) useCache = true;

    		#if (lime && tools && !display)
    		var promise = new Promise<BitmapData>();

    		if (useCache && cache.enabled && cache.hasBitmapData(id))
    		{
    			var bitmapData = cache.getBitmapData(id);

    			if (isValidBitmapData(bitmapData))
    			{
    				promise.complete(bitmapData);
    				return promise.future;
    			}
    		}

    		LimeAssets.loadImage(id, false).onComplete(function(image)
    		{
    			if (image != null)
    			{
    				#if flash
    				var bitmapData = image.src;
    				#else
    				var bitmapData = BitmapData.fromImage(image);
    				bitmapData.__asset = true;
    				#end

    				if (useCache && cache.enabled)
    				{
    					cache.setBitmapData(id, bitmapData);
    				}

    				promise.complete(bitmapData);
    			}
    			else
    			{
    				promise.error("[Assets] Could not load Image \"" + id + "\"");
    			}
    		}).onError(promise.error).onProgress(promise.progress);

    		return promise.future;
    		#else
    		return Future.withValue(getBitmapData(id, useCache));
    		#end
    	}
    public static function loadBytes(id:String):Future<Bytes>
    	{
    		return cast loadAsset(id, BINARY, false);
    	}
    public static function loadFont(id:String, useCache:Bool = true):Future<Font>
    	{
    		return cast loadAsset(id, FONT, useCache);
    	}
    public static function loadLibrary(id:String):Future<AssetLibrary>
    	{
    		var promise = new Promise<AssetLibrary>();

    		#if (tools && !display && !macro)
    		var library = getLibrary(id);

    		if (library != null)
    		{
    			return library.load();
    		}

    		var path = id;
    		var rootPath = null;

    		if (bundlePaths.exists(id))
    		{
    			AssetBundle.loadFromFile(bundlePaths.get(id)).onComplete(function(bundle)
    			{
    				if (bundle == null)
    				{
    					promise.error("Cannot load bundle for library \"" + id + "\"");
    					return;
    				}

    				var library = AssetLibrary.fromBundle(bundle);

    				if (library == null)
    				{
    					promise.error("Cannot open library \"" + id + "\"");
    				}
    				else
    				{
    					libraries.set(id, library);
    					library.onChange.add(onChange.dispatch);
    					promise.completeWith(library.load());
    				}
    			}).onError(function(_)
    			{
    					promise.error("There is no asset library with an ID of \"" + id + "\"");
    			});
    		}
    		else
    		{
    			if (libraryPaths.exists(id))
    			{
    				path = libraryPaths[id];
    				rootPath = Path.directory(path);
    			}
    			else
    			{
    				if (StringTools.endsWith(path, ".bundle"))
    				{
    					rootPath = path;
    					path += "/library.json";
    				}
    				else
    				{
    					rootPath = Path.directory(path);
    				}
    				path = __cacheBreak(path);
    			}

    			AssetManifest.loadFromFile(path, rootPath).onComplete(function(manifest)
    			{
    				if (manifest == null)
    				{
    					promise.error("Cannot parse asset manifest for library \"" + id + "\"");
    					return;
    				}

    				var library = AssetLibrary.fromManifest(manifest);

    				if (library == null)
    				{
    					promise.error("Cannot open library \"" + id + "\"");
    				}
    				else
    				{
    					libraries.set(id, library);
    					library.onChange.add(onChange.dispatch);
    					promise.completeWith(library.load());
    				}
    			}).onError(function(_)
    			{
    					promise.error("There is no asset library with an ID of \"" + id + "\"");
    			});
    		}
    		#end

    		return promise.future;
    	}
    public static function loadMovieClip(id:String):Future<MovieClip>
    	{
    		#if (lime && tools && !display)
    		var promise = new Promise<MovieClip>();

    		var libraryName = id.substring(0, id.indexOf(":"));
    		var symbolName = id.substr(id.indexOf(":") + 1);
    		var limeLibrary = getLibrary(libraryName);

    		if (limeLibrary != null)
    		{
    			if ((limeLibrary is AssetLibrary))
    			{
    				var library:AssetLibrary = cast limeLibrary;

    				if (library.exists(symbolName, cast AssetType.MOVIE_CLIP))
    				{
    					promise.completeWith(library.loadMovieClip(symbolName));
    					return promise.future;
    				}
    			}

    			promise.error("[Assets] There is no MovieClip asset with an ID of \"" + id + "\"");
    		}
    		else
    		{
    			promise.error("[Assets] There is no asset library named \"" + libraryName + "\"");
    		}

    		return promise.future;
    		#else
    		return Future.withValue(getMovieClip(id));
    		#end
    	}
    public static function loadMusic(id:String, useCache:Null<Bool> = true):Future<Sound>
    	{
    		if (useCache == null) useCache = true;

    		#if lime
    		#if !html5
    		var promise = new Promise<Sound>();

    		LimeAssets.loadAudioBuffer(id, useCache)
    			.onComplete(function(buffer)
    			{
    				if (buffer != null)
    				{
    					#if flash
    					var sound = buffer.src;
    					#else
    					var sound = Sound.fromAudioBuffer(buffer);
    					#end

    					if (useCache && cache.enabled)
    					{
    						cache.setSound(id, sound);
    					}

    					promise.complete(sound);
    				}
    				else
    				{
    					promise.error("[Assets] Could not load Sound \"" + id + "\"");
    				}
    			})
    			.onError(promise.error)
    			.onProgress(promise.progress);
    		return promise.future;
    		#else
    		var future = new Future<Sound>(function() return getMusic(id, useCache));
    		return future;
    		#end
    		#else
    		return Future.withValue(getMusic(id, useCache));
    		#end
    	}
    public static function loadSound(id:String, useCache:Null<Bool> = true):Future<Sound>
    	{
    		if (useCache == null) useCache = true;

    		#if lime
    		var promise = new Promise<Sound>();

    		LimeAssets.loadAudioBuffer(id, useCache)
    			.onComplete(function(buffer)
    			{
    				if (buffer != null)
    				{
    					#if flash
    					var sound = buffer.src;
    					#else
    					var sound = Sound.fromAudioBuffer(buffer);
    					#end

    					if (useCache && cache.enabled)
    					{
    						cache.setSound(id, sound);
    					}

    					promise.complete(sound);
    				}
    				else
    				{
    					promise.error("[Assets] Could not load Sound \"" + id + "\"");
    				}
    			})
    			.onError(promise.error)
    			.onProgress(promise.progress);
    		return promise.future;
    		#else
    		return Future.withValue(getSound(id, useCache));
    		#end
    	}
    public static function loadText(id:String):Future<String>
    	{
    		return cast loadAsset(id, TEXT, false);
    	}
    public static function registerBinding(className:String, library:AssetLibrary):Void
    	{
    		libraryBindings.set(className, library);
    	}
    public static function registerLibrary(name:String, library:AssetLibrary):Void
    	{
    		if (libraries.exists(name))
    		{
    			if (libraries.get(name) == library)
    			{
    				return;
    			}
    			else
    			{
    				unloadLibrary(name);
    			}
    		}

    		if (library != null)
    		{
    			library.onChange.add(library_onChange);
    		}

    		libraries.set(name, library);
    	}
    public static function removeEventListener(type:String, listener:Dynamic, capture:Bool = false):Void
    	{
    		dispatcher.removeEventListener(type, listener, capture);
    	}
    @:noCompletion private static function resolveClass(name:String):Class<Dynamic>
    	{
    		return Type.resolveClass(name);
    	}
    @:noCompletion private static function resolveEnum(name:String):Enum<Dynamic>
    	{
    		var value = Type.resolveEnum(name);

    		#if flash
    		if (value == null)
    		{
    			return cast Type.resolveClass(name);
    		}
    		#end

    		return value;
    	}
    public static function unloadLibrary(name:String):Void
    	{
    		#if (tools && !display)
    		if (name == null || name == "")
    		{
    			name = "default";
    		}

    		var library = libraries.get(name);

    		if (library != null)
    		{
    			cache.clear(name + ":");
    			library.onChange.remove(library_onChange);
    			library.unload();
    		}

    		libraries.remove(name);
    		#end
    	}
    public static function unregisterBinding(className:String, library:AssetLibrary):Void
    	{
    		if (libraryBindings.exists(className) && libraryBindings.get(className) == library)
    		{
    			libraryBindings.remove(className);
    		}
    	}
}
