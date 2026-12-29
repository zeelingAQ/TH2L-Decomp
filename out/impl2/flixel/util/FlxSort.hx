package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSort {
    // ---- 字段（成员表实证，2 个）----
    public var byY:Dynamic;
    public var byValues:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxSort.boot");
    }
    public static inline function byValues(Order:Int, Value1:Float, Value2:Float):Int
    	{
    		var result:Int = 0;

    		if (Value1 < Value2)
    		{
    			result = Order;
    		}
    		else if (Value1 > Value2)
    		{
    			result = -Order;
    		}

    		return result;
    	}
    public static inline function byY(Order:Int, Obj1:FlxObject, Obj2:FlxObject):Int
    	{
    		return byValues(Order, Obj1.y, Obj2.y);
    	}
}
