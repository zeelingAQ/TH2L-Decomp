package sys.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class File {
    // ---- 字段（成员表实证，7 个）----
    public var getContent:Dynamic;
    public var getBytes:Dynamic;
    public var saveContent:Dynamic;
    public var saveBytes:Dynamic;
    public var read:Dynamic;
    public var write:Dynamic;
    public var copy:Dynamic;

    public static function copy(srcPath:String, dstPath:String):Void {}
    public static function getBytes(path:String):haxe.io.Bytes
    	{
    		return null;
    	}
    public static function getContent(path:String):String
    	{
    		var file = new FlashFile(path);
    		var stream = new FileStream();
    		stream.open(file, FileMode.READ);
    		var content = stream.readUTFBytes(stream.bytesAvailable);
    		stream.close();
    		return content;
    	}
    public static function read(path:String, binary:Bool = true):FileInput
    	{
    		return null;
    	}
    public static function saveBytes(path:String, bytes:haxe.io.Bytes):Void {}
    public static function saveContent(path:String, content:String):Void {}
    public static function write(path:String, binary:Bool = true):FileOutput
    	{
    		return null;
    	}
}
