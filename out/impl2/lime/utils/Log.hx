package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Log {
    // ---- 字段（成员表实证，7 个）----
    public var debug:Dynamic;
    public var error:Dynamic;
    public var info:Dynamic;
    public var print:Dynamic;
    public var println:Dynamic;
    public var verbose:Dynamic;
    public var warn:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.utils.Log.boot");
    }
    public static function debug(message:Dynamic, ?info:PosInfos):Void
    	{
    		if (level >= LogLevel.DEBUG)
    		{
    			#if js
    			untyped #if haxe4 js.Syntax.code #else __js__ #end ("console").debug("[" + info.className + "] " + message);
    			#else
    			println("[" + info.className + "] " + Std.string(message));
    			#end
    		}
    	}
    public static function error(message:Dynamic, ?info:PosInfos):Void
    	{
    		if (level >= LogLevel.ERROR)
    		{
    			var message = "[" + info.className + "] ERROR: " + message;

    			if (throwErrors)
    			{
    				throw message;
    			}
    			else
    			{
    				#if js
    				untyped #if haxe4 js.Syntax.code #else __js__ #end ("console").error(message);
    				#else
    				println(message);
    				#end
    			}
    		}
    	}
    public static function info(message:Dynamic, ?info:PosInfos):Void
    	{
    		if (level >= LogLevel.INFO)
    		{
    			#if js
    			untyped #if haxe4 js.Syntax.code #else __js__ #end ("console").info("[" + info.className + "] " + message);
    			#else
    			println("[" + info.className + "] " + Std.string(message));
    			#end
    		}
    	}
    public static inline function print(message:Dynamic):Void
    	{
    		#if sys
    		Sys.print(Std.string(message));
    		#elseif flash
    		untyped __global__["trace"](Std.string(message));
    		#elseif js
    		untyped #if haxe4 js.Syntax.code #else __js__ #end ("console").log(message);
    		#else
    		trace(message);
    		#end
    	}
    public static inline function println(message:Dynamic):Void
    	{
    		#if sys
    		Sys.println(Std.string(message));
    		#elseif flash
    		untyped __global__["trace"](Std.string(message));
    		#elseif js
    		untyped #if haxe4 js.Syntax.code #else __js__ #end ("console").log(message);
    		#else
    		trace(Std.string(message));
    		#end
    	}
    public static function verbose(message:Dynamic, ?info:PosInfos):Void
    	{
    		if (level >= LogLevel.VERBOSE)
    		{
    			println("[" + info.className + "] " + message);
    		}
    	}
    public static function warn(message:Dynamic, ?info:PosInfos):Void
    	{
    		if (level >= LogLevel.WARN)
    		{
    			#if js
    			untyped #if haxe4 js.Syntax.code #else __js__ #end ("console").warn("[" + info.className + "] WARNING: " + message);
    			#else
    			println("[" + info.className + "] WARNING: " + Std.string(message));
    			#end
    		}
    	}
}
