package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Stage3D {

    public function __createContext():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__createContext");
    }
    public function __dispatchCreate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__dispatchCreate");
    }
    public function __dispatchError():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__dispatchError");
    }
    public function __lostContext():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__lostContext");
    }
    public function __resize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__resize");
    }
    public function __restoreContext():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__restoreContext");
    }
    public function get_x():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.get_x");
    }
    public function get_y():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.get_y");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.new");
    }
    public function requestContext3D(context3DRenderMode:Context3DRenderMode = AUTO, profile:Context3DProfile = BASELINE):Void
    	{
    		if (__contextLost)
    		{
    			__contextRequested = true;
    			return;
    		}

    		if (context3D != null)
    		{
    			__contextRequested = true;
    			Timer.delay(__dispatchCreate, 1);
    		}
    		else if (!__contextRequested)
    		{
    			__contextRequested = true;
    			Timer.delay(__createContext, 1);
    		}
    	}
    public function requestContext3DMatchingProfiles(profiles:Vector<Context3DProfile>):Void
    	{
    		requestContext3D();
    	}
    public function set_x():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.set_x");
    }
    public function set_y():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.set_y");
    }
}
