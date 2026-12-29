package haxe.crypto;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Adler32 {

    public function equals(a:Adler32) {
    		return a.a1 == a1 && a.a2 == a2;
    	}
    public function new() {
    		a1 = 1;
    		a2 = 0;
    	}
    public static function read(i:haxe.io.Input) {
    		var a = new Adler32();
    		var a2a = i.readByte();
    		var a2b = i.readByte();
    		var a1a = i.readByte();
    		var a1b = i.readByte();
    		a.a1 = (a1a << 8) | a1b;
    		a.a2 = (a2a << 8) | a2b;
    		return a;
    	}
    public function update(b:haxe.io.Bytes, pos:Int, len:Int) {
    		var a1 = a1, a2 = a2;
    		var p = pos, end = pos + len;
    		while (p < end) {
    			var n = p + BLOCK;
    			if (n > end)
    				n = end;
    			while (p < n) {
    				a1 += b.get(p++);
    				a2 += a1;
    			}
    			a1 %= 65521;
    			a2 %= 65521;
    		}
    		this.a1 = a1;
    		this.a2 = a2;
    	}
}
