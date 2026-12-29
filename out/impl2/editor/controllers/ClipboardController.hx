package editor.controllers;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ClipboardController {
    // ---- 字段（成员表实证，5 个）----
    public var hasContent:Dynamic;
    public var copy:Dynamic;
    public var cut:Dynamic;
    public var paste:Dynamic;
    public var _fillBuffer:Dynamic;

    public function _fillBuffer():Dynamic {
        throw new haxe.Exception("TODO editor.controllers.ClipboardController._fillBuffer");
    }
    public function copy():Dynamic {
        throw new haxe.Exception("TODO editor.controllers.ClipboardController.copy");
    }
    public function cut():Dynamic {
        throw new haxe.Exception("TODO editor.controllers.ClipboardController.cut");
    }
    public function hasContent():Dynamic {
        throw new haxe.Exception("TODO editor.controllers.ClipboardController.hasContent");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO editor.controllers.ClipboardController.new");
    }
    public function paste():Dynamic {
        throw new haxe.Exception("TODO editor.controllers.ClipboardController.paste");
    }
}
