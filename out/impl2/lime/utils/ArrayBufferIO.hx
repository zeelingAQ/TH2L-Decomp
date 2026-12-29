package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ArrayBufferIO {
    // ---- 字段（成员表实证，4 个）----
    public var getInt16:Dynamic;
    public var getInt16_BE:Dynamic;
    public var setInt16:Dynamic;
    public var setInt16_BE:Dynamic;

    public static function getInt16(buffer:ArrayBuffer, byteOffset:Int):Int
    	{
    		#if cpp
    		untyped return __global__.__hxcpp_memory_get_i16(buffer.getData(), byteOffset);
    		#else
    		var ch1 = buffer.get(byteOffset);
    		var ch2 = buffer.get(byteOffset + 1);

    		var val = ((ch2 << 8) | ch1);

    		return ((val & 0x8000) != 0) ? (val - 0x10000) : (val);
    		#end
    	}
    public static function getInt16_BE(buffer:ArrayBuffer, byteOffset:Int):Int
    	{
    		#if cpp
    		untyped return __global__.__hxcpp_memory_get_i16(buffer.getData(), byteOffset);
    		#else
    		var ch1 = buffer.get(byteOffset);
    		var ch2 = buffer.get(byteOffset + 1);

    		var val = ((ch1 << 8) | ch2);

    		return ((val & 0x8000) != 0) ? (val - 0x10000) : (val);
    		#end
    	}
    public static function setInt16(buffer:ArrayBuffer, byteOffset:Int, value:Int)
    	{
    		#if cpp
    		untyped __global__.__hxcpp_memory_set_i16(buffer.getData(), byteOffset, value);
    		#elseif neko
    		if (value == null) value = 0;
    		untyped var b = buffer.b;
    		untyped __dollar__sset(b, byteOffset, (value) & 0xff);
    		untyped __dollar__sset(b, byteOffset + 1, (value >> 8) & 0xff);
    		#else
    		buffer.set(byteOffset, (value) & 0xff);
    		buffer.set(byteOffset + 1, (value >> 8) & 0xff);
    		#end
    	}
    public static function setInt16_BE(buffer:ArrayBuffer, byteOffset:Int, value:Int)
    	{
    		#if cpp
    		untyped __global__.__hxcpp_memory_set_i16(buffer.getData(), byteOffset, value);
    		#elseif neko
    		if (value == null) value = 0;
    		untyped var b = buffer.b;
    		untyped __dollar__sset(b, byteOffset, (value >> 8) & 0xff);
    		untyped __dollar__sset(b, byteOffset + 1, (value) & 0xff);
    		#else
    		buffer.set(byteOffset, (value >> 8) & 0xff);
    		buffer.set(byteOffset + 1, (value) & 0xff);
    		#end
    	}
}
