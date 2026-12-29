package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTimerManager {
    // ---- 字段（成员表实证，7 个）----
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var completeAll:Dynamic;
    public var clear:Dynamic;
    public var forEach:Dynamic;

    function add(timer:FlxTimer):Void
    	{
    		_timers.push(timer);
    	}
    public inline function clear():Void
    	{
    		FlxArrayUtil.clearArray(_timers);
    	}
    public function completeAll():Void
    	{
    		var timersToFinish:Array<FlxTimer> = [];
    		for (timer in _timers)
    			if (timer.loops > 0 && timer.active)
    				timersToFinish.push(timer);

    		for (timer in timersToFinish)
    		{
    			while (!timer.finished)
    			{
    				timer.update(timer.timeLeft);
    				timer.onLoopFinished();
    			}
    		}
    	}
    override public function destroy():Void
    	{
    		clear();
    		_timers = null;
    		FlxG.signals.preStateSwitch.remove(clear);
    		super.destroy();
    	}
    public function forEach(func:FlxTimer->Void)
    	{
    		for (timer in _timers)
    			func(timer);
    	}
    public function new(?manager:FlxTimerManager)
    	{
    		this.manager = manager != null ? manager : globalManager;
    	}
    function remove(timer:FlxTimer):Void
    	{
    		FlxArrayUtil.fastSplice(_timers, timer);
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
