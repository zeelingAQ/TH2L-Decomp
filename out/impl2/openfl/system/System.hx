package openfl.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class System {
    // ---- 字段（成员表实证，8 个）----
    public var disposeXML:Dynamic;
    public var exit:Dynamic;
    public var gc:Dynamic;
    public var pause:Dynamic;
    public var resume:Dynamic;
    public var setClipboard:Dynamic;
    public var get_totalMemory:Dynamic;
    public var get_vmVersion:Dynamic;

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
    public function gc():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.gc");
    }
    public function get_totalMemory():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.get_totalMemory");
    }
    public function get_vmVersion():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.get_vmVersion");
    }
    public function pause():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.pause");
    }
    public function resume():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.resume");
    }
    public function setClipboard():Dynamic {
        throw new haxe.Exception("TODO openfl.system.System.setClipboard");
    }
}
