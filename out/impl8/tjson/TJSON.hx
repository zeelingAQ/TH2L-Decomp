package tjson;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TJSON {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSON.boot");
    }
    public static function encode(obj:Dynamic, ?style:Dynamic = null, useCache:Bool = true):String {
    		var t = new TJSONEncoder(useCache);
    		return t.doEncode(obj, style);
    	}
    public static function parse(json:String, ?fileName:String = "JSON Data", ?stringProcessor:String->Dynamic = null):Dynamic {
    		var t = new TJSONParser(json, fileName, stringProcessor);
    		return t.doParse();
    	}
}
