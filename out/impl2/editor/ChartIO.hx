package editor;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ChartIO {
    // ---- 字段（成员表实证，6 个）----
    public var importPsychJson:Dynamic;
    public var exportPsychJson:Dynamic;
    public var loadSongChart:Dynamic;
    public var readJsonFile:Dynamic;
    public var writeJsonFile:Dynamic;
    public var _getBpmAtTime:Dynamic;

    public function _getBpmAtTime():Dynamic {
        throw new haxe.Exception("TODO editor.ChartIO._getBpmAtTime");
    }
    public function exportPsychJson():Dynamic {
        throw new haxe.Exception("TODO editor.ChartIO.exportPsychJson");
    }
    public function importPsychJson():Dynamic {
        throw new haxe.Exception("TODO editor.ChartIO.importPsychJson");
    }
    public function loadSongChart():Dynamic {
        throw new haxe.Exception("TODO editor.ChartIO.loadSongChart");
    }
    public function readJsonFile():Dynamic {
        throw new haxe.Exception("TODO editor.ChartIO.readJsonFile");
    }
    public function writeJsonFile():Dynamic {
        throw new haxe.Exception("TODO editor.ChartIO.writeJsonFile");
    }
}
