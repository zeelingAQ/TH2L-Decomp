package gameplay.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ScriptLoader {
    // ---- 字段（成员表实证，6 个）----
    public var buildPhase1:Dynamic;
    public var buildPhase2:Dynamic;
    public var buildPhase3:Dynamic;
    public var buildFromSnapshot:Dynamic;
    public var getSongScriptFolders:Dynamic;
    public var _makeScriptTask:Dynamic;

    public function _makeScriptTask():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.ScriptLoader._makeScriptTask");
    }
    public function buildFromSnapshot():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.ScriptLoader.buildFromSnapshot");
    }
    public function buildPhase1():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.ScriptLoader.buildPhase1");
    }
    public function buildPhase2():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.ScriptLoader.buildPhase2");
    }
    public function buildPhase3():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.ScriptLoader.buildPhase3");
    }
    public function getSongScriptFolders():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.ScriptLoader.getSongScriptFolders");
    }
}
