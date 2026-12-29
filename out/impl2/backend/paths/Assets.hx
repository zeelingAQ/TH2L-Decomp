package backend.paths;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Assets {
    // ---- 字段（成员表实证，18 个）----
    public var clearFileExistsCache:Dynamic;
    public var exists:Dynamic;
    public var readText:Dynamic;
    public var readBytes:Dynamic;
    public var loadBitmap:Dynamic;
    public var loadSound:Dynamic;
    public var listByPrefix:Dynamic;
    public var getTextFromFile:Dynamic;
    public var fileExists:Dynamic;
    public var font:Dynamic;
    public var video:Dynamic;
    public var candidatePaths:Dynamic;
    public var normalizePath:Dynamic;
    public var registerCasePath:Dynamic;
    public var ensureAssetCaseMap:Dynamic;
    public var resolveCasePath:Dynamic;
    public var cachedSysExists:Dynamic;
    public var debugMissingLookup:Dynamic;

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
    public function loadSound():Dynamic {
        throw new haxe.Exception("TODO backend.paths.Assets.loadSound");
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
