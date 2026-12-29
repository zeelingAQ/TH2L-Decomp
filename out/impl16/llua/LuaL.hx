package llua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LuaL {

    static function dofile(L:cpp.RawPointer<Lua_State>, filename:cpp.ConstCharStar):Int;
    static function dostring(L:cpp.RawPointer<Lua_State>, str:cpp.ConstCharStar):Int;
    static function error(L:cpp.RawPointer<Lua_State>, fmt:cpp.ConstCharStar, args:cpp.Rest<cpp.VarArg>):Int;
    public function get_LUA_NOREF():Dynamic {
        throw new haxe.Exception("TODO llua.LuaL.get_LUA_NOREF");
    }
    public function get_LUA_REFNIL():Dynamic {
        throw new haxe.Exception("TODO llua.LuaL.get_LUA_REFNIL");
    }
    static function loadbuffer(L:cpp.RawPointer<Lua_State>, buff:cpp.ConstCharStar, sz:cpp.SizeT, name:cpp.ConstCharStar):Int;
    static function loadfile(L:cpp.RawPointer<Lua_State>, filename:cpp.ConstCharStar):Int;
    static function loadstring(L:cpp.RawPointer<Lua_State>, s:cpp.ConstCharStar):Int;
    static function newstate():cpp.RawPointer<Lua_State>;
    static function openlibs(L:cpp.RawPointer<Lua_State>):Int;
    }
    static function ref(L:cpp.RawPointer<Lua_State>, t:Int):Int;
    static function unref(L:cpp.RawPointer<Lua_State>, t:Int, ref:Int):Void;
}
