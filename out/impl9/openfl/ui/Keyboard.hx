package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Keyboard {

    public function __convertKeyCode():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Keyboard.__convertKeyCode");
    }
    public function __getCharCode():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Keyboard.__getCharCode");
    }
    public function __getKeyLocation():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Keyboard.__getKeyLocation");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.Keyboard.boot");
    }
    public static function isAccessible():Bool
    	{
    		// default browser security restrictions are always enforced
    		return false;
    	}
}
