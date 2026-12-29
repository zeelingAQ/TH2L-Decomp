package flixel.tweens.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CubicMotion {
    // ---- 字段（成员表实证，2 个）----
    public var setMotion:Dynamic;
    public var update:Dynamic;

    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.motion.CubicMotion.new");
    }
    public function setMotion(fromX:Float, fromY:Float, aX:Float, aY:Float, bX:Float, bY:Float, toX:Float, toY:Float, duration:Float):CubicMotion
    	{
    		x = _fromX = fromX;
    		y = _fromY = fromY;
    		_aX = aX;
    		_aY = aY;
    		_bX = bX;
    		_bY = bY;
    		_toX = toX;
    		_toY = toY;
    		this.duration = duration;
    		start();
    		return this;
    	}
    override function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		x = scale * scale * scale * (_toX + 3 * (_aX - _bX) - _fromX)
    			+ 3 * scale * scale * (_fromX - 2 * _aX + _bX)
    			+ 3 * scale * (_aX - _fromX)
    			+ _fromX;
    		y = scale * scale * scale * (_toY + 3 * (_aY - _bY) - _fromY)
    			+ 3 * scale * scale * (_fromY - 2 * _aY + _bY)
    			+ 3 * scale * (_aY - _fromY)
    			+ _fromY;
    		if (finished)
    		{
    			postUpdate();
    		}
    	}
}
