package flixel.graphics.frames.bmfont;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BMFontPage {

    static function fromText(pageText:String)
    	{
    		var id = -1;
    		var file:String = null;
    		BMFontUtil.forEachAttribute(pageText, 
    			function(key:String, value:String)
    			{
    				switch key
    				{
    					case 'id': id = Std.parseInt(value);
    					case 'file': file = value;
    					default: FlxG.log.warn('Unexpected font char attribute: $key=$value');
    				}
    			}
    		);
    		return new BMFontPage(id, file);
    	}
    static function fromXml(pageNode:BMFontXml):BMFontPage
    	{
    		return
    		{
    			id: pageNode.att.int("id"),
    			file: pageNode.att.string("file")
    		}
    	}
    static function listFromBytes(bytes:BytesInput)
    	{
    		var blockSize = bytes.readInt32();
    		final pages = new Array<BMFontPage>();

    		var i = 0;
    		while (blockSize > 0)
    		{
    			final bytesBuf = new BytesBuffer();
    			var curByte = bytes.readByte();
    			while (curByte != 0)
    			{
    				bytesBuf.addByte(curByte);
    				curByte = bytes.readByte();
    			}
    			final pageName = bytesBuf.getBytes().toString();
    			pages.push({id: i, file: pageName});
    			blockSize -= pageName.length + 1;
    			i++;
    		}

    		return pages;
    	}
    static function listFromXml(pagesNode:BMFontXml):Array<BMFontPage>
    	{
    		final pages = pagesNode.nodes("page");
    		return [for (page in pages) fromXml(page) ];
    	}
    public inline function new(id, file)
    	{
    		this.id = id;
    		this.file = file;
    	}
}
