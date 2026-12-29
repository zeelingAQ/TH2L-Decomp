package crowplexus.hscript;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Interp {
    // ---- 字段（成员表实证，57 个）----
    public var resetVariables:Dynamic;
    public var posInfos:Dynamic;
    public var initOps:Dynamic;
    public var setVar:Dynamic;
    public var assign:Dynamic;
    public var assignOp:Dynamic;
    public var evalAssignOp:Dynamic;
    public var increment:Dynamic;
    public var execute:Dynamic;
    public var exprReturn:Dynamic;
    public var duplicate:Dynamic;
    public var restore:Dynamic;
    public var error:Dynamic;
    public var warn:Dynamic;
    public var rethrow:Dynamic;
    public var resolve:Dynamic;
    public var getOrImportClass:Dynamic;
    public var expr:Dynamic;
    public var doWhileLoop:Dynamic;
    public var whileLoop:Dynamic;
    public var makeIterator:Dynamic;
    public var forLoop:Dynamic;
    public var isMap:Dynamic;
    public var getMapValue:Dynamic;
    public var setMapValue:Dynamic;
    public var get:Dynamic;
    public var set:Dynamic;
    public var fcall:Dynamic;
    public var call:Dynamic;
    public var cnew:Dynamic;
    public var resetVariables:Dynamic;
    public var posInfos:Dynamic;
    public var initOps:Dynamic;
    public var setVar:Dynamic;
    public var assign:Dynamic;
    public var assignOp:Dynamic;
    public var evalAssignOp:Dynamic;
    public var increment:Dynamic;
    public var execute:Dynamic;
    public var exprReturn:Dynamic;
    public var duplicate:Dynamic;
    public var restore:Dynamic;
    public var error:Dynamic;
    public var rethrow:Dynamic;
    public var resolve:Dynamic;
    public var expr:Dynamic;
    public var doWhileLoop:Dynamic;
    public var whileLoop:Dynamic;
    public var makeIterator:Dynamic;
    public var forLoop:Dynamic;
    public var getMapValue:Dynamic;
    public var setMapValue:Dynamic;
    public var get:Dynamic;
    public var set:Dynamic;
    public var fcall:Dynamic;
    public var call:Dynamic;
    public var cnew:Dynamic;

    public function assign():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.assign");
    }
    public function assignOp():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.assignOp");
    }
    public function call():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.call");
    }
    public function cnew():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.cnew");
    }
    public function doWhileLoop():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.doWhileLoop");
    }
    public function duplicate():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.duplicate");
    }
    public function error():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.error");
    }
    public function evalAssignOp():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.evalAssignOp");
    }
    public function execute():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.execute");
    }
    public function expr():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.expr");
    }
    public function exprReturn():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.exprReturn");
    }
    public function fcall():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.fcall");
    }
    public function forLoop():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.forLoop");
    }
    override function get(o:Dynamic, f:String):Dynamic
    	{
    		if (o == null)
    			error(EInvalidAccess(f));
    		return Reflect.getProperty(o, f);
    	}
    public function getMapValue():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.getMapValue");
    }
    public function getOrImportClass():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.getOrImportClass");
    }
    public function increment():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.increment");
    }
    public function initOps():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.initOps");
    }
    public function isMap():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.isMap");
    }
    public function makeIterator():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.makeIterator");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.new");
    }
    public function posInfos():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.posInfos");
    }
    public function resetVariables():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.resetVariables");
    }
    public function resolve():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.resolve");
    }
    public function restore():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.restore");
    }
    public function rethrow():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.rethrow");
    }
    override function set(o:Dynamic, f:String, v:Dynamic):Dynamic
    	{
    		if (o == null)
    			error(EInvalidAccess(f));
    		Reflect.setProperty(o, f, v);
    		return v;
    	}
    public function setMapValue():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.setMapValue");
    }
    public function setVar():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.setVar");
    }
    public function warn():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.warn");
    }
    public function whileLoop():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Interp.whileLoop");
    }
}
