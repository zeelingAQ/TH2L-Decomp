package flixel.system.debug.log;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LogStyle {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.log.LogStyle.boot");
    }
    public function new(prefix = "", color = "FFFFFF", size = 12, bold = false, italic = false, underlined = false,
    			?errorSound:String, openConsole = false, ?callbackFunction:()->Void, ?callback:(Any, ?PosInfos)->Void, throwException = false)
    	{
    		final format = new FlxLogFormat(FlxColor.fromString('#$color'), size, bold, italic, underlined);
    		this = new FlxLogStyle(prefix, format, errorSound, openConsole, throwException);

    		this.callbackFunction = callbackFunction;
    		if (callback != null)
    			this.onLog.add(callback);
    	}
    public function toHtmlString():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.log.LogStyle.toHtmlString");
    }
    public function toLogString():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.log.LogStyle.toLogString");
    }
}
