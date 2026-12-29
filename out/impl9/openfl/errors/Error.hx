package openfl.errors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Error {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.errors.Error.boot");
    }
    public function getStackTrace():String
    	{
    		// as in Flash, the error itself first, then the stack, which a release build may not have
    		return toString() + CallStack.toString(CallStack.exceptionStack());
    	}
    public function new(e, pmin, pmax, origin, line) {
    		this.e = e;
    		this.pmin = pmin;
    		this.pmax = pmax;
    		this.origin = origin;
    		this.line = line;
    	}
    public function toString(): String {
    		return Std.string({
    			e: e,
    			pmin: pmin,
    			pmax: pmax,
    			origin: origin,
    			line: line
    		});
    	}
}
