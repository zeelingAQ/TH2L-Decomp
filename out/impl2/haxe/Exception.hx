package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Exception {
    // ---- 字段（成员表实证，12 个）----
    public var toString:Dynamic;
    public var details:Dynamic;
    public var get_message:Dynamic;
    public var toString:Dynamic;
    public var details:Dynamic;
    public var __shiftStack:Dynamic;
    public var __unshiftStack:Dynamic;
    public var get_message:Dynamic;
    public var get_previous:Dynamic;
    public var get_stack:Dynamic;
    public var message:Dynamic;
    public var toString:Dynamic;

    public function __shiftStack():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.__shiftStack");
    }
    public function __unshiftStack():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.__unshiftStack");
    }
    public function caught():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.caught");
    }
    public function details():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.details");
    }
    public function get_message():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.get_message");
    }
    public function get_previous():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.get_previous");
    }
    public function get_stack():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.get_stack");
    }
    public function new(code:Int)
    	{
    		super();
    		this.code = code;
    	}
    override public function toString():String
    	{
    		return 'InvalidCodePoint(code: $code)';
    	}
}
