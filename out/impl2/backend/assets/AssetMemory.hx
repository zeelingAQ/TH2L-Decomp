package backend.assets;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AssetMemory {
    // ---- 字段（成员表实证，4 个）----
    public var clearUnusedMemory:Dynamic;
    public var clearStoredMemory:Dynamic;
    public var runGC:Dynamic;
    public var destroyGraphic:Dynamic;

    public function clearStoredMemory():Dynamic {
        throw new haxe.Exception("TODO backend.assets.AssetMemory.clearStoredMemory");
    }
    public function clearUnusedMemory():Dynamic {
        throw new haxe.Exception("TODO backend.assets.AssetMemory.clearUnusedMemory");
    }
    public function destroyGraphic():Dynamic {
        throw new haxe.Exception("TODO backend.assets.AssetMemory.destroyGraphic");
    }
    public function runGC():Dynamic {
        throw new haxe.Exception("TODO backend.assets.AssetMemory.runGC");
    }
}
