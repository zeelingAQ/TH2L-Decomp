package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ValueException {

    public function new(value:Any, ?previous:Exception, ?native:Any):Void {
    		super(#if js js.Syntax.code('String({0})', value) #else Std.string(value) #end, previous, native);
    		this.value = value;
    	}
}
