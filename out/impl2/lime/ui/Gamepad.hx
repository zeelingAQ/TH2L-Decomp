package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Gamepad {
    // ---- 字段（成员表实证，8 个）----
    public var __connect:Dynamic;
    public var __disconnect:Dynamic;
    public var rumble:Dynamic;
    public var get_guid:Dynamic;
    public var get_name:Dynamic;
    public var addMappings:Dynamic;
    public var __connect:Dynamic;
    public var __disconnect:Dynamic;

    public function __connect():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.__connect");
    }
    public function __disconnect():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.__disconnect");
    }
    public static function addMappings(mappings:Array<String>):Void
    	{
    		#if (lime_cffi && !macro)
    		#if hl
    		var _mappings = new hl.NativeArray<String>(mappings.length);
    		for (i in 0...mappings.length)
    			_mappings[i] = mappings[i];
    		var mappings = _mappings;
    		#end
    		NativeCFFI.lime_gamepad_add_mappings(mappings);
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.boot");
    }
    public function get_guid():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.get_guid");
    }
    public function get_name():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.get_name");
    }
    public function new(id:Int)
    	{
    		this.id = id;
    		connected = true;
    	}
    public function rumble():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.rumble");
    }
}
