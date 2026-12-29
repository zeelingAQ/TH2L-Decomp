package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Stage3D {

    public function __createContext():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__createContext");
    }
    public function __dispatchCreate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__dispatchCreate");
    }
    @:noCompletion private function __dispatchError():Void
    	{
    		__contextRequested = false;
    		dispatchEvent(new ErrorEvent(ErrorEvent.ERROR, false, false, "Context3D not available"));
    	}
    public function __lostContext():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__lostContext");
    }
    public function __resize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage3D.__resize");
    }
    @:noCompletion private function __restoreContext():Void
    	{
    		__contextLost = false;
    		__createContext();
    	}
    private function get_x():Float;
    	private function get_y():Float;
    	private function set_visible(value:Bool):Bool;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
    private function get_y():Float;
    	private function set_visible(value:Bool):Bool;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
    public function new() {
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
    private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
    private function set_y(value:Float):Float;
    	#end
    }
    #else
    typedef Stage3D = openfl.display.Stage3D;
    #end
}
