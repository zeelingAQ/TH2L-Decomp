package lime.text.harfbuzz;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HB {

    public static function shape(font:HBFont, buffer:HBBuffer, features:Array<HBFeature> = null):Void
    	{
    		#if (lime_cffi && lime_harfbuzz && !macro)
    		NativeCFFI.lime_hb_shape(font, buffer, #if hl null #else features #end);
    		#end
    	}
}
