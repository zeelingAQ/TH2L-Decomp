package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LoaderInfo {

    public function __complete():Dynamic {
        throw new haxe.Exception("TODO openfl.display.LoaderInfo.__complete");
    }
    public function __update():Dynamic {
        throw new haxe.Exception("TODO openfl.display.LoaderInfo.__update");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.LoaderInfo.boot");
    }
    @SuppressWarnings("checkstyle:FieldDocComment")
    	public static function create(loader:Loader):LoaderInfo
    	{
    		var loaderInfo = new LoaderInfo();
    		loaderInfo.uncaughtErrorEvents = new UncaughtErrorEvents();

    		if (loader != null)
    		{
    			loaderInfo.loader = loader;
    		}
    		else
    		{
    			loaderInfo.url = __rootURL;
    		}

    		return loaderInfo;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.display.LoaderInfo.new");
    }
}
