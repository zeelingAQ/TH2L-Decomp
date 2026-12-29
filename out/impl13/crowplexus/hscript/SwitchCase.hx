package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SwitchCase {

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
