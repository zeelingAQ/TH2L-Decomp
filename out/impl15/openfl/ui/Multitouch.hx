package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Multitouch {

    private static function get_supportsTouchEvents():Bool;
    	private static function set_inputMode(value:MultitouchInputMode):MultitouchInputMode;
    	private static function set_mapTouchToMouse(value:Bool):Bool;
    	#end
    }
    #else
    typedef Multitouch = openfl.ui.Multitouch;
    #end
}
