package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Mouse {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Mouse.boot");
    }
    private static function get_cursor():MouseCursor;
    	private static function get_supportsCursor():Bool;
    	private static function get_supportsNativeCursor():Bool;
    	private static function set_cursor(value:MouseCursor):MouseCursor;
    	#end
    }
    #else
    typedef Mouse = openfl.ui.Mouse;
    #end
    public static function hide():Void
    	{
    		__hidden = true;

    		#if lime
    		for (window in Application.current.windows)
    		{
    			window.cursor = null;
    		}
    		#end
    	}
    private static function set_cursor(value:MouseCursor):MouseCursor;
    	#end
    }
    #else
    typedef Mouse = openfl.ui.Mouse;
    #end
    public static function show():Void
    	{
    		__hidden = false;

    		var cacheCursor = __cursor;
    		__cursor = null;
    		cursor = cacheCursor;
    	}
}
