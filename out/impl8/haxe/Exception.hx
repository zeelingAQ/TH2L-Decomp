package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Exception {
    // ---- 字段（成员表实证，1 个）----
    public var message:Dynamic;

    inline function __shiftStack():Void {
    		__skipStack++;
    	}
    inline function __unshiftStack():Void {
    		__skipStack--;
    	}
    static function caught(value:Any):Exception {
    		if(Std.isOfType(value, Exception)) {
    			return value;
    		} else if(Std.isOfType(value, BaseException)) {
    			return new Exception(UBuiltins.str(value), null, value);
    		} else {
    			return new ValueException(value, null, value);
    		}
    	}
    public function details():String {
    		return inline CallStack.exceptionToString(this);
    	}
    public function get_message():Dynamic {
        return message;
    }
    public function get_previous():Dynamic {
        throw new haxe.Exception("TODO haxe.Exception.get_previous");
    }
    private function get_stack():CallStack;
    	private function set_stack(stack:CallStack):CallStack;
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
