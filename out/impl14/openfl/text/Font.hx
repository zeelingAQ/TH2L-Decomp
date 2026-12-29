package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Font {

    @:noCompletion private function __fromLimeFont(font:LimeFont):Void
    	{
    		__copyFrom(font);
    	}
    @:noCompletion private function __initialize():Bool
    	{
    		#if native
    		if (!__initialized)
    		{
    			if (src != null)
    			{
    				// TODO: How does src get defined without being initialized in Lime?
    				if (unitsPerEM == 0) __initializeSource();
    				__initialized = true;
    			}
    			else if (src == null && __fontID != null && Assets.isLocal(__fontID))
    			{
    				__fromBytes(Assets.getBytes(__fontID));
    				__initialized = true;
    			}
    		}
    		#end

    		return __initialized;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.boot");
    }
    public static function enumerateFonts(enumerateDeviceFonts:Bool = false):Array<Font>
    	{
    		#if (lime && native)
    		if (enumerateDeviceFonts)
    		{
    			TextEngine.initializeDefaultFonts();
    			var _allFonts = __registeredFonts.copy();
    			if (sys.FileSystem.exists(lime.system.System.fontsDirectory))
    			{
    				var files = sys.FileSystem.readDirectory(lime.system.System.fontsDirectory);
    				for (file in files)
    				{
    					var ext = haxe.io.Path.extension(file.toLowerCase());
    					if (__supportedFontFileExtensions.indexOf(ext) != -1)
    					{
    						var font = fromFile(lime.system.System.fontsDirectory + file);
    						if (font != null)
    						{
    							_allFonts.push(font);
    						}
    					}
    				}
    			}

    			// Automatically installed fonts are stored per user basis in an alternative location found
    			// in the local appData path on Windows. In this case, we check if the path exists and add these
    			// device fonts to the array.
    			#if windows
    			var alternateFontsDirectory = '${Sys.getEnv("LocalAppData")}\\Microsoft\\Windows\\Fonts';
    			if (sys.FileSystem.exists(alternateFontsDirectory))
    			{
    				var files = sys.FileSystem.readDirectory(alternateFontsDirectory);
    				for (file in files)
    				{
    					var ext = haxe.io.Path.extension(file.toLowerCase());
    					if (__supportedFontFileExtensions.indexOf(ext) != -1)
    					{
    						var font = fromFile(alternateFontsDirectory + "\\" + file);
    						if (font != null)
    						{
    							_allFonts.push(font);
    						}
    					}
    				}
    			}
    			#elseif mac
    			var alternateFontsDirectory = '${lime.system.System.userDirectory}/Library/Fonts';
    			if (sys.FileSystem.exists(alternateFontsDirectory))
    			{
    				var files = sys.FileSystem.readDirectory(alternateFontsDirectory);
    				for (file in files)
    				{
    					var ext = haxe.io.Path.extension(file.toLowerCase());
    					if (__supportedFontFileExtensions.indexOf(ext) != -1)
    					{
    						var file = fromFile(alternateFontsDirectory + "/" + file);
    						if (file != null)
    						{
    							_allFonts.push(file);
    						}
    					}
    				}
    			}
    			#elseif linux
    			var alternateFontsDirectory = '${lime.system.System.userDirectory}/.local/share/fonts';
    			__enumerateDeviceFontsRecursive(alternateFontsDirectory, _allFonts);
    			#end

    			return _allFonts;
    		}
    		#end
    		return __registeredFonts;
    	}
    public static function fromBytes(bytes:Bytes):Font
    	{
    		if (bytes == null) return null;

    		var font = new Font();
    		font.__fromBytes(bytes);

    		#if (lime_cffi && !macro)
    		return (font.src != null) ? font : null;
    		#else
    		return font;
    		#end
    	}
    public static function fromFile(path:String):Font
    	{
    		if (path == null) return null;

    		var font = new Font();
    		font.__fromFile(path);

    		#if (lime_cffi && !macro)
    		return (font.src != null) ? font : null;
    		#else
    		return font;
    		#end
    	}
    private function get_fontName():String;
    	private function get_fontStyle():FontStyle;
    	private function get_fontType():FontType;
    	#end
    }
    #else
    typedef Font = openfl.text.Font;
    #end
    public static function loadFromBytes(bytes:Bytes):Future<Font>
    	{
    		return Future.withValue(fromBytes(bytes));
    	}
    public static function loadFromFile(path:String):Future<Font>
    	{
    		var request = new HTTPRequest<Font>();
    		return request.load(path).then(function(font)
    		{
    			if (font != null)
    			{
    				return Future.withValue(font);
    			}
    			else
    			{
    				return cast Future.withError("");
    			}
    		});
    	}
    public static function loadFromName(path:String):Future<Font>
    	{
    		#if (js && html5)
    		var font = new Font();
    		return font.__loadFromName(path);
    		#else
    		return cast Future.withError("");
    		#end
    	}
    public function new(name:String = null)
    	{
    		if (name != null)
    		{
    			this.name = name;
    		}

    		if (!__init)
    		{
    			#if js if (ascender == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined")) #end ascender = 0;
    			#if js
    			if (descender == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined"))
    			#end
    			descender = 0;
    			#if js
    			if (height == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined"))
    			#end
    			height = 0;
    			#if js
    			if (numGlyphs == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined"))
    			#end
    			numGlyphs = 0;
    			#if js
    			if (underlinePosition == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined"))
    			#end
    			underlinePosition = 0;
    			#if js
    			if (underlineThickness == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined"))
    			#end
    			underlineThickness = 0;
    			#if js
    			if (unitsPerEM == untyped #if haxe4 js.Syntax.code #else __js__ #end ("undefined"))
    			#end
    			unitsPerEM = 0;

    			if (__fontID != null)
    			{
    				if (Assets.isLocal(__fontID))
    				{
    					__fromBytes(Assets.getBytes(__fontID));
    				}
    			}
    			else if (__fontPath != null)
    			{
    				__fromFile(__fontPath);
    			}
    		}
    	}
    public static function registerFont(font:Dynamic):Void
    	{
    		var instance:Font = null;

    		if (Type.getClass(font) == null)
    		{
    			instance = cast(Type.createInstance(font, []), Font);
    		}
    		else
    		{
    			instance = cast(font, Font);
    		}

    		if (instance != null)
    		{
    			/*if (Reflect.hasField (font, "resourceName")) {

    				instance.fontName = __ofResource (Reflect.field (font, "resourceName"));

    			}*/

    			__registeredFonts.push(instance);
    			__fontByName[instance.fontName] = instance;
    		}
    	}
    @:noCompletion private inline function set_fontName(value:String):String
    	{
    		#if lime
    		return name = value;
    		#else
    		return value;
    		#end
    	}
}
