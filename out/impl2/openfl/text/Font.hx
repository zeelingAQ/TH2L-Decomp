package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Font {
    // ---- 字段（成员表实证，11 个）----
    public var __fromLimeFont:Dynamic;
    public var __initialize:Dynamic;
    public var get_fontName:Dynamic;
    public var set_fontName:Dynamic;
    public var enumerateFonts:Dynamic;
    public var fromBytes:Dynamic;
    public var fromFile:Dynamic;
    public var loadFromBytes:Dynamic;
    public var loadFromFile:Dynamic;
    public var loadFromName:Dynamic;
    public var registerFont:Dynamic;

    public function __fromLimeFont():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.__fromLimeFont");
    }
    public function __initialize():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.__initialize");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.boot");
    }
    public function enumerateFonts():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.enumerateFonts");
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
    public function get_fontName():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.get_fontName");
    }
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
    public function registerFont():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.registerFont");
    }
    public function set_fontName():Dynamic {
        throw new haxe.Exception("TODO openfl.text.Font.set_fontName");
    }
}
