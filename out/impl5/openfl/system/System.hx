package openfl.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class System {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.boot");
    }
    public function disposeXML():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.disposeXML");
    }
    public static function exit(code:Int):Void
    	{
    		#if ((sys || air) && !macro)
    		if (Application.current != null)
    		{
    			Application.current.onExit.dispatch(code);

    			if (Application.current.onExit.canceled)
    			{
    				return;
    			}
    		}
    		#end

    		#if sys
    		Sys.exit(code);
    		#elseif air
    		NativeApplication.nativeApplication.exit(code);
    		#end
    	}
    public static function gc():Void
    	{
    		#if (cpp || neko)
    		return Gc.run(true);
    		#elseif hl
    		return Gc.major();
    		#end
    	}
    public function get_totalMemory():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.get_totalMemory");
    }
    public function get_vmVersion():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.get_vmVersion");
    }
    public static function pause():Void
    	{
    		openfl.utils._internal.Lib.notImplemented();
    	}
    public static function resume():Void
    	{
    		openfl.utils._internal.Lib.notImplemented();
    	}
    public static function setClipboard(string:String):Void
    	{
    		#if lime
    		Clipboard.text = string;
    		#end
    	}
}
