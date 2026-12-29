package llua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Lua_helper {

    public function __default_trace():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.__default_trace");
    }
    public static inline function add_callback(l:State, fname:String, f:Dynamic):Bool {

    		callbacks.set(fname, f);
    		Lua.add_callback_function(l, fname);
    		return true;

    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO llua.Lua_helper.boot");
    }
    public static inline function callback_handler(l:State, fname:String):Int {
    		try{

    			var cbf = callbacks.get(fname);

    			if(cbf == null) return 0;

    			var nparams:Int = Lua.gettop(l);
    			var args:Array<Dynamic> = [];

    			for (i in 0...nparams) {
    				args[i] = Convert.fromLua(l, i + 1);
    			}

    			var ret:Dynamic = null;
    			/* return the number of results */

    			ret = Reflect.callMethod(null,cbf,args);

    			if(ret != null){
    				Convert.toLua(l, ret);
    				return 1;
    			}
    		}catch(e:Dynamic){
    			if(sendErrorsToLua) {LuaL.error(l, 'CALLBACK ERROR! ${if(e.message != null) e.message else e}');return 0;}
    			trace(e);
    			throw(e);
    		}
    		return 0;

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
    public static inline function register_hxtrace(l:State) : Void {

    		Lua.register_hxtrace_func(cpp.Callable.fromStaticFunction(print_function));
    		Lua.register_hxtrace_lib(l);

    	}
    public static inline function remove_callback(l:State, fname:String):Bool {

    		callbacks.remove(fname);
    		Lua.remove_callback_function(l, fname);
    		return true;

    	}
}
