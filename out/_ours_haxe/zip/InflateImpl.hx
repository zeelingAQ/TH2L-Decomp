package haxe.zip;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class InflateImpl {

    public function addByte(c) {
    		if (pos == BUFSIZE)
    			slide();
    		buffer.set(pos, c);
    		pos++;
    	}
    public function addBytes(b, p, len) {
    		if (pos + len > BUFSIZE)
    			slide();
    		buffer.blit(pos, b, p, len);
    		pos += len;
    	}
    public function addDist():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.addDist");
    }
    public function addDistOne():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.addDistOne");
    }
    public function applyHuffman():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.applyHuffman");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.boot");
    }
    public function buildFixedHuffman():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.buildFixedHuffman");
    }
    public function getBit():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.getBit");
    }
    public function getBits():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.getBits");
    }
    public function getRevBits():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.getRevBits");
    }
    public function inflateLengths():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.inflateLengths");
    }
    public function inflateLoop():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.inflateLoop");
    }
    public function new(hasCrc) {
    		buffer = haxe.io.Bytes.alloc(BUFSIZE);
    		pos = 0;
    		if (hasCrc)
    			crc = new Adler32();
    	}
    public function readBytes(b, pos, len) {
    		needed = len;
    		outpos = pos;
    		output = b;
    		if (len > 0)
    			while (inflateLoop()) {}
    		return len - needed;
    	}
    public function resetBits():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.InflateImpl.resetBits");
    }
}
