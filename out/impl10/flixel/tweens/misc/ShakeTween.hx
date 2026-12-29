package flixel.tweens.misc;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ShakeTween {

    function destroy():Void
    	{
    		this.destroy();
    		// Return the sprite to its initial offset.
    		if (sprite != null && !sprite.offset.equals(initialOffset))
    			sprite.offset.set(initialOffset.x, initialOffset.y);

    		sprite = null;
    		initialOffset = null;
    	}
    function isTweenOf(Object:Dynamic, ?Field:String):Bool
    	{
    		return sprite == Object && (Field == null || Field == "shake");
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.tweens.misc.ShakeTween.new");
    }
    public function tween(Sprite:FlxSprite, Intensity:Float = 0.05, Duration:Float = 1, Axes:FlxAxes = XY):ShakeTween
    	{
    		intensity = Intensity;
    		sprite = Sprite;
    		duration = Duration;
    		axes = Axes;
    		initialOffset = new FlxPoint(Sprite.offset.x, Sprite.offset.y);
    		start();
    		return this;
    	}
    function update(elapsed:Float)
    	{
    		this.update(elapsed);
    		if (axes.x)
    			sprite.offset.x = initialOffset.x + FlxG.random.float(-intensity * sprite.width, intensity * sprite.width);
    		if (axes.y)
    			sprite.offset.y = initialOffset.y + FlxG.random.float(-intensity * sprite.height, intensity * sprite.height);
    	}
}
