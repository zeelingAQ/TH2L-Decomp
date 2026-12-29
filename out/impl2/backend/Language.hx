package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Language {
    // ---- 字段（成员表实证，16 个）----
    public var readText:Dynamic;
    public var loadCSV:Dynamic;
    public var get:Dynamic;
    public var exists:Dynamic;
    public var getAvailableLanguages:Dynamic;
    public var clear:Dynamic;
    public var reloadPhrases:Dynamic;
    public var loadFromGameLanguageFile:Dynamic;
    public var getPhrase:Dynamic;
    public var getFileTranslation:Dynamic;
    public var detectDelimiter:Dynamic;
    public var parseCSVLine:Dynamic;
    public var resolveCSVPath:Dynamic;
    public var getCSVTable:Dynamic;
    public var normalizeLangCode:Dynamic;
    public var stripUtfBom:Dynamic;

    public static function addLuaCallbacks(lua:State) {
    		Lua_helper.add_callback(lua, "getTranslationPhrase", function(key:String, ?defaultPhrase:String, ?values:Array<Dynamic> = null) {
    			return getPhrase(key, defaultPhrase, values);
    		});

    		Lua_helper.add_callback(lua, "getFileTranslation", function(key:String) {
    			return getFileTranslation(key);
    		});
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.Language.boot");
    }
    public function clear():Dynamic {
        throw new haxe.Exception("TODO backend.Language.clear");
    }
    public function detectDelimiter():Dynamic {
        throw new haxe.Exception("TODO backend.Language.detectDelimiter");
    }
    public function exists():Dynamic {
        throw new haxe.Exception("TODO backend.Language.exists");
    }
    public function get():Dynamic {
        throw new haxe.Exception("TODO backend.Language.get");
    }
    public function getAvailableLanguages():Dynamic {
        throw new haxe.Exception("TODO backend.Language.getAvailableLanguages");
    }
    public function getCSVTable():Dynamic {
        throw new haxe.Exception("TODO backend.Language.getCSVTable");
    }
    inline public static function getFileTranslation(key:String)
    	{
    		#if TRANSLATIONS_ALLOWED
    		var str:String = phrases.get(key.trim().toLowerCase());
    		if(str != null) key = str;
    		#end
    		return key;
    	}
    inline public static function getPhrase(key:String, ?defaultPhrase:String, values:Array<Dynamic> = null):String
    	{
    		#if TRANSLATIONS_ALLOWED
    		//trace(formatKey(key));
    		var str:String = phrases.get(formatKey(key));
    		if(str == null) str = defaultPhrase;
    		#else
    		var str:String = defaultPhrase;
    		#end

    		if(str == null)
    			str = key;

    		if(values != null)
    			for (num => value in values)
    				str = str.replace('{${num+1}}', value);

    		return str;
    	}
    public function loadCSV():Dynamic {
        throw new haxe.Exception("TODO backend.Language.loadCSV");
    }
    public function loadFromGameLanguageFile():Dynamic {
        throw new haxe.Exception("TODO backend.Language.loadFromGameLanguageFile");
    }
    public function normalizeLangCode():Dynamic {
        throw new haxe.Exception("TODO backend.Language.normalizeLangCode");
    }
    public function parseCSVLine():Dynamic {
        throw new haxe.Exception("TODO backend.Language.parseCSVLine");
    }
    public function readText():Dynamic {
        throw new haxe.Exception("TODO backend.Language.readText");
    }
    public static function reloadPhrases()
    	{
    		#if TRANSLATIONS_ALLOWED
    		var langFile:String = ClientPrefs.data.language;
    		var loadedText:Array<String> = Mods.mergeAllTextsNamed('data/$langFile.lang');
    		//trace(loadedText);

    		phrases.clear();
    		var hasPhrases:Bool = false;
    		for (num => phrase in loadedText)
    		{
    			phrase = phrase.trim();
    			if(num < 1 && !phrase.contains(':'))
    			{
    				//First line ignores formatting and shit if the line doesn't have ":" because its language_name
    				phrases.set('language_name', phrase.trim());
    				continue;
    			}

    			if(phrase.length < 4 || phrase.startsWith('//')) continue; 

    			var n:Int = phrase.indexOf(':');
    			if(n < 0) continue;

    			var key:String = phrase.substr(0, n).trim().toLowerCase();

    			var value:String = phrase.substr(n);
    			n = value.indexOf('"');
    			if(n < 0) continue;

    			//trace("Mapped to " + key);
    			phrases.set(key, value.substring(n+1, value.lastIndexOf('"')).replace('\\n', '\n'));
    			hasPhrases = true;
    		}

    		if(!hasPhrases) ClientPrefs.data.language = ClientPrefs.defaultData.language;

    		var alphaPath:String = getFileTranslation('images/alphabet');
    		if(alphaPath.startsWith('images/')) alphaPath = alphaPath.substr('images/'.length);
    		var pngPos:Int = alphaPath.indexOf('.png');
    		if(pngPos > -1) alphaPath = alphaPath.substring(0, pngPos);
    		AlphaCharacter.loadAlphabetData(alphaPath);
    		#else
    		AlphaCharacter.loadAlphabetData();
    		#end
    	}
    public function resolveCSVPath():Dynamic {
        throw new haxe.Exception("TODO backend.Language.resolveCSVPath");
    }
    public function stripUtfBom():Dynamic {
        throw new haxe.Exception("TODO backend.Language.stripUtfBom");
    }
}
