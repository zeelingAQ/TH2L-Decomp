package flixel.tweens.misc;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ColorTween {

    override public function destroy()
    	{
    		this.destroy();
    		sprite = null;
    	}
    function isTweenOf(object:Dynamic, ?field:String):Bool
    	{
    		return sprite == object && (field == null || field == "color");
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.tweens.misc.ColorTween.new");
    }
    public function tween(Duration:Float, FromColor:FlxColor, ToColor:FlxColor, ?Sprite:FlxSprite):ColorTween
    	{
    		color = startColor = FromColor;
    		endColor = ToColor;
    		duration = Duration;
    		sprite = Sprite;
    		start();
    		return this;
    	}
    function update(elapsed:Float):Void
    	{
    		this.update(elapsed);
    		color = FlxColor.interpolate(startColor, endColor, scale);

    		if (sprite != null)
    		{
    			sprite.color = color;
    			sprite.alpha = color.alphaFloat;
    		}
    	}
}
