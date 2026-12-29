package flixel.tweens.misc;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NumTween {

    override public function destroy():Void
    	{
    		super.destroy();
    		_tweenFunction = null;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.misc.NumTween.new");
    }
    public function tween(fromValue:Float, toValue:Float, duration:Float, ?tweenFunction:Float->Void):NumTween
    	{
    		_tweenFunction = tweenFunction;
    		_start = value = fromValue;
    		_range = toValue - value;
    		this.duration = duration;
    		start();
    		return this;
    	}
    override function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		value = _start + _range * scale;

    		if (_tweenFunction != null)
    			_tweenFunction(value);
    	}
}
