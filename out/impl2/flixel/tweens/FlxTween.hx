package flixel.tweens;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTween {
    // ---- 字段（成员表实证，54 个）----
    public var angle:Dynamic;
    public var destroy:Dynamic;
    public var tween:Dynamic;
    public var update:Dynamic;
    public var isTweenOf:Dynamic;
    public var color:Dynamic;
    public var destroy:Dynamic;
    public var tween:Dynamic;
    public var update:Dynamic;
    public var isTweenOf:Dynamic;
    public var type:Dynamic;
    public var color:Dynamic;
    public var destroy:Dynamic;
    public var active:Dynamic;
    public var type:Dynamic;
    public var startDelay:Dynamic;
    public var loopDelay:Dynamic;
    public var resolveTweenOptions:Dynamic;
    public var destroy:Dynamic;
    public var then:Dynamic;
    public var wait:Dynamic;
    public var addChainedTween:Dynamic;
    public var update:Dynamic;
    public var start:Dynamic;
    public var cancel:Dynamic;
    public var cancelChain:Dynamic;
    public var finish:Dynamic;
    public var onEnd:Dynamic;
    public var setVarsOnEnd:Dynamic;
    public var processTweenChain:Dynamic;
    public var doNextTween:Dynamic;
    public var setChain:Dynamic;
    public var restart:Dynamic;
    public var isTweenOf:Dynamic;
    public var setDelays:Dynamic;
    public var set_startDelay:Dynamic;
    public var set_loopDelay:Dynamic;
    public var get_percent:Dynamic;
    public var set_percent:Dynamic;
    public var set_type:Dynamic;
    public var set_active:Dynamic;
    public var tween:Dynamic;
    public var num:Dynamic;
    public var shake:Dynamic;
    public var angle:Dynamic;
    public var color:Dynamic;
    public var linearMotion:Dynamic;
    public var quadMotion:Dynamic;
    public var cubicMotion:Dynamic;
    public var circularMotion:Dynamic;
    public var linearPath:Dynamic;
    public var quadPath:Dynamic;
    public var cancelTweensOf:Dynamic;
    public var completeTweensOf:Dynamic;

    function addChainedTween(tween:FlxTween):FlxTween
    	{
    		tween.setVarsOnEnd();
    		tween.manager.remove(tween, false);

    		if (_chainedTweens == null)
    			_chainedTweens = [];

    		_chainedTweens.push(tween);
    		return this;
    	}
    public static function angle(?Sprite:FlxSprite, FromAngle:Float, ToAngle:Float, Duration:Float = 1, ?Options:TweenOptions):AngleTween
    	{
    		return globalManager.angle(Sprite, FromAngle, ToAngle, Duration, Options);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.FlxTween.boot");
    }
    public function cancel():Void
    	{
    		onEnd();

    		if (manager != null)
    			manager.remove(this);
    	}
    public function cancelChain():Void
    	{
    		// Pass along the cancellation request.
    		if (_nextTweenInChain != null)
    			_nextTweenInChain.cancelChain();

    		// Prevent yielding control to any chained tweens.
    		if (_chainedTweens != null)
    			_chainedTweens = null;

    		cancel();
    	}
    public static function cancelTweensOf(Object:Dynamic, ?FieldPaths:Array<String>):Void
    	{
    		globalManager.cancelTweensOf(Object, FieldPaths);
    	}
    public static function circularMotion(Object:FlxObject, CenterX:Float, CenterY:Float, Radius:Float, Angle:Float, Clockwise:Bool,
    			DurationOrSpeed:Float = 1, UseDuration:Bool = true, ?Options:TweenOptions):CircularMotion
    	{
    		return globalManager.circularMotion(Object, CenterX, CenterY, Radius, Angle, Clockwise, DurationOrSpeed, UseDuration, Options);
    	}
    public static function color(?Sprite:FlxSprite, Duration:Float = 1, FromColor:FlxColor, ToColor:FlxColor, ?Options:TweenOptions):ColorTween
    	{
    		return globalManager.color(Sprite, Duration, FromColor, ToColor, Options);
    	}
    public static function completeTweensOf(Object:Dynamic, ?FieldPaths:Array<String>):Void
    	{
    		globalManager.completeTweensOf(Object, FieldPaths);
    	}
    public static function cubicMotion(Object:FlxObject, FromX:Float, FromY:Float, aX:Float, aY:Float, bX:Float, bY:Float, ToX:Float, ToY:Float,
    			Duration:Float = 1, ?Options:TweenOptions):CubicMotion
    	{
    		return globalManager.cubicMotion(Object, FromX, FromY, aX, aY, bX, bY, ToX, ToY, Duration, Options);
    	}
    public function destroy():Void
    	{
    		onStart = null;
    		onUpdate = null;
    		onComplete = null;
    		ease = null;
    		manager = null;
    		_chainedTweens = null;
    		_nextTweenInChain = null;
    	}
    function doNextTween(tween:FlxTween):Void
    	{
    		if (!tween.active)
    		{
    			tween.start();
    			manager.add(tween);
    		}

    		tween.setChain(_chainedTweens);
    	}
    function finish():Void
    	{
    		executions++;

    		if (onComplete != null)
    			onComplete(this);

    		var type = type & ~FlxTweenType.BACKWARD;

    		if (type == FlxTweenType.PERSIST || type == FlxTweenType.ONESHOT)
    		{
    			onEnd();
    			_secondsSinceStart = duration + startDelay;

    			if (type == FlxTweenType.ONESHOT && manager != null)
    			{
    				manager.remove(this);
    			}
    		}

    		if (type == FlxTweenType.LOOPING || type == FlxTweenType.PINGPONG)
    		{
    			_secondsSinceStart = _secondsSinceStart % (duration + _delayToUse);
    			scale = Math.max((_secondsSinceStart - loopDelay), 0) / duration;

    			if (ease != null && scale > 0 && scale < 1)
    			{
    				scale = ease(scale);
    			}

    			if (type == FlxTweenType.PINGPONG)
    			{
    				backward = !backward;
    				if (backward)
    				{
    					scale = 1 - scale;
    				}
    			}

    			restart();
    		}
    	}
    inline function get_percent():Float
    	{
    		return time / duration;
    	}
    function isTweenOf(Object:Dynamic, ?Field:String):Bool
    	{
    		return false;
    	}
    public static function linearMotion(Object:FlxObject, FromX:Float, FromY:Float, ToX:Float, ToY:Float, DurationOrSpeed:Float = 1, UseDuration:Bool = true,
    			?Options:TweenOptions):LinearMotion
    	{
    		return globalManager.linearMotion(Object, FromX, FromY, ToX, ToY, DurationOrSpeed, UseDuration, Options);
    	}
    public static function linearPath(Object:FlxObject, Points:Array<FlxPoint>, DurationOrSpeed:Float = 1, UseDuration:Bool = true,
    			?Options:TweenOptions):LinearPath
    	{
    		return globalManager.linearPath(Object, Points, DurationOrSpeed, UseDuration, Options);
    	}
    function new(Options:TweenOptions, ?manager:FlxTweenManager):Void
    	{
    		Options = resolveTweenOptions(Options);

    		type = Options.type;
    		onStart = Options.onStart;
    		onUpdate = Options.onUpdate;
    		onComplete = Options.onComplete;
    		ease = Options.ease;
    		framerate = Options.framerate != null ? Options.framerate : 0;
    		setDelays(Options.startDelay, Options.loopDelay);
    		this.manager = manager != null ? manager : globalManager;
    	}
    public static function num(FromValue:Float, ToValue:Float, Duration:Float = 1, ?Options:TweenOptions, ?TweenFunction:Float->Void):NumTween
    	{
    		return globalManager.num(FromValue, ToValue, Duration, Options, TweenFunction);
    	}
    function onEnd():Void
    	{
    		setVarsOnEnd();
    		processTweenChain();
    	}
    function processTweenChain():Void
    	{
    		if (_chainedTweens == null || _chainedTweens.length <= 0)
    			return;

    		// Remember next tween to enable cancellation of the chain.
    		_nextTweenInChain = _chainedTweens.shift();

    		doNextTween(_nextTweenInChain);
    		_chainedTweens = null;
    	}
    public static function quadMotion(Object:FlxObject, FromX:Float, FromY:Float, ControlX:Float, ControlY:Float, ToX:Float, ToY:Float,
    			DurationOrSpeed:Float = 1, UseDuration:Bool = true, ?Options:TweenOptions):QuadMotion
    	{
    		return globalManager.quadMotion(Object, FromX, FromY, ControlX, ControlY, ToX, ToY, DurationOrSpeed, UseDuration, Options);
    	}
    public static function quadPath(Object:FlxObject, Points:Array<FlxPoint>, DurationOrSpeed:Float = 1, UseDuration:Bool = true,
    			?Options:TweenOptions):QuadPath
    	{
    		return globalManager.quadPath(Object, Points, DurationOrSpeed, UseDuration, Options);
    	}
    function resolveTweenOptions(Options:TweenOptions):TweenOptions
    	{
    		if (Options == null)
    			Options = {type: FlxTweenType.ONESHOT};

    		if (Options.type == null)
    			Options.type = FlxTweenType.ONESHOT;

    		return Options;
    	}
    function restart():Void
    	{
    		if (active)
    		{
    			start();
    		}
    		else
    		{
    			_waitingForRestart = true;
    		}
    	}
    function setChain(previousChain:Array<FlxTween>):Void
    	{
    		if (previousChain == null)
    			return;

    		if (_chainedTweens == null)
    			_chainedTweens = previousChain;
    		else
    			_chainedTweens = _chainedTweens.concat(previousChain);
    	}
    function setDelays(?StartDelay:Null<Float>, ?LoopDelay:Null<Float>):FlxTween
    	{
    		startDelay = (StartDelay != null) ? StartDelay : 0;
    		loopDelay = (LoopDelay != null) ? LoopDelay : 0;
    		return this;
    	}
    function setVarsOnEnd():Void
    	{
    		active = false;
    		_running = false;
    		finished = true;
    	}
    function set_active(active:Bool):Bool
    	{
    		this.active = active;

    		if (_waitingForRestart)
    			restart();

    		return active;
    	}
    function set_loopDelay(value:Null<Float>):Float
    	{
    		var dly:Float = Math.abs(value);
    		if (executions > 0)
    		{
    			_secondsSinceStart = duration * percent + Math.max((dly - loopDelay), 0);
    			_delayToUse = dly;
    		}
    		return loopDelay = dly;
    	}
    function set_percent(value:Float):Float
    	{
    		return _secondsSinceStart = duration * value + _delayToUse;
    	}
    function set_startDelay(value:Float):Float
    	{
    		var dly:Float = Math.abs(value);
    		if (executions == 0)
    		{
    			_delayToUse = dly;
    		}
    		return startDelay = dly;
    	}
    function set_type(value:Int):Int
    	{
    		if (value == 0)
    		{
    			value = FlxTweenType.ONESHOT;
    		}
    		else if (value == FlxTweenType.BACKWARD)
    		{
    			value = FlxTweenType.PERSIST | FlxTweenType.BACKWARD;
    		}

    		backward = (value & FlxTweenType.BACKWARD) > 0;
    		return type = value;
    	}
    public static function shake(Sprite:FlxSprite, Intensity:Float = 0.05, Duration:Float = 1, ?Axes:FlxAxes, ?Options:TweenOptions):ShakeTween
    	{
    		return globalManager.shake(Sprite, Intensity, Duration, Axes, Options);
    	}
    public function start():FlxTween
    	{
    		_waitingForRestart = false;
    		_secondsSinceStart = 0;
    		_delayToUse = (executions > 0) ? loopDelay : startDelay;
    		if (duration == 0)
    		{
    			active = false;
    			return this;
    		}
    		active = true;
    		_running = false;
    		finished = false;
    		return this;
    	}
    public function then(tween:FlxTween):FlxTween
    	{
    		return addChainedTween(tween);
    	}
    public static function tween(Object:Dynamic, Values:Dynamic, Duration:Float = 1, ?Options:TweenOptions):VarTween
    	{
    		return globalManager.tween(Object, Values, Duration, Options);
    	}
    function update(elapsed:Float):Void
    	{
    		var preTick:Float = _secondsSinceStart;
    		_secondsSinceStart += elapsed;
    		var postTick:Float = _secondsSinceStart;

    		var delay:Float = (executions > 0) ? loopDelay : startDelay;
    		if (_secondsSinceStart < delay)
    		{
    			return;
    		}

    		if (framerate > 0)
    		{
    			preTick = Math.fround(preTick * framerate) / framerate;
    			postTick = Math.fround(postTick * framerate) / framerate;
    		}

    		scale = Math.max((postTick - delay), 0) / duration;
    		if (ease != null)
    		{
    			scale = ease(scale);
    		}

    		if (backward)
    		{
    			scale = 1 - scale;
    		}

    		if (_secondsSinceStart > delay && !_running)
    		{
    			_running = true;
    			if (onStart != null)
    				onStart(this);
    		}

    		if (_secondsSinceStart >= duration + delay)
    		{
    			scale = (backward) ? 0 : 1;
    			finished = true;
    		}
    		else
    		{
    			if (postTick > preTick && onUpdate != null)
    				onUpdate(this);
    		}
    	}
    public function wait(delay:Float):FlxTween
    	{
    		return addChainedTween(FlxTween.num(0, 0, delay));
    	}
}
