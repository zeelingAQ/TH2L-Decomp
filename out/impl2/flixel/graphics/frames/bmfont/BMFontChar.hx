package flixel.graphics.frames.bmfont;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BMFontChar {
    // ---- 字段（成员表实证，12 个）----
    public var fromXml:Dynamic;
    public var listFromXml:Dynamic;
    public var fromText:Dynamic;
    public var listFromBytes:Dynamic;
    public var fromXml:Dynamic;
    public var listFromXml:Dynamic;
    public var fromText:Dynamic;
    public var listFromBytes:Dynamic;
    public var fromXml:Dynamic;
    public var listFromXml:Dynamic;
    public var fromText:Dynamic;
    public var listFromBytes:Dynamic;

    static function fromText(kerningText:String):BMFontChar
    	{
    		var id:Int = -1;
    		var x:Int = -1;
    		var y:Int = -1;
    		var width:Int = 0;
    		var height:Int = 0;
    		var xoffset:Int = 0;
    		var yoffset:Int = 0;
    		var xadvance:Int = 0;
    		var page:Int = -1;
    		var chnl:Int = -1;
    		var letter:String = null;

    		BMFontUtil.forEachAttribute(kerningText, 
    			function(key:String, value:UnicodeString)
    			{
    				switch key
    				{
    					case 'id': id = Std.parseInt(value);
    					case 'x': x = Std.parseInt(value);
    					case 'y': y = Std.parseInt(value);
    					case 'width': width = Std.parseInt(value);
    					case 'height': height = Std.parseInt(value);
    					case 'xoffset': xoffset = Std.parseInt(value);
    					case 'yoffset': yoffset = Std.parseInt(value);
    					case 'xadvance': xadvance = Std.parseInt(value);
    					case 'page': page = Std.parseInt(value);
    					case 'chnl': chnl = Std.parseInt(value);
    					case 'letter': letter = value;
    					default: FlxG.log.warn('Unexpected font char attribute: $key=$value');
    				}
    			}
    		);

    		return
    		{
    			id: id,
    			x: x,
    			y: y,
    			width: width,
    			height: height,
    			xoffset: xoffset,
    			yoffset: yoffset,
    			xadvance: xadvance,
    			page: page,
    			chnl: chnl,
    			letter: letter
    		};
    	}
    static inline function fromXml(charNode:BMFontXml):BMFontChar
    	{
    		return {
    			id: charNode.att.int("id"),
    			x: charNode.att.int("x"),
    			y: charNode.att.int("y"),
    			width: charNode.att.int("width"),
    			height: charNode.att.int("height"),
    			xoffset: charNode.att.intSafe("xoffset", 0),
    			yoffset: charNode.att.intSafe("yoffset", 0),
    			xadvance: charNode.att.intSafe("xadvance", 0),
    			page: charNode.att.intSafe("page", -1),
    			chnl: charNode.att.intSafe("chnl", -1),
    			letter: charNode.att.stringSafe("letter")
    		};
    	}
    static function listFromBytes(bytes:BytesInput):Array<BMFontChar>
    	{
    		var blockSize = bytes.readInt32();
    		final chars = new Array<BMFontChar>();
    		while (blockSize > 0)
    		{
    			final char:BMFontChar = {
    				id: bytes.readInt32(),
    				x: bytes.readInt16(),
    				y: bytes.readInt16(),
    				width: bytes.readInt16(),
    				height: bytes.readInt16(),
    				xoffset: bytes.readInt16(),
    				yoffset: bytes.readInt16(),
    				xadvance: bytes.readInt16(),
    				page: bytes.readByte(),
    				chnl: bytes.readByte()
    			};
    			chars.push(char);
    			blockSize -= 20;
    		}
    		return chars;
    	}
    static function listFromXml(charsNode:BMFontXml):Array<BMFontChar>
    	{
    		final chars = charsNode.nodes("char");
    		return [ for (char in chars) fromXml(char) ];
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.bmfont.BMFontChar.new");
    }
}
