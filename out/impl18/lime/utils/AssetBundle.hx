package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AssetBundle {

    @:noCompletion private static function __extractBundle(input:Input):AssetBundle
    	{
    		var entries = Reader.readZip(input);

    		var bundle = new AssetBundle();

    		for (entry in entries)
    		{
    			if (entry.compressed)
    			{
    				var bytes:LimeBytes = entry.data;
    				bundle.data.set(entry.fileName, bytes.decompress(DEFLATE));
    			}
    			else
    			{
    				bundle.data.set(entry.fileName, entry.data);
    			}
    			bundle.paths.push(entry.fileName);
    		}

    		return bundle;
    	}
    public static function fromBytes(bytes:Bytes):AssetBundle
    	{
    		var input = new BytesInput(bytes);
    		return __extractBundle(input);
    	}
    public static function fromFile(path:String):AssetBundle
    	{
    		#if sys
    		var input = File.read(path);
    		return __extractBundle(input);
    		#else
    		return null;
    		#end
    	}
    public static function loadFromBytes(bytes:Bytes):Future<AssetBundle>
    	{
    		return Future.withValue(fromBytes(bytes));
    	}
    public static function loadFromFile(path:String):Future<AssetBundle>
    	{
    		return LimeBytes.loadFromFile(path).then(loadFromBytes);
    	}
    public function new()
    	{
    		// compressed = new Map();
    		data = new Map();
    		paths = new Array();
    	}
}
