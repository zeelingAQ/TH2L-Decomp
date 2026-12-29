package gameplay.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Actions {
    // ---- 字段（成员表实证，6 个）----
    public var openPauseMenu:Dynamic;
    public var resetRPC:Dynamic;
    public var openChartEditor:Dynamic;
    public var openCharacterEditor:Dynamic;
    public var quickRestart:Dynamic;
    public var _restoreRawSongDataForChartEditor:Dynamic;

    public function _restoreRawSongDataForChartEditor():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Actions._restoreRawSongDataForChartEditor");
    }
    public function openCharacterEditor():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Actions.openCharacterEditor");
    }
    public function openChartEditor():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Actions.openChartEditor");
    }
    public function openPauseMenu():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Actions.openPauseMenu");
    }
    public function quickRestart():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Actions.quickRestart");
    }
    public function resetRPC():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Actions.resetRPC");
    }
}
