package lime.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Font {
    // ---- 字段（成员表实证，17 个）----
    public var decompose:Dynamic;
    public var getGlyph:Dynamic;
    public var getGlyphs:Dynamic;
    public var getGlyphMetrics:Dynamic;
    public var renderGlyph:Dynamic;
    public var renderGlyphs:Dynamic;
    public var __copyFrom:Dynamic;
    public var __fromBytes:Dynamic;
    public var __fromFile:Dynamic;
    public var __initializeSource:Dynamic;
    public var __loadFromName:Dynamic;
    public var __setSize:Dynamic;
    public var fromBytes:Dynamic;
    public var fromFile:Dynamic;
    public var loadFromBytes:Dynamic;
    public var loadFromFile:Dynamic;
    public var loadFromName:Dynamic;

    public function __copyFrom():Dynamic {
        throw new haxe.Exception("TODO lime.text.Font.__copyFrom");
    }
    public function __fromBytes():Dynamic {
        throw new haxe.Exception("TODO lime.text.Font.__fromBytes");
    }
    public function __fromFile():Dynamic {
        throw new haxe.Exception("TODO lime.text.Font.__fromFile");
    }
    public function __initializeSource():Dynamic {
        throw new haxe.Exception("TODO lime.text.Font.__initializeSource");
    }
    public function __loadFromName():Dynamic {
        throw new haxe.Exception("TODO lime.text.Font.__loadFromName");
    }
    public function __setSize():Dynamic {
        throw new haxe.Exception("TODO lime.text.Font.__setSize");
    }
    public function decompose():NativeFontData
    	{
    		#if (lime_cffi && !macro)
    		if (src == null) throw "Uninitialized font handle.";
    		var data:Dynamic = NativeCFFI.lime_font_outline_decompose(src, 1024 * 20);
    		#if hl
    		if (data != null)
    		{
    			data.family_name = @:privateAccess String.fromUCS2(data.family_name);
    			data.style_name = @:privateAccess String.fromUTF8(data.style_name);
    		}
    		#end
    		return data;
    		#else
    		return null;
    		#end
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
    public function getGlyph(character:String):Glyph
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_font_get_glyph_index(src, character);
    		#else
    		return -1;
    		#end
    	}
    public function getGlyphMetrics(glyph:Glyph):GlyphMetrics
    	{
    		#if (lime_cffi && !macro)
    		var value:Dynamic = NativeCFFI.lime_font_get_glyph_metrics(src, glyph);
    		var metrics = new GlyphMetrics();

    		metrics.advance = new Vector2(value.horizontalAdvance, value.verticalAdvance);
    		metrics.height = value.height;
    		metrics.horizontalBearing = new Vector2(value.horizontalBearingX, value.horizontalBearingY);
    		metrics.verticalBearing = new Vector2(value.verticalBearingX, value.verticalBearingY);

    		return metrics;
    		#else
    		return null;
    		#end
    	}
    public function getGlyphs(characters:String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^`'\"/\\&*()[]{}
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
    public function renderGlyph(glyph:Glyph, fontSize:Int):Image
    	{
    		#if (lime_cffi && !macro)
    		__setSize(fontSize);

    		var bytes = Bytes.alloc(0);
    		// bytes.endian = (System.endianness == BIG_ENDIAN ? "bigEndian" : "littleEndian");

    		var dataPosition = 0;
    		bytes = NativeCFFI.lime_font_render_glyph(src, glyph, bytes);

    		if (bytes != null && bytes.length > 0)
    		{
    			var index = bytes.getInt32(dataPosition);
    			dataPosition += 4;
    			var width = bytes.getInt32(dataPosition);
    			dataPosition += 4;
    			var height = bytes.getInt32(dataPosition);
    			dataPosition += 4;
    			var x = bytes.getInt32(dataPosition);
    			dataPosition += 4;
    			var y = bytes.getInt32(dataPosition);
    			dataPosition += 4;

    			var data = bytes.sub(dataPosition, width * height);
    			dataPosition += (width * height);

    			var buffer = new ImageBuffer(new UInt8Array(data), width, height, 8);
    			var image = new Image(buffer, 0, 0, width, height);
    			image.x = x;
    			image.y = y;

    			return image;
    		}
    		#end

    		return null;
    	}
    public function renderGlyphs(glyphs:Array<Glyph>, fontSize:Int):Map<Glyph, Image>
    	{
    		#if (lime_cffi && !macro)
    		var uniqueGlyphs = new Map<Int, Bool>();

    		for (glyph in glyphs)
    		{
    			uniqueGlyphs.set(glyph, true);
    		}

    		var glyphList = [];

    		for (key in uniqueGlyphs.keys())
    		{
    			glyphList.push(key);
    		}

    		#if hl
    		var _glyphList = new hl.NativeArray<Glyph>(glyphList.length);

    		for (i in 0...glyphList.length)
    		{
    			_glyphList[i] = glyphList[i];
    		}

    		var glyphList = _glyphList;
    		#end

    		NativeCFFI.lime_font_set_size(src, fontSize);

    		var bytes = Bytes.alloc(0);
    		bytes = NativeCFFI.lime_font_render_glyphs(src, glyphList, bytes);

    		if (bytes != null && bytes.length > 0)
    		{
    			var bytesPosition = 0;
    			var count = bytes.getInt32(bytesPosition);
    			bytesPosition += 4;

    			var bufferWidth = 128;
    			var bufferHeight = 128;
    			var offsetX = 0;
    			var offsetY = 0;
    			var maxRows = 0;

    			var width, height;
    			var i = 0;

    			while (i < count)
    			{
    				bytesPosition += 4;
    				width = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;
    				height = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;

    				bytesPosition += (4 * 2) + width * height;

    				if (offsetX + width > bufferWidth)
    				{
    					offsetY += maxRows + 1;
    					offsetX = 0;
    					maxRows = 0;
    				}

    				if (offsetY + height > bufferHeight)
    				{
    					if (bufferWidth < bufferHeight)
    					{
    						bufferWidth *= 2;
    					}
    					else
    					{
    						bufferHeight *= 2;
    					}

    					offsetX = 0;
    					offsetY = 0;
    					maxRows = 0;

    					// TODO: make this better

    					bytesPosition = 4;
    					i = 0;
    					continue;
    				}

    				offsetX += width + 1;

    				if (height > maxRows)
    				{
    					maxRows = height;
    				}

    				i++;
    			}

    			var map = new Map<Int, Image>();
    			var buffer = new ImageBuffer(null, bufferWidth, bufferHeight, 8);
    			var dataPosition = 0;
    			var data = Bytes.alloc(bufferWidth * bufferHeight);

    			bytesPosition = 4;
    			offsetX = 0;
    			offsetY = 0;
    			maxRows = 0;

    			var index, x, y, image;

    			for (i in 0...count)
    			{
    				index = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;
    				width = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;
    				height = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;
    				x = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;
    				y = bytes.getInt32(bytesPosition);
    				bytesPosition += 4;

    				if (offsetX + width > bufferWidth)
    				{
    					offsetY += maxRows + 1;
    					offsetX = 0;
    					maxRows = 0;
    				}

    				for (i in 0...height)
    				{
    					dataPosition = ((i + offsetY) * bufferWidth) + offsetX;
    					data.blit(dataPosition, bytes, bytesPosition, width);
    					bytesPosition += width;
    				}

    				image = new Image(buffer, offsetX, offsetY, width, height);
    				image.x = x;
    				image.y = y;

    				map.set(index, image);

    				offsetX += width + 1;

    				if (height > maxRows)
    				{
    					maxRows = height;
    				}
    			}

    			#if js
    			buffer.data = data.byteView;
    			#else
    			buffer.data = new UInt8Array(data);
    			#end

    			return map;
    		}
    		#end

    		return null;
    	}
}
