package flixel.graphics.frames.bmfont;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BMFontUtil {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.frames.bmfont.BMFontUtil.boot");
    }
    public static function forEachAttribute(text:UnicodeString, callback:(key:String, value:UnicodeString)->Void)
    	{
    		var index = 0;
    		while (attFinder.match(text.substr(index)))
    		{
    			final key = attFinder.matched(1);
    			final value = attFinder.matched(4);
    			callback(key, value);

    			final nextIndex = text.length - attFinder.matchedRight().length;
    			if (nextIndex == index)
    				throw 'Error parsing text: $text';
    			index = nextIndex;
    		}
    	}
}
