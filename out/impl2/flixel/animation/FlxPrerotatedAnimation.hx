package flixel.animation;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPrerotatedAnimation {
    // ---- 字段（成员表实证，4 个）----
    public var angle:Dynamic;
    public var set_angle:Dynamic;
    public var set_curIndex:Dynamic;
    public var clone:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.animation.FlxPrerotatedAnimation.boot");
    }
    override public function clone(Parent:FlxAnimationController):FlxPrerotatedAnimation
    	{
    		return new FlxPrerotatedAnimation(Parent, baked);
    	}
    public function new(Parent:FlxAnimationController, Baked:Float)
    	{
    		super(Parent, PREROTATED);
    		baked = Baked;
    		rotations = Math.round(360 / Baked);
    	}
    function set_angle(Value:Float):Float
    	{
    		if (Math.isNaN(Value))
    			throw "angle must not be NaN";

    		var oldIndex:Int = curIndex;
    		var angleHelper:Int = Math.floor(Value % 360);

    		while (angleHelper < 0)
    		{
    			angleHelper += 360;
    		}

    		var newIndex:Int = Math.floor(angleHelper / baked + 0.5);
    		newIndex = Std.int(newIndex % rotations);
    		if (oldIndex != newIndex)
    		{
    			curIndex = newIndex;
    		}

    		return angle = Value;
    	}
    override function set_curIndex(Value:Int):Int
    	{
    		curIndex = Value;

    		if (parent != null)
    		{
    			parent.frameIndex = Value;
    		}

    		return Value;
    	}
}
