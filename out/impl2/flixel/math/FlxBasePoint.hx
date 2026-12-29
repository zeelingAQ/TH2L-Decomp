package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBasePoint {
    // ---- 字段（成员表实证，27 个）----
    public var x:Dynamic;
    public var y:Dynamic;
    public var set:Dynamic;
    public var put:Dynamic;
    public var putWeak:Dynamic;
    public var equals:Dynamic;
    public var destroy:Dynamic;
    public var toString:Dynamic;
    public var set_x:Dynamic;
    public var set_y:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;
    public var toString:Dynamic;
    public var set:Dynamic;
    public var set_x:Dynamic;
    public var set_y:Dynamic;
    public var destroy:Dynamic;
    public var put:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;
    public var set:Dynamic;
    public var equals:Dynamic;
    public var toString:Dynamic;
    public var get:Dynamic;
    public var equals:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxBasePoint.boot");
    }
    override public function destroy():Void
    	{
    		super.destroy();
    		_setXCallback = null;
    		_setYCallback = null;
    		_setXYCallback = null;
    	}
    public inline function equals(point:FlxBasePoint):Bool
    	{
    		var result = FlxMath.equal(x, point.x) && FlxMath.equal(y, point.y);
    		point.putWeak();
    		return result;
    	}
    public static inline function get(x:Float = 0, y:Float = 0):FlxPoint
    	{
    		return FlxBasePoint.get(x, y);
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
    public inline function putWeak():Void
    	{
    		#if FLX_POINT_POOL
    		if (_weak)
    		{
    			put();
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
    public inline function toString():String
    	{
    		return FlxStringUtil.getDebugString([LabelValuePair.weak("x", x), LabelValuePair.weak("y", y)]);
    	}
    public static inline function weak(x:Float = 0, y:Float = 0):FlxPoint
    	{
    		return FlxBasePoint.weak(x, y);
    	}
}
