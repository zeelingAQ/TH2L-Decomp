package flixel.system.debug;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DebuggerUtil {
    // ---- 字段（成员表实证，3 个）----
    public var createTextField:Dynamic;
    public var initTextField:Dynamic;
    public var fixSize:Dynamic;

    public static function createTextField(X:Float = 0, Y:Float = 0, Color:FlxColor = FlxColor.WHITE, Size:Int = 12):TextField
    	{
    		return initTextField(new TextField(), X, Y, Color, Size);
    	}
    static function fixSize(bitmapData:BitmapData):BitmapData
    	{
    		#if html5 // dirty hack for openfl/openfl#682
    		Reflect.setProperty(bitmapData, "width", 11);
    		Reflect.setProperty(bitmapData, "height", 11);
    		#end

    		return bitmapData;
    	}
    public function initTextField():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.DebuggerUtil.initTextField");
    }
}
