package sys.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileInput {
    // ---- 字段（成员表实证，3 个）----
    public var readByte:Dynamic;
    public var readBytes:Dynamic;
    public var close:Dynamic;

    public function close():Dynamic {
        throw new haxe.Exception("TODO sys.io.FileInput.close");
    }
    private function new(fd:Int)
    	{
    		this.fd = fd;
    		pos = 0;
    	}
    public function readByte():Dynamic {
        throw new haxe.Exception("TODO sys.io.FileInput.readByte");
    }
    override public function readBytes(s:Bytes, pos:Int, len:Int):Int
    	{
    		return 0;
    	}
}
