package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Preloader {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Preloader.boot");
    }
    public function display_onUnload():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Preloader.display_onUnload");
    }
    public function new()
    	{
    		// TODO: Split out core preloader support from generic Preloader type

    		#if flash
    		super();
    		#end

    		bytesLoaded = 0;
    		bytesTotal = 0;

    		libraries = new Array<#if !disable_preloader_assets AssetLibrary #else Dynamic #end>();
    		libraryNames = new Array<String>();

    		onProgress.add(update);

    		#if simulate_preloader
    		var preloadTime = Std.parseInt(Compiler.getDefine("simulate_preloader"));

    		if (preloadTime == 1)
    		{
    			preloadTime = 3000;
    		}

    		var startTime = System.getTimer();
    		var currentTime = 0;
    		var timeStep = Std.int(1000 / 60);
    		var timer = new Timer(timeStep);

    		simulateProgress = true;

    		timer.run = function()
    		{
    			currentTime = System.getTimer() - startTime;
    			if (currentTime > preloadTime) currentTime = preloadTime;
    			onProgress.dispatch(currentTime, preloadTime);

    			if (currentTime >= preloadTime)
    			{
    				timer.stop();

    				simulateProgress = false;
    				start();
    			}
    		};
    		#end

    		#if flash
    		Lib.current.addChild(this);

    		Lib.current.loaderInfo.addEventListener(flash.events.Event.COMPLETE, loaderInfo_onComplete);
    		Lib.current.loaderInfo.addEventListener(flash.events.Event.INIT, loaderInfo_onInit);
    		Lib.current.loaderInfo.addEventListener(ProgressEvent.PROGRESS, loaderInfo_onProgress);
    		Lib.current.addEventListener(flash.events.Event.ENTER_FRAME, current_onEnter);
    		#end
    	}
    public function start():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Preloader.start");
    }
    public function update():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Preloader.update");
    }
}
