package crowplexus.hscript;
// 骨架 v2（自动生成）：方法名与顺序来自官方 exe 的字符串池；字段来自成员表（get/set 校验）。
// 方法体尚未恢复，占位为 throw。

class Parser {
    // ---- 字段（成员表实证，91 个）----
    public var error:Dynamic;
    public var invalidChar:Dynamic;
    public var initParser:Dynamic;
    public var parseString:Dynamic;
    public var unexpected:Dynamic;
    public var push:Dynamic;
    public var ensure:Dynamic;
    public var ensureToken:Dynamic;
    public var maybe:Dynamic;
    public var getIdent:Dynamic;
    public var expr:Dynamic;
    public var pmin:Dynamic;
    public var pmax:Dynamic;
    public var mk:Dynamic;
    public var isBlock:Dynamic;
    public var parseFullExpr:Dynamic;
    public var parseObject:Dynamic;
    public var parseExpr:Dynamic;
    public var parseLambda:Dynamic;
    public var parseMetaArgs:Dynamic;
    public var mapCompr:Dynamic;
    public var makeUnop:Dynamic;
    public var makeBinop:Dynamic;
    public var parseStructure:Dynamic;
    public var parseExprNext:Dynamic;
    public var parseFunctionArgs:Dynamic;
    public var parseFunctionDecl:Dynamic;
    public var parsePath:Dynamic;
    public var parseType:Dynamic;
    public var parseTypeNext:Dynamic;
    public var parseExprList:Dynamic;
    public var readChar:Dynamic;
    public var readString:Dynamic;
    public var token:Dynamic;
    public var parsePreproCond:Dynamic;
    public var evalPreproCond:Dynamic;
    public var preprocess:Dynamic;
    public var skipTokens:Dynamic;
    public var tokenComment:Dynamic;
    public var constString:Dynamic;
    public var tokenString:Dynamic;
    public var pmin:Dynamic;
    public var pmax:Dynamic;
    public var error:Dynamic;
    public var invalidChar:Dynamic;
    public var initParser:Dynamic;
    public var parseString:Dynamic;
    public var unexpected:Dynamic;
    public var push:Dynamic;
    public var ensure:Dynamic;
    public var ensureToken:Dynamic;
    public var maybe:Dynamic;
    public var getIdent:Dynamic;
    public var extractIdent:Dynamic;
    public var expr:Dynamic;
    public var pmin:Dynamic;
    public var pmax:Dynamic;
    public var mk:Dynamic;
    public var isBlock:Dynamic;
    public var parseFullExpr:Dynamic;
    public var parseObject:Dynamic;
    public var parseExpr:Dynamic;
    public var parseLambda:Dynamic;
    public var parseMetaArgs:Dynamic;
    public var mapCompr:Dynamic;
    public var makeUnop:Dynamic;
    public var makeBinop:Dynamic;
    public var parseStructure:Dynamic;
    public var parseExprNext:Dynamic;
    public var parseFunctionArgs:Dynamic;
    public var parseFunctionDecl:Dynamic;
    public var parsePath:Dynamic;
    public var parseType:Dynamic;
    public var parseTypeNext:Dynamic;
    public var parseExprList:Dynamic;
    public var parseModule:Dynamic;
    public var parseMetadata:Dynamic;
    public var parseParams:Dynamic;
    public var parseModuleDecl:Dynamic;
    public var parseField:Dynamic;
    public var readChar:Dynamic;
    public var readString:Dynamic;
    public var token:Dynamic;
    public var preprocValue:Dynamic;
    public var parsePreproCond:Dynamic;
    public var evalPreproCond:Dynamic;
    public var preprocess:Dynamic;
    public var skipTokens:Dynamic;
    public var tokenComment:Dynamic;
    public var constString:Dynamic;
    public var tokenString:Dynamic;

    // ---- 方法（官方声明顺序，50 个）----
    public function boot():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.boot");
    }
    public function constString():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.constString");
    }
    public function ensure():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.ensure");
    }
    public function ensureToken():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.ensureToken");
    }
    public function error():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.error");
    }
    public function evalPreproCond():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.evalPreproCond");
    }
    public function expr():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.expr");
    }
    public function extractIdent():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.extractIdent");
    }
    public function getIdent():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.getIdent");
    }
    public function initParser():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.initParser");
    }
    public function invalidChar():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.invalidChar");
    }
    public function isBlock():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.isBlock");
    }
    public function makeBinop():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.makeBinop");
    }
    public function makeUnop():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.makeUnop");
    }
    public function mapCompr():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.mapCompr");
    }
    public function maybe():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.maybe");
    }
    public function mk():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.mk");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.new");
    }
    public function parseExpr():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseExpr");
    }
    public function parseExprList():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseExprList");
    }
    public function parseExprNext():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseExprNext");
    }
    public function parseField():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseField");
    }
    public function parseFullExpr():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseFullExpr");
    }
    public function parseFunctionArgs():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseFunctionArgs");
    }
    public function parseFunctionDecl():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseFunctionDecl");
    }
    public function parseLambda():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseLambda");
    }
    public function parseMetaArgs():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseMetaArgs");
    }
    public function parseMetadata():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseMetadata");
    }
    public function parseModule():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseModule");
    }
    public function parseModuleDecl():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseModuleDecl");
    }
    public function parseObject():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseObject");
    }
    public function parseParams():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseParams");
    }
    public function parsePath():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parsePath");
    }
    public function parsePreproCond():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parsePreproCond");
    }
    public function parseString():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseString");
    }
    public function parseStructure():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseStructure");
    }
    public function parseType():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseType");
    }
    public function parseTypeNext():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.parseTypeNext");
    }
    public function pmax():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.pmax");
    }
    public function pmin():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.pmin");
    }
    public function preprocValue():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.preprocValue");
    }
    public function preprocess():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.preprocess");
    }
    public function push():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.push");
    }
    public function readChar():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.readChar");
    }
    public function readString():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.readString");
    }
    public function skipTokens():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.skipTokens");
    }
    public function token():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.token");
    }
    public function tokenComment():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.tokenComment");
    }
    public function tokenString():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.tokenString");
    }
    public function unexpected():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.Parser.unexpected");
    }
}
