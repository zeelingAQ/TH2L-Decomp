package states.loading;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LoadingUtils {
    // ---- 字段（成员表实证，4 个）----
    public var resolveScriptPath:Dynamic;
    public var getCandidateFolders:Dynamic;
    public var listFilesInFolder:Dynamic;
    public var getScriptPathsFromFolder:Dynamic;

    public function getCandidateFolders():Dynamic {
        throw new haxe.Exception("TODO states.loading.LoadingUtils.getCandidateFolders");
    }
    public function getScriptPathsFromFolder():Dynamic {
        throw new haxe.Exception("TODO states.loading.LoadingUtils.getScriptPathsFromFolder");
    }
    public function listFilesInFolder():Dynamic {
        throw new haxe.Exception("TODO states.loading.LoadingUtils.listFilesInFolder");
    }
    public function resolveScriptPath():Dynamic {
        throw new haxe.Exception("TODO states.loading.LoadingUtils.resolveScriptPath");
    }
}
