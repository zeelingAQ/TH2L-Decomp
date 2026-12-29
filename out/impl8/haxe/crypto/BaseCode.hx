package haxe.crypto;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BaseCode {

    public function decodeBytes(b:haxe.io.Bytes):haxe.io.Bytes {
    		#if (neko && !interp)
    		return haxe.io.Bytes.ofData(base_decode(b.getData(), base.getData()));
    		#else
    		var nbits = this.nbits;
    		var base = this.base;
    		if (this.tbl == null)
    			initTable();
    		var tbl = this.tbl;
    		var size = (b.length * nbits) >> 3;
    		var out = haxe.io.Bytes.alloc(size);
    		var buf = 0;
    		var curbits = 0;
    		var pin = 0;
    		var pout = 0;
    		while (pout < size) {
    			while (curbits < 8) {
    				curbits += nbits;
    				buf <<= nbits;
    				var i = tbl[b.get(pin++)];
    				if (i == -1)
    					throw "BaseCode : invalid encoded char";
    				buf |= i;
    			}
    			curbits -= 8;
    			out.set(pout++, (buf >> curbits) & 0xFF);
    		}
    		return out;
    		#end
    	}
    public function decodeString(s:String) {
    		#if (neko && !interp)
    		return neko.NativeString.toString(base_decode(neko.NativeString.ofString(s), base.getData()));
    		#else
    		return decodeBytes(haxe.io.Bytes.ofString(s)).toString();
    		#end
    	}
    public function initTable():Dynamic {
        throw new haxe.Exception("TODO haxe.crypto.BaseCode.initTable");
    }
    public function new(base:haxe.io.Bytes) {
    		var len = base.length;
    		var nbits = 1;
    		while (len > 1 << nbits)
    			nbits++;
    		if (nbits > 8 || len != 1 << nbits)
    			throw "BaseCode : base length must be a power of two.";
    		this.base = base;
    		this.nbits = nbits;
    	}
}
