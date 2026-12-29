package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Mouse {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Mouse.boot");
    }
    public function get_cursor():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Mouse.get_cursor");
    }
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
    public function set_cursor():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Mouse.set_cursor");
    }
    public static function show():Void
    	{
    		__hidden = false;

    		var cacheCursor = __cursor;
    		__cursor = null;
    		cursor = cacheCursor;
    	}
}
