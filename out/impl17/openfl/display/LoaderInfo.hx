package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LoaderInfo {

    @:noCompletion private function __complete():Void
    	{
    		if (!__completed)
    		{
    			if (bytesLoaded < bytesTotal)
    			{
    				bytesLoaded = bytesTotal;
    			}

    			__update(bytesLoaded, bytesTotal);
    			__completed = true;

    			dispatchEvent(new Event(Event.COMPLETE));
    		}
    	}
    @:noCompletion private function __update(bytesLoaded:Int, bytesTotal:Int):Void
    	{
    		this.bytesLoaded = bytesLoaded;
    		this.bytesTotal = bytesTotal;

    		dispatchEvent(new ProgressEvent(ProgressEvent.PROGRESS, false, false, bytesLoaded, bytesTotal));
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
    private function new();
    	public static function getLoaderInfoByDefinition(object:Dynamic):LoaderInfo;
}
