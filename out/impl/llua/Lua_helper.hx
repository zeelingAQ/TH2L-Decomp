package llua;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 （无底座） 的同名方法（逐字搬运，未做语义改写）。
// 命中 0 / 3，未命中 3（见文件尾 TODO）。

class Lua_helper {
    public function get_callbacks():Dynamic {
        throw new haxe.Exception("TODO Lua_helper.get_callbacks");
    }

    public function invokeCallback():Dynamic {
        throw new haxe.Exception("TODO Lua_helper.invokeCallback");
    }

    public function exceptionDetails():Dynamic {
        throw new haxe.Exception("TODO Lua_helper.exceptionDetails");
    }

}
