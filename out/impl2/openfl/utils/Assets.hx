package openfl.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Assets {
    // ---- 字段（成员表实证，36 个）----
    public var addEventListener:Dynamic;
    public var removeEventListener:Dynamic;
    public var addEventListener:Dynamic;
    public var dispatchEvent:Dynamic;
    public var exists:Dynamic;
    public var getBitmapData:Dynamic;
    public var getBytes:Dynamic;
    public var getFont:Dynamic;
    public var getLibrary:Dynamic;
    public var getMovieClip:Dynamic;
    public var getMusic:Dynamic;
    public var getPath:Dynamic;
    public var getSound:Dynamic;
    public var getText:Dynamic;
    public var hasEventListener:Dynamic;
    public var hasLibrary:Dynamic;
    public var initBinding:Dynamic;
    public var isLocal:Dynamic;
    public var isValidBitmapData:Dynamic;
    public var isValidSound:Dynamic;
    public var list:Dynamic;
    public var loadBitmapData:Dynamic;
    public var loadBytes:Dynamic;
    public var loadFont:Dynamic;
    public var loadLibrary:Dynamic;
    public var loadMusic:Dynamic;
    public var loadMovieClip:Dynamic;
    public var loadSound:Dynamic;
    public var loadText:Dynamic;
    public var registerBinding:Dynamic;
    public var registerLibrary:Dynamic;
    public var removeEventListener:Dynamic;
    public var resolveClass:Dynamic;
    public var resolveEnum:Dynamic;
    public var unloadLibrary:Dynamic;
    public var unregisterBinding:Dynamic;

    public function addEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.addEventListener");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.boot");
    }
    public function dispatchEvent():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.dispatchEvent");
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
    public function getBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.getBitmapData");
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
    public function getMovieClip():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.getMovieClip");
    }
    public function getMusic():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.getMusic");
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
    public function getSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.getSound");
    }
    public static function getText(id:String):String
    	{
    		return getAsset(id, TEXT, false);
    	}
    public function hasEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.hasEventListener");
    }
    public static function hasLibrary(name:String):Bool
    	{
    		if (name == null || name == "")
    		{
    			name = "default";
    		}

    		return libraries.exists(name);
    	}
    public function initBinding():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.initBinding");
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
    public function isValidBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.isValidBitmapData");
    }
    public function isValidSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.isValidSound");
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
    public function loadBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.loadBitmapData");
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
    public function loadMovieClip():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.loadMovieClip");
    }
    public function loadMusic():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.loadMusic");
    }
    public function loadSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.loadSound");
    }
    public static function loadText(id:String):Future<String>
    	{
    		return cast loadAsset(id, TEXT, false);
    	}
    public function registerBinding():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.registerBinding");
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
    public function removeEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.removeEventListener");
    }
    public function resolveClass():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.resolveClass");
    }
    public function resolveEnum():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.resolveEnum");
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
    public function unregisterBinding():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.Assets.unregisterBinding");
    }
}
