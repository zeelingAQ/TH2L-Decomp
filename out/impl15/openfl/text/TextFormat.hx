package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TextFormat {

    @:noCompletion private function __merge(format:TextFormat):Void
    	{
    		if (format.font != null && format.font.length > 0) font = format.font;
    		if (format.size != null) size = format.size;
    		if (format.color != null) color = format.color;
    		if (format.bold != null) bold = format.bold;
    		if (format.italic != null) italic = format.italic;
    		if (format.underline != null) underline = format.underline;
    		if (format.url != null) url = format.url;
    		if (format.target != null) target = format.target;
    		if (format.align != null) align = format.align;
    		if (format.leftMargin != null) leftMargin = format.leftMargin;
    		if (format.rightMargin != null) rightMargin = format.rightMargin;
    		if (format.indent != null) indent = format.indent;
    		if (format.leading != null) leading = format.leading;
    		if (format.blockIndent != null) blockIndent = format.blockIndent;
    		if (format.bullet != null) bullet = format.bullet;
    		if (format.kerning != null) kerning = format.kerning;
    		if (format.letterSpacing != null) letterSpacing = format.letterSpacing;
    		if (format.tabStops != null) tabStops = format.tabStops;

    		if (format.strikethrough != null) strikethrough = format.strikethrough;

    		if (format.__ascent != null) __ascent = format.__ascent;
    		if (format.__descent != null) __descent = format.__descent;
    	}
    @:noCompletion private function __toCacheKey():String
    	{
    		return __cacheKey = '$font$size$bold$italic$letterSpacing';
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextFormat.boot");
    }
    @:dox(hide) @:noCompletion public function clone():TextFormat
    	{
    		var newFormat = new TextFormat(font, size, color, bold, italic, underline, url, target);

    		newFormat.align = align;
    		newFormat.leftMargin = leftMargin;
    		newFormat.rightMargin = rightMargin;
    		newFormat.indent = indent;
    		newFormat.leading = leading;

    		newFormat.blockIndent = blockIndent;
    		newFormat.bullet = bullet;
    		newFormat.kerning = kerning;
    		newFormat.letterSpacing = letterSpacing;
    		newFormat.tabStops = tabStops;

    		newFormat.strikethrough = strikethrough;

    		newFormat.__ascent = __ascent;
    		newFormat.__descent = __descent;

    		return newFormat;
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
