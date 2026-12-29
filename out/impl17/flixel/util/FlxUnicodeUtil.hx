package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxUnicodeUtil {

    public static inline function uCharCodeAt(s:String, index:Int):Null<Int>
    	{
    		return (s : UnicodeString).charCodeAt(index);
    	}
    public static inline function uEquals(a:String, b:String):Bool
    	{
    		return (a : UnicodeString) == (b : UnicodeString);
    	}
    public static inline function uLength(s:String):Int
    	{
    		return (s : UnicodeString).length;
    	}
    public static inline function uSub(s:String, pos:Int, len:Int):String
    	{
    		return (s : UnicodeString).substr(pos, len);
    	}
}
