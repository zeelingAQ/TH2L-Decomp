package llua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Convert {

    public function absoluteIndex():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.absoluteIndex");
    }
    public function acquireArgs():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.acquireArgs");
    }
    public function addCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.addCallback");
    }
    public function addCallbackResolver():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.addCallbackResolver");
    }
    @:keep public static inline function arrayToLua(l:State, arr:Array<Any>) {
    		Lua.createtable(l, arr.length, 0);
    		for (i => v in arr) {
    			Lua.pushnumber(l, i + 1);
    			toLua(l, v);
    			Lua.settable(l, -3);
    		}

    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.boot");
    }
    public function cacheResolved():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.cacheResolved");
    }
    public function cacheUnresolved():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.cacheUnresolved");
    }
    public function callFunctionWithoutName():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.callFunctionWithoutName");
    }
    public function clearCallbackResolvers():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.clearCallbackResolvers");
    }
    public function createCallbackDispatcher():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.createCallbackDispatcher");
    }
    public function dispatchResolved():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.dispatchResolved");
    }
    public function ensureCallbackSlot():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.ensureCallbackSlot");
    }
    public function exceptionDetails():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.exceptionDetails");
    }
    public static function fromLua(l:State, v:Int):Any {

    		final luaType = Lua.type(l, v);
    		return switch(luaType) {
    			case Lua.LUA_TNIL:
    				null;
    			case Lua.LUA_TBOOLEAN:
    				Lua.toboolean(l, v);
    			case Lua.LUA_TNUMBER:
    				Lua.tonumber(l, v);
    			case Lua.LUA_TSTRING:
    				Lua.tostring(l, v);
    			case Lua.LUA_TTABLE:
    				toHaxeObj(l, v);
    			case Lua.LUA_TFUNCTION: // From https://github.com/DragShot/linc_luajit/
    				new LuaCallback(l, LuaL.ref(l, Lua.LUA_REGISTRYINDEX));
    			// 	trace("function\n");
    			// case Lua.LUA_TUSERDATA:
    			// 	ret = LuaL.ref(l, Lua.LUA_REGISTRYINDEX);
    			// 	trace("userdata\n");
    			// case Lua.LUA_TLIGHTUSERDATA:
    			// 	ret = LuaL.ref(l, Lua.LUA_REGISTRYINDEX);
    			// 	trace("lightuserdata\n");
    			// case Lua.LUA_TTHREAD:
    			// 	ret = null;
    			// 	trace("thread\n");
    			default:
    				if(enableUnsupportedTraces) trace('Return value $v of type $luaType not supported');
    				null;
    		}

    	}
    public function fromLuaFunction():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.fromLuaFunction");
    }
    static inline function fromLuaTable(l:State):Any {

    		var array:Bool = true;
    		var ret:Any = null;

    		Lua.pushnil(l);
    		while(Lua.next(l,-2) != 0) {

    			if (Lua.type(l, -2) != Lua.LUA_TNUMBER) {
    				array = false;
    				Lua.pop(l,2);
    				break;
    			} 

    			// check this
    			var n:Float = Lua.tonumber(l, -2);
    			if(n != Std.int(n)){
    				array = false;
    				Lua.pop(l,2);
    				break;
    			}

    			Lua.pop(l,1);

    		}

    		if(array){

    			var arr:Array<Any> = [];
    			Lua.pushnil(l);
    			while(Lua.next(l,-2) != 0) {
    				var index:Int = Lua.tointeger(l, -2) - 1; // lua has 1 based indices instead of 0
    				arr[index] = fromLua(l, -1); // with holes
    				Lua.pop(l,1);
    			}
    			ret = arr;

    		} else {

    			var obj:Anon = Anon.create(); // {}
    			Lua.pushnil(l);
    			while(Lua.next(l,-2) != 0) {
    				obj.add(Std.string(fromLua(l, -2)), fromLua(l, -1)); // works with mixed tables
    				Lua.pop(l,1);
    			}
    			ret = obj;

    		}

    		return ret;

    	}
    public function fromLuaTableField():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.fromLuaTableField");
    }
    public function fromLuaTableIndex():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.fromLuaTableIndex");
    }
    public function getArgBuffer():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.getArgBuffer");
    }
    public function handleCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.handleCallback");
    }
    public function internString():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.internString");
    }
    public function invokeCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.invokeCallback");
    }
    public function invokeCallbackReflect():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.invokeCallbackReflect");
    }
    public function invokeLuaRef():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.invokeLuaRef");
    }
    public function log():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.log");
    }
    public function mapLikeToLua():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.mapLikeToLua");
    }
    public function maybePromoteHotCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.maybePromoteHotCallback");
    }
    static inline function objectToLua(l:State, res:Any) {
    		Lua.createtable(l, Reflect.fields(res).length, 0);
    		for (n in Reflect.fields(res)){
    			Lua.pushstring(l, n);
    			toLua(l, Reflect.field(res, n));
    			Lua.settable(l, -3);
    		}

    	}
    public function prepareResultBuffer():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.prepareResultBuffer");
    }
    public function profilerSnapshot():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.profilerSnapshot");
    }
    public function pushWithFallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.pushWithFallback");
    }
    public function registerModule():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.registerModule");
    }
    public function releaseArgs():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.releaseArgs");
    }
    public function removeCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.removeCallback");
    }
    public function removeCallbackSlot():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.removeCallbackSlot");
    }
    public function resetAllCallbacks():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.resetAllCallbacks");
    }
    public function resetProfiler():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.resetProfiler");
    }
    public function resetResolutionCaches():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.resetResolutionCaches");
    }
    public function resolveCallback():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.resolveCallback");
    }
    public function tableKeyToString():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.tableKeyToString");
    }
    public static function toLua(l:State, val:Any):Bool {

    		switch (Type.typeof(val)) {
    			case Type.ValueType.TNull:
    				Lua.pushnil(l);
    			case Type.ValueType.TBool:
    				Lua.pushboolean(l, val);
    			case Type.ValueType.TInt:
    				Lua.pushinteger(l, cast(val, Int));
    			// case Type.ValueType.TFunction: 
    				// if(!allowFunctions) return false;
    				// return false;
    				// var funcIndex = -1;
    				// if(functionReferences[l] == null){
    				// 	functionReferences[l] = [val];
    				// 	funcIndex = 0;
    				// }else{
    				// 	for(i => v in functionReferences[l]){
    				// 		if(v == val){
    				// 			funcIndex = i;
    				// 			break;
    				// 		}
    				// 	}
    				// 	if(funcIndex == -1){
    				// 		funcIndex = functionReferences[l].length;
    				// 		functionReferences[l].push(val);
    				// 	}
    				// }

    				// Lua.pushcfunction(l,

    				// {
    				// 	return callback_handler(val,l);
    				// }),1);
    			case Type.ValueType.TFloat:
    				Lua.pushnumber(l, val);
    			case Type.ValueType.TClass(String):
    				Lua.pushstring(l, cast(val, String));
    			case Type.ValueType.TClass(Array):
    				arrayToLua(l, val);
    			case Type.ValueType.TClass(haxe.ds.StringMap) | Type.ValueType.TClass(haxe.ds.ObjectMap):
    				mapToLua(l, val);
    			case Type.ValueType.TObject:
    				anonToLua(l, val); // {}
    			default:
    				if(enableUnsupportedTraces) trace('Haxe value of $val of type ${Type.typeof(val)} not supported!' );
    				return false;
    		}
    		return true;
    	}
    public function tryDoFile():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.tryDoFile");
    }
    public function tryDoString():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.tryDoString");
    }
    public function tryMapLikeToLua():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.tryMapLikeToLua");
    }
    public function tryUserdataToLua():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.tryUserdataToLua");
    }
    public function updateCallbackSlotIfPresent():Dynamic {
        throw new haxe.Exception("TODO llua.Convert.updateCallbackSlotIfPresent");
    }
}
