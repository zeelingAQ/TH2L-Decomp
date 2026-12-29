package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Utf8 {

    public function addChar(c:Int):Void {
    		__b += uchr(c);
    	}
    inline function new(s:StringU8)
    	{
    		this = s;
    	}
    public inline function toString():String
    	{
    		return this.toString();
    	}
}
