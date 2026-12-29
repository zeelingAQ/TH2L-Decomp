package sys.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileOutput {

    public function close():Dynamic {
        throw new haxe.Exception("TODO sys.io.FileOutput.close");
    }
    private function new(fd:Int)
    	{
    		this.fd = fd;
    		pos = 0;
    	}
    public function writeByte():Dynamic {
        throw new haxe.Exception("TODO sys.io.FileOutput.writeByte");
    }
    override public function writeBytes(s:Bytes, pos:Int, len:Int):Int
    	{
    		return 0;
    	}
}
