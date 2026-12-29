package backend.paths;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Assets {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.boot");
    }
    public function cachedSysExists():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.cachedSysExists");
    }
    public function candidatePaths():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.candidatePaths");
    }
    public function clearFileExistsCache():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.clearFileExistsCache");
    }
    public function debugMissingLookup():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.debugMissingLookup");
    }
    public function ensureAssetCaseMap():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.ensureAssetCaseMap");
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
    public function fileExists():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.fileExists");
    }
    public function font():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.font");
    }
    public function getTextFromFile():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.getTextFromFile");
    }
    public function listByPrefix():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.listByPrefix");
    }
    public function loadBitmap():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.loadBitmap");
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
    public function normalizePath():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.normalizePath");
    }
    public function readBytes():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.readBytes");
    }
    public function readText():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.readText");
    }
    public function registerCasePath():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.registerCasePath");
    }
    public function resolveCasePath():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.resolveCasePath");
    }
    public function video():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.video");
    }
}
