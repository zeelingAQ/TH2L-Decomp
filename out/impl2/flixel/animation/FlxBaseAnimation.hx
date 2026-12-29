package flixel.animation;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBaseAnimation {
    // ---- 字段（成员表实证，5 个）----
    public var curIndex:Dynamic;
    public var set_curIndex:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var clone:Dynamic;

    public function clone(Parent:FlxAnimationController):FlxBaseAnimation
    	{
    		return null;
    	}
    public function destroy():Void
    	{
    		parent = null;
    		name = null;
    	}
    public function new(Parent:FlxAnimationController, Name:String)
    	{
    		parent = Parent;
    		name = Name;
    	}
    function set_curIndex(Value:Int):Int
    	{
    		curIndex = Value;

    		if (parent != null && parent._curAnim == this)
    		{
    			parent.frameIndex = Value;
    		}

    		return Value;
    	}
    public function update():Dynamic {
        throw new haxe.Exception("TODO flixel.animation.FlxBaseAnimation.update");
    }
}
