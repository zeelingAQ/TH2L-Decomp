package sys;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileSystem {

    public static function absolutePath(relPath:String):String
    	{
    		return null;
    	}
    public function createDirectory():Dynamic {
        throw new haxe.Exception("TODO sys.FileSystem.createDirectory");
    }
    public function deleteDirectory():Dynamic {
        throw new haxe.Exception("TODO sys.FileSystem.deleteDirectory");
    }
    public function deleteFile():Dynamic {
        throw new haxe.Exception("TODO sys.FileSystem.deleteFile");
    }
    public static function exists(path:String):Bool
    	{
    		return false;
    	}
    public static function isDirectory(path:String):Bool
    	{
    		return false;
    	}
    public static function readDirectory(path:String):Array<String> {}
    public static function stat(path:String):sys.FileStat
    	{
    		return null;
    	}
}
