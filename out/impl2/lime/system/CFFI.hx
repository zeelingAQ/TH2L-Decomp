package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CFFI {
    // ---- 字段（成员表实证，5 个）----
    public var load:Dynamic;
    public var __findHaxelib:Dynamic;
    public var __loaderTrace:Dynamic;
    public var __sysName:Dynamic;
    public var __tryLoad:Dynamic;

    private static function __findHaxelib(library:String):String
    	{
    		#if (sys && !macro && !html5)
    		try
    		{
    			var proc = new Process("haxelib", ["path", library]);

    			if (proc != null)
    			{
    				var stream = proc.stdout;

    				try
    				{
    					while (true)
    					{
    						var s = stream.readLine();

    						if (s.substr(0, 1) != "-")
    						{
    							stream.close();
    							proc.close();
    							__loaderTrace("Found haxelib " + s);
    							return s;
    						}
    					}
    				}
    				catch (e:Dynamic) {}

    				stream.close();
    				proc.close();
    			}
    		}
    		catch (e:Dynamic) {}
    		#end

    		return "";
    	}
    private static function __loaderTrace(message:String)
    	{
    		#if (sys && !html5)
    		// #if (haxe_ver < 3.4)
    		// var get_env = cpp.Lib.load ("std", "get_env", 1);
    		// var debug = (get_env ("OPENFL_LOAD_DEBUG") != null);
    		// #else
    		var debug = (Sys.getEnv("OPENFL_LOAD_DEBUG") != null);
    		// #end

    		if (debug)
    		{
    			Sys.println(message);
    		}
    		#end
    	}
    private static function __sysName():String
    	{
    		#if (sys && !html5)
    		#if cpp
    		var sys_string = cpp.Lib.load("std", "sys_string", 0);
    		return sys_string();
    		#else
    		return Sys.systemName();
    		#end
    		#else
    		return null;
    		#end
    	}
    private static function __tryLoad(name:String, library:String, func:String, args:Int):Dynamic
    	{
    		#if sys
    		try
    		{
    			#if cpp
    			var result = cpp.Lib.load(name, func, args);
    			#elseif (neko)
    			var result = neko.Lib.load(name, func, args);
    			#elseif nodejs
    			var result = untyped __nodeNDLLModule.load_lib(name, func, args);
    			#elseif java
    			var result = __loadJava(name, func, args);
    			#elseif cs
    			var result = CSFunctionLoader.load(name, func, args);
    			#else
    			var result = null;
    			#end

    			if (result != null)
    			{
    				__loaderTrace("Got result " + name);
    				__moduleNames.set(library, name);
    				return result;
    			}
    		}
    		catch (e:Dynamic)
    		{
    			__loaderTrace("Failed to load : " + name);
    		}
    		#end

    		return null;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.system.CFFI.boot");
    }
    public static function load(library:String, method:String, args:Int = 0, lazy:Bool = false):Dynamic
    	{
    		#if (disable_cffi || macro || hl)
    		var enabled = false;
    		#end

    		#if optional_cffi
    		if (library != "lime" || method != "neko_init")
    		{
    			lazy = true;
    		}
    		#end

    		if (!enabled)
    		{
    			return Reflect.makeVarArgs(function(__) return {});
    		}

    		var result:Dynamic = null;

    		#if (!disable_cffi && !macro)
    		#if (sys && !html5)
    		if (__moduleNames == null) __moduleNames = new Map<String, String>();

    		if (lazy)
    		{
    			__moduleNames.set(library, library);

    			try
    			{
    				#if neko
    				result = neko.Lib.loadLazy(library, method, args);
    				#elseif java
    				result = __loadJava(library, method, args);
    				#elseif cpp
    				result = cpp.Lib.loadLazy(library, method, args);
    				#end
    			}
    			catch (e:Dynamic) {}
    		}
    		else
    		{
    			#if (cpp && (iphone || emscripten || android || static_link || tvos))
    			return cpp.Lib.load(library, method, args);
    			#end

    			if (__moduleNames.exists(library))
    			{
    				#if cpp
    				return cpp.Lib.load(__moduleNames.get(library), method, args);
    				#elseif neko
    				#if neko_cffi_trace
    				var result:Dynamic = neko.Lib.load(__moduleNames.get(library), method, args);
    				if (result == null) return null;

    				return Reflect.makeVarArgs(function(args)
    				{
    					trace("Called " + library + "@" + method);
    					return Reflect.callMethod(result, result, args);
    				});
    				#else
    				return neko.Lib.load(__moduleNames.get(library), method, args);
    				#end
    				#elseif nodejs
    				return untyped __nodeNDLLModule.load_lib(__moduleNames.get(library), method, args);
    				#elseif java
    				result = __loadJava(__moduleNames.get(library), method, args);
    				#elseif cs
    				return untyped CSFunctionLoader.load(__moduleNames.get(library), method, args);
    				#else
    				return null;
    				#end
    			}

    			#if waxe
    			if (library == "lime")
    			{
    				flash.Lib.load("waxe", "wx_boot", 1);
    			}
    			#elseif nodejs
    			if (__nodeNDLLModule == null)
    			{
    				__nodeNDLLModule = untyped require('ndll');
    			}
    			#end

    			__moduleNames.set(library, library);

    			result = __tryLoad("./" + library, library, method, args);

    			if (result == null)
    			{
    				result = __tryLoad(".\\" + library, library, method, args);
    			}

    			if (result == null)
    			{
    				result = __tryLoad(library, library, method, args);
    			}

    			if (result == null)
    			{
    				var slash = (__sysName().substr(7).toLowerCase() == "windows") ? "\\" : "/";
    				var haxelib = __findHaxelib("lime");

    				if (haxelib != "")
    				{
    					result = __tryLoad(haxelib + slash + "ndll" + slash + __sysName() + slash + library, library, method, args);

    					if (result == null)
    					{
    						result = __tryLoad(haxelib + slash + "ndll" + slash + __sysName() + "64" + slash + library, library, method, args);
    					}
    				}
    			}

    			__loaderTrace("Result : " + result);
    		}

    		#if neko
    		if (library == "lime" && method != "neko_init")
    		{
    			__loadNekoAPI(lazy);
    		}
    		#end
    		#end
    		#else
    		result = function(_, _, _, _, _, _)
    		{
    			return {};
    		};
    		#end

    		return result;
    	}
}
