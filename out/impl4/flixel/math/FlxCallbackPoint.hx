package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxCallbackPoint {

    override public function destroy():Void
    	{
    		super.destroy();
    		_setXCallback = null;
    		_setYCallback = null;
    		_setXYCallback = null;
    	}
    public inline function new(x:Float = 0, y:Float = 0)
    	{
    		this = FlxPoint.get(x, y);
    	}
    public function put():Void
    	{
    		#if FLX_POINT_POOL
    		if (!_inPool)
    		{
    			_inPool = true;
    			_weak = false;
    			pool.putUnsafe(this);
    		}
    		#end
    	}
    public function set(x:Float = 0, y:Float = 0):FlxBasePoint
    	{
    		this.x = x;
    		this.y = y;
    		return this;
    	}
    inline function set_x(x:Float):Float
    	{
    		return this.x = x;
    	}
    inline function set_y(y:Float):Float
    	{
    		return this.y = y;
    	}
}
