package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Input {

    public function close():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.close");
    }
    public function read(buf:RawPointer<UInt8>, len:SizeT):UInt64
    	{
    		final remaining:UInt64 = untyped __cpp__('{0} - {1}', size, offset);

    		if (untyped __cpp__('{0} > {1}', remaining, 0))
    		{
    			final read:UInt64 = untyped __cpp__('{0} < {1} ? {0} : {1}', len, remaining);

    			Stdlib.nativeMemcpy(untyped buf, untyped RawConstPointer.addressOf(untyped __cpp__('{0}[{1}]', data, offset)), untyped __cpp__('{0}', read));

    			untyped __cpp__('{0} += {1}', offset, read);

    			return read;
    		}

    		return 0;
    	}
    public function readByte():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readByte");
    }
    public function readBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readBytes");
    }
    public function readFullBytes():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readFullBytes");
    }
    public function readInt16():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readInt16");
    }
    public function readInt32():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readInt32");
    }
    public function readLine():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readLine");
    }
    public function readString():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readString");
    }
    public function readUInt16():Dynamic {
        throw new haxe.Exception("TODO haxe.io.Input.readUInt16");
    }
}
