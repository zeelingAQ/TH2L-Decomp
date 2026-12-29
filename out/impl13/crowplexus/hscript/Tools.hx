package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tools {

    public static inline function expr(e: Expr): ExprDef {
    		return #if hscriptPos e.e #else e #end;
    	}
    public static function getClass(name: String): Dynamic {
    		var c: Dynamic = Type.resolveClass(name);
    		if (c == null) // try importing as enum
    			try
    				c = Type.resolveEnum(name);

    		if (c == null) {
    			// lastly try removing any inner class from it
    			// this allows you to import stuff like
    			// flixel.text.FlxText.FlxTextBorderStyle
    			// without the script crashing immediately
    			var className = removeInnerClass(name);
    			if (className != name) {
    				c = Type.resolveClass(className);
    				if (c == null)
    					c = Type.resolveEnum(className);
    			}
    		}
    		return c;
    	}
    public static function iter(e: Expr, f: Expr->Void) {
    		switch (expr(e)) {
    			case EConst(_), EIdent(_):
    			case EVar(_, _, e, _):
    				if (e != null)
    					f(e);
    			case EParent(e):
    				f(e);
    			case EBlock(el):
    				for (e in el)
    					f(e);
    			case EField(e, _):
    				f(e);
    			case EBinop(_, e1, e2):
    				f(e1);
    				f(e2);
    			case EUnop(_, _, e):
    				f(e);
    			case ECall(e, args):
    				f(e);
    				for (a in args)
    					f(a);
    			case EIf(c, e1, e2):
    				f(c);
    				f(e1);
    				if (e2 != null)
    					f(e2);
    			case EWhile(c, e):
    				f(c);
    				f(e);
    			case EDoWhile(c, e):
    				f(c);
    				f(e);
    			case EFor(_, it, e):
    				f(it);
    				f(e);
    			case EBreak, EContinue:
    			case EFunction(_, e, _, _):
    				f(e);
    			case EReturn(e):
    				if (e != null)
    					f(e);
    			case EArray(e, i):
    				f(e);
    				f(i);
    			case EArrayDecl(el):
    				for (e in el)
    					f(e);
    			case ENew(_, el):
    				for (e in el)
    					f(e);
    			case EThrow(e):
    				f(e);
    			case ETry(e, _, _, c):
    				f(e);
    				f(c);
    			case EObject(fl):
    				for (fi in fl)
    					f(fi.e);
    			case ETernary(c, e1, e2):
    				f(c);
    				f(e1);
    				f(e2);
    			case ESwitch(e, cases, def):
    				f(e);
    				for (c in cases) {
    					for (v in c.values)
    						f(v);
    					f(c.expr);
    				}
    				if (def != null)
    					f(def);
    			case EMeta(name, args, e):
    				if (args != null)
    					for (a in args)
    						f(a);
    				f(e);
    			case ECheckType(e, _):
    				f(e);
    			default:
    		}
    	}
    public inline static function last(arr: Array<String>): String
    		return arr[arr.length - 1];

    	public static function isIterable(v: Dynamic): Bool {
    		// TODO: test for php and lua, they might have issues with this check
    		return v != null && v.iterator != null;
    	}
    public static function map(e: Expr, f: Expr->Expr) {
    		var edef = switch (expr(e)) {
    			case EConst(_), EIdent(_), EBreak, EContinue: expr(e);
    			case EVar(n, t, e, c): EVar(n, t, if (e != null) f(e) else null, c);
    			case EParent(e): EParent(f(e));
    			case EBlock(el): EBlock([for (e in el) f(e)]);
    			case EField(e, fi, s): EField(f(e), fi, s);
    			case EBinop(op, e1, e2): EBinop(op, f(e1), f(e2));
    			case EUnop(op, pre, e): EUnop(op, pre, f(e));
    			case ECall(e, args): ECall(f(e), [for (a in args) f(a)]);
    			case EIf(c, e1, e2): EIf(f(c), f(e1), if (e2 != null) f(e2) else null);
    			case EWhile(c, e): EWhile(f(c), f(e));
    			case EDoWhile(c, e): EDoWhile(f(c), f(e));
    			case EFor(v, it, e): EFor(v, f(it), f(e));
    			case EFunction(args, e, name, t): EFunction(args, f(e), name, t);
    			case EReturn(e): EReturn(if (e != null) f(e) else null);
    			case EArray(e, i): EArray(f(e), f(i));
    			case EArrayDecl(el): EArrayDecl([for (e in el) f(e)]);
    			case ENew(cl, el): ENew(cl, [for (e in el) f(e)]);
    			case EThrow(e): EThrow(f(e));
    			case ETry(e, v, t, c): ETry(f(e), v, t, f(c));
    			case EObject(fl): EObject([for (fi in fl) {name: fi.name, e: f(fi.e)}]);
    			case ETernary(c, e1, e2): ETernary(f(c), f(e1), f(e2));
    			case ESwitch(e, cases, def): ESwitch(f(e), [
    					for (c in cases)
    						{values: [for (v in c.values) f(v)], expr: f(c.expr), ifExpr: f(c.ifExpr)}
    				], def == null ? null : f(def));
    			case EMeta(name, args, e): EMeta(name, args == null ? null : [for (a in args) f(a)], f(e));
    			case ECheckType(e, t): ECheckType(f(e), t);
    			default: #if hscriptPos e.e #else e #end;
    		}
    		return mk(edef, e);
    	}
    public static inline function mk(e: ExprDef, p: Expr) {
    		#if hscriptPos
    		return {
    			e: e,
    			pmin: p.pmin,
    			pmax: p.pmax,
    			origin: p.origin,
    			line: p.line
    		};
    		#else
    		return e;
    		#end
    	}
}
