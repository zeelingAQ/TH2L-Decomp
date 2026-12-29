package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Preloader {
    // ---- 字段（成员表实证，7 个）----
    public var addLibrary:Dynamic;
    public var addLibraryName:Dynamic;
    public var load:Dynamic;
    public var loadedAssetLibrary:Dynamic;
    public var start:Dynamic;
    public var update:Dynamic;
    public var updateProgress:Dynamic;

    public function addLibrary(library:#if !disable_preloader_assets AssetLibrary #else Dynamic #end):Void
    	{
    		libraries.push(library);
    	}
    public function addLibraryName(name:String):Void
    	{
    		if (libraryNames.indexOf(name) == -1)
    		{
    			libraryNames.push(name);
    		}
    	}
    public function load():Void
    	{
    		for (library in libraries)
    		{
    			bytesTotal += library.bytesTotal;
    		}

    		loadedLibraries = -1;
    		preloadStarted = false;

    		for (library in libraries)
    		{
    			Log.verbose("Preloading asset library");

    			library.load()
    				.onProgress(function(loaded, total)
    				{
    					if (!bytesLoadedCache.exists(library))
    					{
    						bytesLoaded += loaded;
    					}
    					else
    					{
    						bytesLoaded += loaded - bytesLoadedCache.get(library);
    					}

    					bytesLoadedCache.set(library, loaded);

    					if (!simulateProgress)
    					{
    						onProgress.dispatch(bytesLoaded, bytesTotal);
    					}
    				})
    				.onComplete(function(_)
    				{
    					if (!bytesLoadedCache.exists(library))
    					{
    						bytesLoaded += library.bytesTotal;
    					}
    					else
    					{
    						bytesLoaded += Std.int(library.bytesTotal) - bytesLoadedCache.get(library);
    					}

    					loadedAssetLibrary();
    				})
    				.onError(function(e)
    				{
    					Log.error(e);
    				});
    		}

    		// TODO: Handle bytes total better

    		for (name in libraryNames)
    		{
    			bytesTotal += 200;
    		}

    		loadedLibraries++;
    		preloadStarted = true;
    		updateProgress();
    	}
    public function loadedAssetLibrary():Dynamic {
        throw new haxe.Exception("TODO lime.utils.Preloader.loadedAssetLibrary");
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
        throw new haxe.Exception("TODO lime.utils.Preloader.start");
    }
    public function update():Dynamic {
        throw new haxe.Exception("TODO lime.utils.Preloader.update");
    }
    public function updateProgress():Dynamic {
        throw new haxe.Exception("TODO lime.utils.Preloader.updateProgress");
    }
}
