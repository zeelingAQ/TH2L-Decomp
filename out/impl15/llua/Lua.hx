package llua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Lua {

    public function add_callback_function():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.add_callback_function");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.boot");
    }
    static function call(L:cpp.RawPointer<Lua_State>, nargs:Int, nresults:Int):Void;
    static function checkstack(L:cpp.RawPointer<Lua_State>, sz:Int):Int;
    static function close(L:cpp.RawPointer<Lua_State>):Void;
    static function concat(L:cpp.RawPointer<Lua_State>, n:Int):Void;
    public function createDispatchCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.createDispatchCallback");
    }
    static function createtable(L:cpp.RawPointer<Lua_State>, narr:Int, nrec:Int):Void;
    public function defaultCallbackHandler():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.defaultCallbackHandler");
    }
    public function defaultCallbacksFunction():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.defaultCallbacksFunction");
    }
    public function dispatchBoundCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.dispatchBoundCallback");
    }
    static function equal(L:cpp.RawPointer<Lua_State>, idx1:Int, idx2:Int):Int;
    static function error(L:cpp.RawPointer<Lua_State>):Int;
    static function gc(L:cpp.RawPointer<Lua_State>, what:Int, data:Int):Int;
    static function getfield(L:cpp.RawPointer<Lua_State>, idx:Int, k:cpp.ConstCharStar):Int;
    static function getglobal(L:cpp.RawPointer<Lua_State>, s:cpp.ConstCharStar):Int;
    static function gettable(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function gettop(L:cpp.RawPointer<Lua_State>):Int;
    public function init_callbacks():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.init_callbacks");
    }
    static function insert(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function isboolean(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function iscfunction(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function isfunction(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function islightuserdata(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function isnil(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function isnone(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function isnoneornil(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function isnumber(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function isstring(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function istable(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function isthread(L:cpp.RawPointer<Lua_State>, n:Int):Int;
    static function isuserdata(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function lessthan(L:cpp.RawPointer<Lua_State>, idx1:Int, idx2:Int):Int;
    static function newtable(L:cpp.RawPointer<Lua_State>):Void;
    static function newthread(L:cpp.RawPointer<Lua_State>):cpp.RawPointer<Lua_State>;
    static function next(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function objlen(L:cpp.RawPointer<Lua_State>, idx:Int):cpp.SizeT;
    static function pcall(L:cpp.RawPointer<Lua_State>, nargs:Int, nresults:Int, errfunc:Int):Int;
    static function pop(L:cpp.RawPointer<Lua_State>, n:Int):Void;
    static function pushboolean(L:cpp.RawPointer<Lua_State>, b:Int):Void;
    static function pushcclosure(L:cpp.RawPointer<Lua_State>, fn:Lua_CFunction, n:Int):Void;
    static function pushcfunction(L:cpp.RawPointer<Lua_State>, fn:Lua_CFunction):Void;
    static function pushinteger(L:cpp.RawPointer<Lua_State>, n:Lua_Integer):Void;
    static function pushlightuserdata(L:cpp.RawPointer<Lua_State>, p:cpp.RawPointer<cpp.Void>):Void;
    static function pushliteral(L:cpp.RawPointer<Lua_State>, s:cpp.ConstCharStar):cpp.ConstCharStar;
    static function pushlstring(L:cpp.RawPointer<Lua_State>, s:cpp.ConstCharStar, len:cpp.SizeT):Void;
    static function pushnil(L:cpp.RawPointer<Lua_State>):Void;
    static function pushnumber(L:cpp.RawPointer<Lua_State>, n:Lua_Number):Void;
    static function pushstring(L:cpp.RawPointer<Lua_State>, s:cpp.ConstCharStar):Void;
    static function pushthread(L:cpp.RawPointer<Lua_State>):Int;
    static function pushvalue(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function rawequal(L:cpp.RawPointer<Lua_State>, idx1:Int, idx2:Int):Int;
    static function rawget(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function rawgeti(L:cpp.RawPointer<Lua_State>, idx:Int, n:Int):Void;
    static function rawset(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function rawseti(L:cpp.RawPointer<Lua_State>, idx:Int, n:Int):Void;
    static function register(L:cpp.RawPointer<Lua_State>, name:cpp.ConstCharStar, f:Lua_CFunction):Void;
    public function register_hxtrace_func():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.register_hxtrace_func");
    }
    public function register_hxtrace_lib():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.register_hxtrace_lib");
    }
    static function remove(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    public function remove_callback_function():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.remove_callback_function");
    }
    static function replace(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function resume(L:cpp.RawPointer<Lua_State>, nargs:Int):Int;
    public function set_callbacks_function():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.set_callbacks_function");
    }
    static function setfield(L:cpp.RawPointer<Lua_State>, idx:Int, k:cpp.ConstCharStar):Void;
    static function setglobal(L:cpp.RawPointer<Lua_State>, s:cpp.ConstCharStar):Int;
    static function setlevel(from:cpp.RawPointer<Lua_State>, to:cpp.RawPointer<Lua_State>):Void;
    static function settable(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function settop(L:cpp.RawPointer<Lua_State>, idx:Int):Void;
    static function status(L:cpp.RawPointer<Lua_State>):Int;
    static function strlen(L:cpp.RawPointer<Lua_State>, idx:Int):cpp.SizeT;
    static function toboolean(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function tointeger(L:cpp.RawPointer<Lua_State>, idx:Int):Lua_Integer;
    static function tolstring(L:cpp.RawPointer<Lua_State>, idx:Int, len:cpp.Star<cpp.SizeT>):cpp.ConstCharStar;
    static function tonumber(L:cpp.RawPointer<Lua_State>, idx:Int):Lua_Number;
    static function tostring(L:cpp.RawPointer<Lua_State>, i:Int):cpp.ConstCharStar;
    static function touserdata(L:cpp.RawPointer<Lua_State>, idx:Int):cpp.RawPointer<cpp.Void>;
    static function type(L:cpp.RawPointer<Lua_State>, idx:Int):Int;
    static function typename(L:cpp.RawPointer<Lua_State>, tp:Int):cpp.ConstCharStar;
    public function upvalueindex():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.upvalueindex");
    }
    static function version(L:cpp.RawPointer<Lua_State>):cpp.RawConstPointer<Lua_Number>;
    public function versionJIT():Dynamic {
        throw new haxe.Exception("TODO llua.Lua.versionJIT");
    }
    static function xmove(from:cpp.RawPointer<Lua_State>, to:cpp.RawPointer<Lua_State>, n:Int):Void;
    static function yield(L:cpp.RawPointer<Lua_State>, nresults:Int):Int;
}
