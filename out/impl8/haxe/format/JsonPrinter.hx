package haxe.format;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class JsonPrinter {

    public function classString():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonPrinter.classString");
    }
    public function fieldsString():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonPrinter.fieldsString");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonPrinter.new");
    }
    static public function print(o:Dynamic, ?replacer:(key:Dynamic, value:Dynamic) -> Dynamic, ?space:String):String {
    		var printer = new JsonPrinter(replacer, space);
    		printer.write("", o);
    		return printer.buf.toString();
    	}
    public function quote():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonPrinter.quote");
    }
    public function write():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonPrinter.write");
    }
}
