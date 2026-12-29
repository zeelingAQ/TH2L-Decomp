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
    public function onTime():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.FlxTransitionSprite.onTime");
    }
    public function setStatus():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.FlxTransitionSprite.setStatus");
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
    		this.update(elapsed);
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
