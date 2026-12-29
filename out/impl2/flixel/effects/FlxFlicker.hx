package flixel.effects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxFlicker {
    // ---- 字段（成员表实证，8 个）----
    public var destroy:Dynamic;
    public var start:Dynamic;
    public var stop:Dynamic;
    public var release:Dynamic;
    public var flickerProgress:Dynamic;
    public var flicker:Dynamic;
    public var isFlickering:Dynamic;
    public var stopFlickering:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.effects.FlxFlicker.boot");
    }
    public function destroy():Void
    	{
    		object = null;
    		timer = null;
    		completionCallback = null;
    		progressCallback = null;
    	}
    public static function flicker(Object:FlxObject, Duration:Float = 1, Interval:Float = 0.04, EndVisibility:Bool = true, ForceRestart:Bool = true,
    			?CompletionCallback:FlxFlicker->Void, ?ProgressCallback:FlxFlicker->Void):FlxFlicker
    	{
    		if (isFlickering(Object))
    		{
    			if (ForceRestart)
    			{
    				stopFlickering(Object);
    			}
    			else
    			{
    				// Ignore this call if object is already flickering.
    				return _boundObjects[Object];
    			}
    		}

    		if (Interval <= 0)
    		{
    			Interval = FlxG.elapsed;
    		}

    		var flicker:FlxFlicker = _pool.get();
    		flicker.start(Object, Duration, Interval, EndVisibility, CompletionCallback, ProgressCallback);
    		return _boundObjects[Object] = flicker;
    	}
    function flickerProgress(timer:FlxTimer):Void
    	{
    		object.visible = !object.visible;

    		if (progressCallback != null)
    			progressCallback(this);

    		if (timer.loops > 0 && timer.loopsLeft == 0)
    		{
    			object.visible = endVisibility;
    			if (completionCallback != null)
    				completionCallback(this);

    			if (this.timer == timer)
    				release();
    		}
    	}
    public static function isFlickering(Object:FlxObject):Bool
    	{
    		return _boundObjects.exists(Object);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.effects.FlxFlicker.new");
    }
    function release():Void
    	{
    		_boundObjects.remove(object);
    		_pool.put(this);
    	}
    function start(Object:FlxObject, Duration:Float, Interval:Float, EndVisibility:Bool, ?CompletionCallback:FlxFlicker->Void,
    			?ProgressCallback:FlxFlicker->Void):Void
    	{
    		object = Object;
    		duration = Duration;
    		interval = Interval;
    		completionCallback = CompletionCallback;
    		progressCallback = ProgressCallback;
    		endVisibility = EndVisibility;
    		timer = new FlxTimer().start(interval, flickerProgress, Std.int(duration / interval));
    	}
    public function stop():Void
    	{
    		timer.cancel();
    		object.visible = true;
    		release();
    	}
    public static function stopFlickering(Object:FlxObject):Void
    	{
    		var boundFlicker:FlxFlicker = _boundObjects[Object];
    		if (boundFlicker != null)
    		{
    			boundFlicker.stop();
    		}
    	}
}
