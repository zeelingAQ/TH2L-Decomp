package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FPHelper {

    public static function doubleToI64(v:Float):Int64 @:privateAccess {
    		// Pack as double, unpack as two little-endian 32-bit signed ints
    		var ints = Struct.unpack("<ii", Struct.pack("<d", v));
    		i64tmp.set_low(ints[0]);
    		i64tmp.set_high(ints[1]);
    		return i64tmp;
    	}
    }
    public static inline function floatToI32(f:Float):Int32 {
    		// Pack as float, unpack as little-endian 32-bit signed int
    		return Struct.unpack("<i", Struct.pack("<f", f))[0];
    	}
    public static inline function i32ToFloat(i:Int32):Float {
    		// Pack as little-endian 32-bit signed int, unpack as float
    		return Struct.unpack("<f", Struct.pack("<i", i))[0];
    	}
    public static inline function i64ToDouble(low:Int32, high:Int32):Float {
    		// Pack two 32-bit ints as little-endian, unpack as double
    		return Struct.unpack("<d", Struct.pack("<ii", low, high))[0];
    	}
}
