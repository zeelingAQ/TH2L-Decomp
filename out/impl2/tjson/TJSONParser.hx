package tjson;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TJSONParser {
    // ---- 字段（成员表实证，8 个）----
    public var doParse:Dynamic;
    public var doObject:Dynamic;
    public var doArray:Dynamic;
    public var convertSymbolToProperType:Dynamic;
    public var looksLikeFloat:Dynamic;
    public var looksLikeInt:Dynamic;
    public var getNextSymbol:Dynamic;
    public var defaultStringProcessor:Dynamic;

    public function convertSymbolToProperType():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.convertSymbolToProperType");
    }
    public function defaultStringProcessor():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.defaultStringProcessor");
    }
    public function doArray():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.doArray");
    }
    public function doObject():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.doObject");
    }
    public function doParse():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.doParse");
    }
    public function getNextSymbol():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.getNextSymbol");
    }
    public function looksLikeFloat():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.looksLikeFloat");
    }
    public function looksLikeInt():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.looksLikeInt");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO tjson.TJSONParser.new");
    }
}
