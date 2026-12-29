package llua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Lua_helper {
    // ---- 字段（成员表实证，2 个）----
    public var get_callbacks:Dynamic;
    public var exceptionDetails:Dynamic;

    public function __default_trace():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.__default_trace");
    }
    public function add_callback():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.add_callback");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.boot");
    }
    public function callback_handler():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.callback_handler");
    }
    public function exceptionDetails():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.exceptionDetails");
    }
    public function get_callbacks():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.get_callbacks");
    }
    public function invokeCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.invokeCallback");
    }
    public function register_hxtrace():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.register_hxtrace");
    }
    public function remove_callback():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.remove_callback");
    }
}
