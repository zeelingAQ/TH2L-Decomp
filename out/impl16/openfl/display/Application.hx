package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Application {

    @:noCompletion private function __checkForAllWindowsClosed():Void
    	{
    		// air handles this automatically with NativeApplication.autoExit
    		#if !air
    		if (__windows.length == 0)
    		{
    			#if !lime_doc_gen
    			System.exit(0);
    			#end
    		}
    		#end
    	}
    @:noCompletion private function __onModuleExit(code:Int):Void
    	{
    		__backend.exit();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Application.boot");
    }
    public function createWindow(attributes:WindowAttributes):Window
    	{
    		var window = __createWindow(attributes);
    		__addWindow(window);
    		return window;
    	}
    public function exec():Int
    	{
    		Application.current = this;

    		return __backend.exec();
    	}
    public function new()
    	{
    		super();

    		if (Application.current == null)
    		{
    			Application.current = this;
    		}

    		meta = new Map();
    		modules = new Array();
    		__windowByID = new Map();
    		__windows = new Array();

    		__backend = new ApplicationBackend(this);

    		__registerLimeModule(this);

    		__preloader = new Preloader();
    		__preloader.onProgress.add(onPreloadProgress);
    		__preloader.onComplete.add(onPreloadComplete);
    	}
}
