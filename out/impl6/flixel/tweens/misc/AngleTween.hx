package flixel.tweens.misc;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AngleTween {

    override public function destroy()
    	{
    		super.destroy();
    		sprite = null;
    	}
    override function isTweenOf(object:Dynamic, ?field:String):Bool
    	{
    		return sprite == object && (field == null || field == "angle");
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.misc.AngleTween.new");
    }
    public function tween(FromAngle:Float, ToAngle:Float, Duration:Float, ?Sprite:FlxSprite):AngleTween
    	{
    		_start = angle = FromAngle;
    		_range = ToAngle - angle;
    		duration = Duration;
    		sprite = Sprite;
    		if (sprite != null)
    		{
    			sprite.angle = angle % 360;
    		}
    		start();
    		return this;
    	}
    override function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		angle = _start + _range * scale;

    		if (sprite != null)
    		{
    			var spriteAngle:Float = angle % 360;
    			sprite.angle = spriteAngle;
    		}
    	}
}
