package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class InteractiveObject {

    public function __allowMouseFocus():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.__allowMouseFocus");
    }
    public function __getInteractive():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.__getInteractive");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.__hitTest");
    }
    public function __tabTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.__tabTest");
    }
    public function get_tabEnabled():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.get_tabEnabled");
    }
    public function get_tabIndex():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.get_tabIndex");
    }
    public function new()
    	{
    		super();

    		doubleClickEnabled = false;
    		mouseEnabled = true;
    		needsSoftKeyboard = false;
    		__tabEnabled = null;
    		__tabIndex = -1;
    	}
    public function requestSoftKeyboard():Bool
    	{
    		openfl.utils._internal.Lib.notImplemented();
    		return false;
    	}
    public function set_tabEnabled():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.set_tabEnabled");
    }
    public function set_tabIndex():Dynamic {
        throw new haxe.Exception("TODO openfl.display.InteractiveObject.set_tabIndex");
    }
}
