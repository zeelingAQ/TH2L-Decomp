package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BytesBuffer {

    public function getBytes():Bytes {
    		var bytes = @:privateAccess new Bytes(length, b);
    		b = null;
    		return bytes;
    	}
    public function new() {
    		b = "";
    	}
}
