package flixel.graphics.frames.bmfont;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BMFontKerning {

    static function fromText(kerningText:String):BMFontKerning
    	{
    		var first:Int = -1;
    		var second:Int = -1;
    		var amount:Int = -1;
    		BMFontUtil.forEachAttribute(kerningText, 
    			function(key:String, value:UnicodeString)
    			{
    				switch key
    				{
    					case 'first': first = Std.parseInt(value);
    					case 'second': second = Std.parseInt(value);
    					case 'amount': amount = Std.parseInt(value);
    					// default: FlxG.log.warn('Unexpected font char attribute: $key=$value');
    				}
    			}
    		);
    		return new BMFontKerning(first, second, amount);
    	}
    static function fromXml(kerningNode:BMFontXml):BMFontKerning
    	{
    		return
    		{
    			first: kerningNode.att.int("first"),
    			second: kerningNode.att.int("second"),
    			amount: kerningNode.att.int("amount")
    		}
    	}
    static function listFromBytes(bytes:BytesInput)
    	{
    		var blockSize = bytes.readInt32();
    		final kernings = new Array<BMFontKerning>();
    		while (blockSize > 0)
    		{
    			final kerning:BMFontKerning =
    			{
    				first: bytes.readInt32(),
    				second: bytes.readInt32(),
    				amount: bytes.readInt16()
    			};
    			kernings.push(kerning);
    			blockSize -= 10;// 4 + 4 + 2
    		}
    		return kernings;
    	}
    static function listFromXml(kerningsNode:BMFontXml):Array<BMFontKerning>
    	{
    		final kernings = kerningsNode.nodes("kerning");
    		return [ for (pair in kernings) fromXml(pair) ];
    	}
    public inline function new(first = -1, second = -1, amount = 0)
    	{
    		this.first = first;
    		this.second = second;
    		this.amount = amount;
    	}
}
