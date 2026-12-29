package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Timer {
    // ---- 字段（成员表实证，6 个）----
    public var stop:Dynamic;
    public var __check:Dynamic;
    public var delay:Dynamic;
    public var getMS:Dynamic;
    public var measure:Dynamic;
    public var stamp:Dynamic;

    public function __check():Dynamic {
        throw new haxe.Exception("TODO haxe.Timer.__check");
    }
    public function __default_run():Dynamic {
        throw new haxe.Exception("TODO haxe.Timer.__default_run");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.Timer.boot");
    }
    public static function delay(f:Void->Void, time_ms:Int)
    	{
    		var t = new haxe.Timer(time_ms);
    		t.run = function()
    		{
    			t.stop();
    			f();
    		};
    		return t;
    	}
    private static function getMS():Float
    	{
    		return System.getTimer();
    	}
    public function measure():Dynamic {
        throw new haxe.Exception("TODO haxe.Timer.measure");
    }
    public function new(time_ms:Int)
    	{
    		#if flash
    		var me = this;
    		id = untyped __global__["flash.utils.setInterval"](function()
    		{
    			me.run();
    		}, time_ms);
    		#elseif js
    		var me = this;
    		id = untyped setInterval(function() me.run(), time_ms);
    		#elseif java
    		timer = new java.util.Timer();
    		timer.scheduleAtFixedRate(task = new TimerTask(this), haxe.Int64.ofInt(time_ms), haxe.Int64.ofInt(time_ms));
    		#elseif (haxe_ver >= "3.4.0")
    		var dt = time_ms / 1000;
    		event = MainLoop.add(function()
    		{
    			@:privateAccess event.nextRun += dt;
    			run();
    		});
    		event.delay(dt);
    		#end
    	}
    public static inline function stamp():Float
    	{
    		#if flash
    		return flash.Lib.getTimer() / 1000;
    		#elseif (neko || php)
    		return Sys.time();
    		#elseif js
    		return Date.now().getTime() / 1000;
    		#elseif cpp
    		return untyped __global__.__time_stamp();
    		#elseif python
    		return Sys.cpuTime();
    		#elseif sys
    		return Sys.time();
    		#else
    		return 0;
    		#end
    	}
    public function stop()
    	{
    		#if (flash || js)
    		if (id == null) return;
    		#if flash
    		untyped __global__["flash.utils.clearInterval"](id);
    		#elseif js
    		untyped clearInterval(id);
    		#end
    		id = null;
    		#elseif java
    		if (timer != null)
    		{
    			timer.cancel();
    			timer = null;
    		}
    		task = null;
    		#elseif (haxe_ver >= "3.4.0")
    		if (event != null)
    		{
    			event.stop();
    			event = null;
    		}
    		#end
    	}
}
