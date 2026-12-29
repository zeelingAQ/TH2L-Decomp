package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class InterpIterator {

    public inline function hasNext(): Bool {
    		return min < max;
    	}
    public inline function new(instance: Interp, expr1: Expr, expr2: Expr) {
    		var min: Dynamic = instance.expr(expr1);
    		var max: Dynamic = instance.expr(expr2);

    		if (min == null)
    			instance.error(ECustom('null should be Int'));
    		if (max == null)
    			instance.error(ECustom('null should be Int'));

    		if (Std.isOfType(min, Float) && !Std.isOfType(min, Int))
    			instance.error(ECustom('Float should be Int'));
    		if (Std.isOfType(max, Float) && !Std.isOfType(max, Int))
    			instance.error(ECustom('Float should be Int'));

    		if (!Std.isOfType(min, Int))
    			instance.error(ECustom('${Type.getClassName(Type.getClass(min))} should be Int'));
    		if (!Std.isOfType(max, Int))
    			instance.error(ECustom('${Type.getClassName(Type.getClass(max))} should be Int'));

    		this.min = min;
    		this.max = max;
    	}
    public function next():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.InterpIterator.next");
    }
}
