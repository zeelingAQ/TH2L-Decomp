package gameplay.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Countdown {
    // ---- 字段（成员表实证，3 个）----
    public var create:Dynamic;
    public var _makeSprite:Dynamic;
    public var destroy:Dynamic;

    public function _makeSprite():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Countdown._makeSprite");
    }
    public function create():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Countdown.create");
    }
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Countdown.destroy");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO gameplay.tools.Countdown.new");
    }
}
