package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DeclaredVar {

    public function new() {
    		#if haxe3
    		locals = new Map();
    		#else
    		locals = new Hash();
    		#end
    		declared = new Array();
    		resetVariables();
    		initOps();
    	}
}
