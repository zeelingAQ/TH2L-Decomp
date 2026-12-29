package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTransitionSprite {

    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.FlxTransitionSprite.new");
    }
    function onFinishAnim(str:String):Void
    	{
    		if (!_finished)
    		{
    			_finished = true;
    			switch (status)
    			{
    				case IN:
    					setStatus(FULL);
    				case OUT:
    					setStatus(EMPTY);
    				default:
    			}
    		}
    	}
    function onTime():Void
    	{
    		_starting = false;
    		_count = 0;
    		setStatus(_newStatus);
    		_newStatus = NULL;
    	}
    public function setStatus(Status:TransitionStatus):Void
    	{
    		var anim:String = switch (Status)
    		{
    			case IN: "in";
    			case OUT: "out";
    			case EMPTY, NULL: "empty";
    			case FULL: "full";
    		}

    		animation.play(anim);
    		#if (flixel < version("5.9.0"))
    		animation.finishCallback = onFinishAnim;
    		#else
    		if (!animation.onFinish.has(onFinishAnim))
    			animation.onFinish.add(onFinishAnim);
    		#end
    		status = Status;
    	}
    public function start(NewStatus:TransitionStatus):Void
    	{
    		_starting = true;
    		_finished = false;
    		_count = 0;
    		_newStatus = NewStatus;
    	}
    function startStatus(NewStatus:TransitionStatus):Void
    	{
    		setStatus(NewStatus);
    	}
    override public function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		if (_starting)
    		{
    			_count += elapsed;
    			if (_count >= _delay)
    			{
    				onTime();
    			}
    		}
    	}
}
