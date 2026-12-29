package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTimer {
    // ---- 字段（成员表实证，11 个）----
    public var destroy:Dynamic;
    public var start:Dynamic;
    public var reset:Dynamic;
    public var cancel:Dynamic;
    public var update:Dynamic;
    public var onLoopFinished:Dynamic;
    public var get_timeLeft:Dynamic;
    public var get_elapsedTime:Dynamic;
    public var get_loopsLeft:Dynamic;
    public var get_elapsedLoops:Dynamic;
    public var get_progress:Dynamic;

    public function cancel():Void
    	{
    		finished = true;
    		active = false;

    		if (manager != null && _inManager)
    		{
    			manager.remove(this);
    			_inManager = false;
    		}
    	}
    override public function destroy():Void
    	{
    		clear();
    		_timers = null;
    		FlxG.signals.preStateSwitch.remove(clear);
    		super.destroy();
    	}
    inline function get_elapsedLoops():Int
    	{
    		return _loopsCounter;
    	}
    inline function get_elapsedTime():Float
    	{
    		return _timeCounter;
    	}
    inline function get_loopsLeft():Int
    	{
    		return loops - _loopsCounter;
    	}
    inline function get_progress():Float
    	{
    		return (time > 0) ? (_timeCounter / time) : 0;
    	}
    inline function get_timeLeft():Float
    	{
    		return time - _timeCounter;
    	}
    public function new(?manager:FlxTimerManager)
    	{
    		this.manager = manager != null ? manager : globalManager;
    	}
    function onLoopFinished():Void
    	{
    		if (finished)
    			cancel();

    		if (onComplete != null)
    			onComplete(this);
    	}
    public function reset(newTime:Float = -1):FlxTimer
    	{
    		if (newTime < 0)
    			newTime = time;

    		start(newTime, onComplete, loops);
    		return this;
    	}
    public function start(time:Float = 1, ?onComplete:(FlxTimer)->Void, loops:Int = 1):FlxTimer
    	{
    		if (manager != null && !_inManager)
    		{
    			manager.add(this);
    			_inManager = true;
    		}

    		active = true;
    		finished = false;
    		this.time = Math.abs(time);

    		if (loops < 0)
    			loops *= -1;

    		this.loops = loops;
    		this.onComplete = onComplete;
    		_timeCounter = 0;
    		_loopsCounter = 0;

    		return this;
    	}
    public function update(elapsed:Float):Void
    	{
    		_timeCounter += elapsed;

    		while ((_timeCounter >= time) && active && !finished)
    		{
    			_timeCounter -= time;
    			_loopsCounter++;

    			if (loops > 0 && (_loopsCounter >= loops))
    			{
    				finished = true;
    			}
    		}
    	}
}
