package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TextFormat {

    public function __merge():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextFormat.__merge");
    }
    @:noCompletion private function __toCacheKey():String
    	{
    		return __cacheKey = '$font$size$bold$italic$letterSpacing';
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextFormat.boot");
    }
    public function clone():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextFormat.clone");
    }
    public function new(font:String = null, size:Null<Int> = null, color:Null<Int> = null, bold:Null<Bool> = null, italic:Null<Bool> = null,
    			underline:Null<Bool> = null, url:String = null, target:String = null, align:TextFormatAlign = null, leftMargin:Null<Int> = null,
    			rightMargin:Null<Int> = null, indent:Null<Int> = null, leading:Null<Int> = null)
    	{
    		this.font = font;
    		this.size = size;
    		this.color = color;
    		this.bold = bold;
    		this.italic = italic;
    		this.underline = underline;
    		this.url = url;
    		this.target = target;
    		this.align = align;
    		this.leftMargin = leftMargin;
    		this.rightMargin = rightMargin;
    		this.indent = indent;
    		this.leading = leading;
    	}
}
