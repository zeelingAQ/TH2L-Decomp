package haxe.format;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class JsonParser {
    // ---- 字段（成员表实证，5 个）----
    public var doParse:Dynamic;
    public var parseRec:Dynamic;
    public var parseString:Dynamic;
    public var invalidChar:Dynamic;
    public var invalidNumber:Dynamic;

    public function doParse():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonParser.doParse");
    }
    public function invalidChar():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonParser.invalidChar");
    }
    public function invalidNumber():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonParser.invalidNumber");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonParser.new");
    }
    public function parseRec():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonParser.parseRec");
    }
    public function parseString():Dynamic {
        throw new haxe.Exception("TODO haxe.format.JsonParser.parseString");
    }
}
