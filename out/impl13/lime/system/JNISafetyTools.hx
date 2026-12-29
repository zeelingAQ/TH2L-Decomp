package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class JNISafetyTools {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.system.JNISafetyTools.boot");
    }
    public static inline function onMainThread():Bool
    	{
    		#if target.threaded
    		return Thread.current() == mainThread;
    		#elseif (cpp || neko)
    		return Thread.current() == mainThread;
    		#else
    		return true;
    		#end
    	}
}
