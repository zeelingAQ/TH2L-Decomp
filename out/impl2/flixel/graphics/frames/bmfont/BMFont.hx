package flixel.graphics.frames.bmfont;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BMFont {
    // ---- 字段（成员表实证，8 个）----
    public var fromXml:Dynamic;
    public var fromText:Dynamic;
    public var fromBytes:Dynamic;
    public var parse:Dynamic;
    public var guessType:Dynamic;
    public var safeParseXML:Dynamic;
    public var detectFromText:Dynamic;
    public var isValidBytes:Dynamic;

    static function detectFromText(text:String):BMFontFileType
    	{
    		final xml = safeParseXML(text);
    		if (xml != null && xml.firstElement() != null)
    		{
    			return XML(xml.firstElement());
    		}
    		return TEXT(text);
    	}
    public static function fromBytes(bytes:Bytes)
    	{
    		final bytes = new BytesInput(bytes);
    		final expectedBytes = [66, 77, 70]; // 'B', 'M', 'F'
    		for (b in expectedBytes)
    		{
    			var testByte = bytes.readByte();
    			if (testByte != b)
    				throw 'Invalid binary .fnt file. Found $testByte, expected $b';
    		}
    		var version = bytes.readByte();
    		if (version < 3)
    		{
    			FlxG.log.warn('The BMFont parser is made to work on files with version 3. Using earlier versions can cause issues!');
    		}

    		var info:BMFontInfo = null;
    		var common:BMFontCommon = null;
    		var pages:Array<BMFontPage> = null;
    		var chars:Array<BMFontChar> = null;
    		var kerning:Array<BMFontKerning> = null;

    		// parsing blocks
    		while (bytes.position < bytes.length)
    		{
    			final blockId:BMFontBlockId = bytes.readByte();
    			switch blockId
    			{
    				case INFO: info = BMFontInfo.fromBytes(bytes);
    				case COMMON: common = BMFontCommon.fromBytes(bytes);
    				case PAGES: pages = BMFontPage.listFromBytes(bytes);
    				case CHARS: chars = BMFontChar.listFromBytes(bytes);
    				case KERNING: kerning = BMFontKerning.listFromBytes(bytes);
    			}
    		}
    		return new BMFont(info, common, pages, chars, kerning);
    	}
    public static function fromText(text:String)
    	{
    		var info:BMFontInfo = null;
    		var common:BMFontCommon = null;
    		final pages = new Array<BMFontPage>();
    		final chars = new Array<BMFontChar>();
    		final kernings = new Array<BMFontKerning>();
    		// we dont need these but they exists in the file
    		// var charCount = 0;
    		// var kerningCount = 0;

    		final lines = text.replace('\r\n', '\n').split('\n').filter((line) -> line.length > 0);
    		for (line in lines)
    		{
    			final blockType = line.substring(0, line.indexOf(' '));
    			final blockAttrs = line.substring(line.indexOf(' ') + 1);
    			switch blockType
    			{
    				case 'info': info = BMFontInfo.fromText(blockAttrs);
    				case 'common': common = BMFontCommon.fromText(blockAttrs);
    				case 'page': pages.push(BMFontPage.fromText(blockAttrs));
    				// case 'chars': charCount = Std.parseInt(blockAttrs.split("=").pop());
    				case 'char': chars.push(BMFontChar.fromText(blockAttrs));
    				// case 'kernings': kerningCount = Std.parseInt(blockAttrs.split("=").pop());
    				case 'kerning': kernings.push(BMFontKerning.fromText(blockAttrs));
    			}
    		}

    		return new BMFont(info, common, pages, chars, kernings.length > 0 ? kernings : null);
    	}
    public static function fromXml(xml:Xml)
    	{
    		final main = new BMFontXml(xml);
    		final info = BMFontInfo.fromXml(main.node.get("info"));
    		final common = BMFontCommon.fromXml(main.node.get("common"));
    		final pages = BMFontPage.listFromXml(main.node.get("pages"));
    		final chars = BMFontChar.listFromXml(main.node.get("chars"));
    		var kernings:Array<BMFontKerning> = null;

    		if (main.hasNode("kernings"))
    		{
    			kernings = BMFontKerning.listFromXml(main.node.get("kernings"));
    		}

    		return new BMFont(info, common, pages, chars, kernings);
    	}
    static function guessType(data:FlxAngelCodeAsset):BMFontFileType
    	{
    		if (data is Xml)
    		{
    			return XML(cast(data, Xml).firstElement());
    		}

    		if (data is Bytes)
    		{
    			final bytes:Bytes = cast data;
    			if (isValidBytes(bytes))
    				return BINARY(bytes);

    			return detectFromText(bytes.toString());
    		}

    		if (data is String)
    		{
    			final dataStr:String = cast data;
    			if (Assets.exists(dataStr))
    			{
    				// dataStr is a file path
    				final bytes = Assets.getBytes(dataStr);
    				if(bytes == null)
    					return detectFromText(Assets.getText(dataStr));

    				if (isValidBytes(bytes))
    					return BINARY(bytes);

    				return detectFromText(bytes.toString());
    			}
    			else
    			{
    				// dataStr is the content of a file as a string (can be xml or just plain text)
    				return detectFromText(dataStr);
    			}
    		}

    		throw 'Invalid FlxAngelCodeAsset: $data';
    	}
    static function isValidBytes(bytes:Bytes)
    	{
    		final expected = [66, 77, 70]; // 'B', 'M', 'F'
    		for (i in 0...expected.length)
    		{
    			if (bytes.get(i) != expected[i])
    				return false;
    		}

    		return true;
    	}
    function new(?info, ?common, ?pages, ?chars, ?kernings)
    	{
    		this.info = info;
    		this.common = common;
    		this.pages = pages;
    		this.chars = chars;
    		this.kernings = kernings;
    	}
    public static function parse(data:FlxAngelCodeAsset):BMFont
    	{
    		return switch guessType(data)
    		{
    			case TEXT(text): fromText(text);
    			case XML(xml): fromXml(xml);
    			case BINARY(bytes): fromBytes(bytes);
    		};
    	}
    static function safeParseXML(str:String)
    	{
    		// for js, Xml.parse throws if str is not valid XML but on desktop it just returns null
    		// This function will always return null if xml is invalid
    		try
    		{
    			var xml = Xml.parse(str);
    			return xml;
    		}
    		catch (e:Dynamic)
    		{
    			return null;
    		}
    	}
}
