package flixel.tweens.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CircularMotion {
    // ---- 字段（成员表实证，3 个）----
    public var setMotion:Dynamic;
    public var update:Dynamic;
    public var get_circumference:Dynamic;

    function get_circumference():Float
    	{
    		return _radius * (Math.PI * 2);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.motion.CircularMotion.new");
    }
    public function setMotion(CenterX:Float, CenterY:Float, Radius:Float, Angle:Float, Clockwise:Bool, DurationOrSpeed:Float,
    			UseDuration:Bool = true):CircularMotion
    	{
    		_centerX = CenterX;
    		_centerY = CenterY;
    		_radius = Radius;
    		this.angle = _angleStart = Angle * Math.PI / (-180);
    		_angleFinish = (Math.PI * 2) * (Clockwise ? 1 : -1);

    		if (UseDuration)
    		{
    			duration = DurationOrSpeed;
    		}
    		else
    		{
    			duration = (_radius * (Math.PI * 2)) / DurationOrSpeed;
    		}

    		start();
    		return this;
    	}
    override function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		angle = _angleStart + _angleFinish * scale;
    		x = _centerX + Math.cos(angle) * _radius;
    		y = _centerY + Math.sin(angle) * _radius;
    		if (finished)
    		{
    			postUpdate();
    		}
    	}
}
