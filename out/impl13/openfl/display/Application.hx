package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Application {

    @:noCompletion override private function __checkForAllWindowsClosed():Void
    	{
    		if (__windows.length > 0)
    		{
    			return;
    		}
    		#if ((sys || air) && (!flash_doc_gen || air_doc_gen))
    		if (!NativeApplication.nativeApplication.autoExit)
    		{
    			return;
    		}
    		#end
    		#if (!flash && sys && (!flash_doc_gen || air_doc_gen))
    		#if (openfl_pool_events && !flash)
    		var exitingEvent = Event.__pool.get();
    		exitingEvent.type = Event.EXITING;
    		exitingEvent.cancelable = true;
    		#else
    		var exitingEvent = new Event(Event.EXITING, false, true);
    		#end

    		var result = NativeApplication.nativeApplication.dispatchEvent(exitingEvent);

    		#if (openfl_pool_events && !flash)
    		Event.__pool.release(exitingEvent);
    		#end

    		if (!result)
    		{
    			return;
    		}
    		#end
    		this.__checkForAllWindowsClosed();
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
