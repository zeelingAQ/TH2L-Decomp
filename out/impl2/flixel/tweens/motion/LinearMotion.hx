package flixel.tweens.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LinearMotion {
    // ---- 字段（成员表实证，6 个）----
    public var setMotion:Dynamic;
    public var update:Dynamic;
    public var get_distance:Dynamic;
    public var setMotion:Dynamic;
    public var update:Dynamic;
    public var get_distance:Dynamic;

    function get_distance():Float
    	{
    		if (_distance >= 0)
    			return _distance;
    		return _distance = Math.sqrt(_moveX * _moveX + _moveY * _moveY);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.motion.LinearMotion.new");
    }
    public function setMotion(FromX:Float, FromY:Float, ToX:Float, ToY:Float, DurationOrSpeed:Float, UseDuration:Bool = true):LinearMotion
    	{
    		_distance = -1;
    		x = _fromX = FromX;
    		y = _fromY = FromY;
    		_moveX = ToX - FromX;
    		_moveY = ToY - FromY;

    		if (UseDuration)
    		{
    			duration = DurationOrSpeed;
    		}
    		else
    		{
    			duration = distance / DurationOrSpeed;
    		}

    		start();

    		return this;
    	}
    override function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		x = _fromX + _moveX * scale;
    		y = _fromY + _moveY * scale;

    		if ((x == (_fromX + _moveX)) && (y == (_fromY + _moveY)) && active && (_secondsSinceStart >= duration))
    		{
    			finished = true;
    		}
    		if (finished)
    		{
    			postUpdate();
    		}
    	}
}
