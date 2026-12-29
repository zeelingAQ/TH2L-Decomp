package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AssetLibrary {
    // ---- 字段（成员表实证，47 个）----
    public var getPath:Dynamic;
    public var exists:Dynamic;
    public var fromBundle:Dynamic;
    public var fromBytes:Dynamic;
    public var fromFile:Dynamic;
    public var fromManifest:Dynamic;
    public var loadFromBytes:Dynamic;
    public var loadFromFile:Dynamic;
    public var loadFromManifest:Dynamic;
    public var exists:Dynamic;
    public var getAsset:Dynamic;
    public var getAudioBuffer:Dynamic;
    public var getBytes:Dynamic;
    public var getFont:Dynamic;
    public var getImage:Dynamic;
    public var getPath:Dynamic;
    public var getText:Dynamic;
    public var isLocal:Dynamic;
    public var list:Dynamic;
    public var loadAsset:Dynamic;
    public var load:Dynamic;
    public var loadAudioBuffer:Dynamic;
    public var loadBytes:Dynamic;
    public var loadFont:Dynamic;
    public var loadImage:Dynamic;
    public var loadText:Dynamic;
    public var unload:Dynamic;
    public var __assetLoaded:Dynamic;
    public var __cacheBreak:Dynamic;
    public var __fromBundle:Dynamic;
    public var __fromManifest:Dynamic;
    public var __resolvePath:Dynamic;
    public var loadAudioBuffer_onComplete:Dynamic;
    public var loadAudioBuffer_onError:Dynamic;
    public var loadBytes_onComplete:Dynamic;
    public var loadFont_onComplete:Dynamic;
    public var loadImage_onComplete:Dynamic;
    public var loadText_onComplete:Dynamic;
    public var load_onError:Dynamic;
    public var load_onProgress:Dynamic;
    public var fromBytes:Dynamic;
    public var fromFile:Dynamic;
    public var fromBundle:Dynamic;
    public var fromManifest:Dynamic;
    public var loadFromBytes:Dynamic;
    public var loadFromFile:Dynamic;
    public var loadFromManifest:Dynamic;

    public function __assetLoaded():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.__assetLoaded");
    }
    public function __cacheBreak():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.__cacheBreak");
    }
    public function __fromBundle():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.__fromBundle");
    }
    public function __fromManifest():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.__fromManifest");
    }
    public function __resolvePath():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.__resolvePath");
    }
    public function exists(id:String, type:String):Bool
    	{
    		var requestedType = type != null ? cast(type, AssetType) : null;
    		var assetType = types.get(id);

    		if (assetType != null)
    		{
    			if (assetType == requestedType
    				|| ((requestedType == SOUND || requestedType == MUSIC) && (assetType == MUSIC || assetType == SOUND)))
    			{
    				return true;
    			}

    			#if flash
    			if (requestedType == BINARY && (assetType == BINARY || assetType == TEXT || assetType == IMAGE))
    			{
    				return true;
    			}
    			else if (requestedType == TEXT && assetType == BINARY)
    			{
    				return true;
    			}
    			else if (requestedType == null || paths.exists(id))
    			{
    				return true;
    			}
    			#else
    			if (requestedType == BINARY || requestedType == null || (assetType == BINARY && requestedType == TEXT))
    			{
    				return true;
    			}
    			#end
    		}

    		return false;
    	}
    public static function fromBundle(bundle:AssetBundle):AssetLibrary
    	{
    		if (bundle.data.exists("library.json"))
    		{
    			var manifest = AssetManifest.fromBytes(bundle.data.get("library.json"));
    			if (manifest != null)
    			{
    				var library:AssetLibrary = null;

    				if (manifest.libraryType == null)
    				{
    					library = new AssetLibrary();
    				}
    				else
    				{
    					var libraryClass = Type.resolveClass(manifest.libraryType);

    					if (libraryClass != null)
    					{
    						library = Type.createInstance(libraryClass, manifest.libraryArgs);
    					}
    					else
    					{
    						Log.warn("Could not find library type: " + manifest.libraryType);
    						return null;
    					}
    				}

    				library.__fromBundle(bundle, manifest);
    				return library;
    			}
    		}
    		else
    		{
    			var library = new AssetLibrary();
    			library.__fromBundle(bundle);
    			return library;
    		}
    		return null;
    	}
    public static function fromBytes(bytes:Bytes, rootPath:String = null):AssetLibrary
    	{
    		return fromManifest(AssetManifest.fromBytes(bytes, rootPath));
    	}
    public static function fromFile(path:String, rootPath:String = null):AssetLibrary
    	{
    		return fromManifest(AssetManifest.fromFile(path, rootPath));
    	}
    public static function fromManifest(manifest:AssetManifest):AssetLibrary
    	{
    		if (manifest == null) return null;

    		var library:AssetLibrary = null;

    		if (manifest.libraryType == null)
    		{
    			library = new AssetLibrary();
    		}
    		else
    		{
    			var libraryClass = Type.resolveClass(manifest.libraryType);

    			if (libraryClass != null)
    			{
    				library = Type.createInstance(libraryClass, manifest.libraryArgs);
    			}
    			else
    			{
    				Log.warn("Could not find library type: " + manifest.libraryType);
    				return null;
    			}
    		}

    		library.__fromManifest(manifest);

    		return library;
    	}
    public function getAsset(id:String, type:String):Dynamic
    	{
    		return switch (type)
    		{
    			case BINARY: getBytes(id);
    			case FONT: getFont(id);
    			case IMAGE: getImage(id);
    			case MUSIC, SOUND: getAudioBuffer(id);
    			case TEXT: getText(id);

    			case TEMPLATE: throw "Not sure how to get template: " + id;
    			default: throw "Unknown asset type: " + type;
    		}
    	}
    public function getAudioBuffer(id:String):AudioBuffer
    	{
    		if (cachedAudioBuffers.exists(id))
    		{
    			return cachedAudioBuffers.get(id);
    		}
    		else if (classTypes.exists(id))
    		{
    			#if flash
    			var buffer = new AudioBuffer();
    			buffer.src = cast(Type.createInstance(classTypes.get(id), []), Sound);
    			return buffer;
    			#else
    			return AudioBuffer.fromBytes(cast(Type.createInstance(classTypes.get(id), []), Bytes));
    			#end
    		}
    		else
    		{
    			return AudioBuffer.fromFile(paths.get(id));
    		}
    	}
    public function getBytes(id:String):Bytes
    	{
    		if (cachedBytes.exists(id))
    		{
    			return cachedBytes.get(id);
    		}
    		else if (cachedText.exists(id))
    		{
    			var bytes = Bytes.ofString(cachedText.get(id));
    			cachedBytes.set(id, bytes);
    			return bytes;
    		}
    		else if (classTypes.exists(id))
    		{
    			#if flash
    			var data = Type.createInstance(classTypes.get(id), []);

    			switch (types.get(id))
    			{
    				case TEXT, BINARY:
    					return Bytes.ofData(cast(Type.createInstance(classTypes.get(id), []), flash.utils.ByteArray));

    				case IMAGE:
    					var bitmapData = cast(Type.createInstance(classTypes.get(id), []), BitmapData);
    					return Bytes.ofData(bitmapData.getPixels(bitmapData.rect));

    				default:
    					return null;
    			}
    			#else
    			return cast(Type.createInstance(classTypes.get(id), []), Bytes);
    			#end
    		}
    		else
    		{
    			return Bytes.fromFile(paths.get(id));
    		}
    	}
    public function getFont(id:String):Font
    	{
    		if (cachedFonts.exists(id))
    		{
    			return cachedFonts.get(id);
    		}
    		else if (classTypes.exists(id))
    		{
    			#if flash
    			var src = Type.createInstance(classTypes.get(id), []);

    			var font = new Font(src.fontName);
    			font.src = src;
    			return font;
    			#else
    			return cast(Type.createInstance(classTypes.get(id), []), Font);
    			#end
    		}
    		else
    		{
    			return Font.fromFile(paths.get(id));
    		}
    	}
    public function getImage(id:String):Image
    	{
    		if (cachedImages.exists(id))
    		{
    			return cachedImages.get(id);
    		}
    		else if (classTypes.exists(id))
    		{
    			#if flash
    			return Image.fromBitmapData(cast(Type.createInstance(classTypes.get(id), []), BitmapData));
    			#else
    			return cast(Type.createInstance(classTypes.get(id), []), Image);
    			#end
    		}
    		else
    		{
    			return Image.fromFile(paths.get(id));
    		}
    	}
    public function getPath(id:String):String
    	{
    		if (paths.exists(id))
    		{
    			return paths.get(id);
    		}
    		else if (pathGroups.exists(id))
    		{
    			return pathGroups.get(id)[0];
    		}
    		else
    		{
    			return null;
    		}
    	}
    public function getText(id:String):String
    	{
    		if (cachedText.exists(id))
    		{
    			return cachedText.get(id);
    		}
    		else
    		{
    			var bytes = getBytes(id);

    			if (bytes == null)
    			{
    				return null;
    			}
    			else
    			{
    				return bytes.getString(0, bytes.length);
    			}
    		}
    	}
    public function isLocal(id:String, type:String):Bool
    	{
    		#if sys
    		return true;
    		#else
    		if (classTypes.exists(id))
    		{
    			return true;
    		}

    		return switch (cast(type, AssetType))
    		{
    			case null:
    				cachedBytes.exists(id) || cachedText.exists(id) || cachedImages.exists(id)
    					|| cachedAudioBuffers.exists(id) || cachedFonts.exists(id);

    			case IMAGE:
    				cachedImages.exists(id);

    			case MUSIC, SOUND:
    				cachedAudioBuffers.exists(id);

    			case FONT:
    				cachedFonts.exists(id);

    			default:
    				cachedBytes.exists(id) || cachedText.exists(id);
    		}
    		#end
    	}
    public function list(type:String):Array<String>
    	{
    		var requestedType = type != null ? cast(type, AssetType) : null;
    		var items = [];

    		for (id in types.keys())
    		{
    			if (requestedType == null || exists(id, type))
    			{
    				items.push(id);
    			}
    		}

    		return items;
    	}
    public function load():Future<AssetLibrary>
    	{
    		if (loaded)
    		{
    			return Future.withValue(this);
    		}

    		if (promise == null)
    		{
    			promise = new Promise<AssetLibrary>();
    			bytesLoadedCache = new Map();

    			assetsLoaded = 0;
    			assetsTotal = 1;

    			for (id in preload.keys())
    			{
    				if (!preload.get(id)) continue;

    				Log.verbose("Preloading asset: " + id + " [" + types.get(id) + "]");

    				switch (types.get(id))
    				{
    					case BINARY:
    						assetsTotal++;

    						var future = loadBytes(id);
    						future.onProgress(load_onProgress.bind(id));
    						future.onError(load_onError.bind(id));
    						future.onComplete(loadBytes_onComplete.bind(id));

    					case FONT:
    						assetsTotal++;

    						var future = loadFont(id);
    						future.onProgress(load_onProgress.bind(id));
    						future.onError(load_onError.bind(id));
    						future.onComplete(loadFont_onComplete.bind(id));

    					case IMAGE:
    						assetsTotal++;

    						var future = loadImage(id);
    						future.onProgress(load_onProgress.bind(id));
    						future.onError(load_onError.bind(id));
    						future.onComplete(loadImage_onComplete.bind(id));

    					case MUSIC, SOUND:
    						assetsTotal++;

    						var future = loadAudioBuffer(id);
    						future.onProgress(load_onProgress.bind(id));
    						future.onError(loadAudioBuffer_onError.bind(id));
    						future.onComplete(loadAudioBuffer_onComplete.bind(id));

    					case TEXT:
    						assetsTotal++;

    						var future = loadText(id);
    						future.onProgress(load_onProgress.bind(id));
    						future.onError(load_onError.bind(id));
    						future.onComplete(loadText_onComplete.bind(id));

    					default:
    				}
    			}

    			__assetLoaded(null);
    		}

    		return promise.future;
    	}
    public function loadAsset(id:String, type:String):Future<Dynamic>
    	{
    		return switch (type)
    		{
    			case BINARY: loadBytes(id);
    			case FONT: loadFont(id);
    			case IMAGE: loadImage(id);
    			case MUSIC, SOUND: loadAudioBuffer(id);
    			case TEXT: loadText(id);

    			case TEMPLATE: throw "Not sure how to load template: " + id;
    			default: throw "Unknown asset type: " + type;
    		}
    	}
    public function loadAudioBuffer(id:String):Future<AudioBuffer>
    	{
    		if (cachedAudioBuffers.exists(id))
    		{
    			return Future.withValue(cachedAudioBuffers.get(id));
    		}
    		else if (classTypes.exists(id))
    		{
    			return Future.withValue(AudioBuffer.fromBytes(cast(Type.createInstance(classTypes.get(id), []), Bytes)));
    		}
    		else
    		{
    			if (pathGroups.exists(id))
    			{
    				return AudioBuffer.loadFromFiles(pathGroups.get(id));
    			}
    			else
    			{
    				return AudioBuffer.loadFromFile(paths.get(id));
    			}
    		}
    	}
    public function loadAudioBuffer_onComplete():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.loadAudioBuffer_onComplete");
    }
    public function loadAudioBuffer_onError():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.loadAudioBuffer_onError");
    }
    public function loadBytes(id:String):Future<Bytes>
    	{
    		if (cachedBytes.exists(id))
    		{
    			return Future.withValue(cachedBytes.get(id));
    		}
    		else if (classTypes.exists(id))
    		{
    			#if flash
    			return Future.withValue(Bytes.ofData(Type.createInstance(classTypes.get(id), [])));
    			#else
    			return Future.withValue(Type.createInstance(classTypes.get(id), []));
    			#end
    		}
    		else
    		{
    			return Bytes.loadFromFile(paths.get(id));
    		}
    	}
    public function loadBytes_onComplete():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.loadBytes_onComplete");
    }
    public function loadFont(id:String):Future<Font>
    	{
    		if (cachedFonts.exists(id))
    		{
    			return Future.withValue(cachedFonts.get(id));
    		}
    		else if (classTypes.exists(id))
    		{
    			var font:Font = Type.createInstance(classTypes.get(id), []);

    			#if (js && html5)
    			return font.__loadFromName(font.name);
    			#else
    			return Future.withValue(font);
    			#end
    		}
    		else
    		{
    			#if (js && html5)
    			return Font.loadFromName(paths.get(id));
    			#else
    			return Font.loadFromFile(paths.get(id));
    			#end
    		}
    	}
    public function loadFont_onComplete():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.loadFont_onComplete");
    }
    public static function loadFromBytes(bytes:Bytes, rootPath:String = null):Future<AssetLibrary>
    	{
    		return AssetManifest.loadFromBytes(bytes, rootPath).then(function(manifest)
    		{
    			return loadFromManifest(manifest);
    		});
    	}
    public static function loadFromFile(path:String, rootPath:String = null):Future<AssetLibrary>
    	{
    		return AssetManifest.loadFromFile(path, rootPath).then(function(manifest)
    		{
    			return loadFromManifest(manifest);
    		});
    	}
    public static function loadFromManifest(manifest:AssetManifest):Future<AssetLibrary>
    	{
    		var library = fromManifest(manifest);

    		if (library != null)
    		{
    			return library.load();
    		}
    		else
    		{
    			return cast Future.withError("Could not load asset manifest");
    		}
    	}
    public function loadImage(id:String):Future<Image>
    	{
    		if (cachedImages.exists(id))
    		{
    			return Future.withValue(cachedImages.get(id));
    		}
    		else if (classTypes.exists(id))
    		{
    			return Future.withValue(Type.createInstance(classTypes.get(id), []));
    		}
    		else if (cachedBytes.exists(id))
    		{
    			return Image.loadFromBytes(cachedBytes.get(id)).then(function(image)
    			{
    				cachedBytes.remove(id);
    				cachedImages.set(id, image);
    				return Future.withValue(image);
    			});
    		}
    		else
    		{
    			return Image.loadFromFile(paths.get(id));
    		}
    	}
    public function loadImage_onComplete():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.loadImage_onComplete");
    }
    public function loadText(id:String):Future<String>
    	{
    		if (cachedText.exists(id))
    		{
    			return Future.withValue(cachedText.get(id));
    		}
    		else if (cachedBytes.exists(id) || classTypes.exists(id))
    		{
    			var bytes = getBytes(id);

    			if (bytes == null)
    			{
    				return cast Future.withValue(null);
    			}
    			else
    			{
    				var text = bytes.getString(0, bytes.length);
    				cachedText.set(id, text);
    				return Future.withValue(text);
    			}
    		}
    		else
    		{
    			var request = new HTTPRequest<String>();
    			return request.load(paths.get(id));
    		}
    	}
    public function loadText_onComplete():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.loadText_onComplete");
    }
    public function load_onError():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.load_onError");
    }
    public function load_onProgress():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.load_onProgress");
    }
    public function new()
    	{
    		bytesLoaded = 0;
    		bytesTotal = 0;
    	}
    public function unload():Dynamic {
        throw new haxe.Exception("TODO lime.utils.AssetLibrary.unload");
    }
}
