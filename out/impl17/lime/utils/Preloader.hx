package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Preloader {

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
    @:noCompletion private function loadedAssetLibrary(name:String = null):Void
    	{
    		loadedLibraries++;

    		var current = loadedLibraries;
    		if (!preloadStarted) current++;

    		var totalLibraries = libraries.length + libraryNames.length;

    		if (name != null)
    		{
    			Log.verbose("Loaded asset library: " + name + " [" + current + "/" + totalLibraries + "]");
    		}
    		else
    		{
    			Log.verbose("Loaded asset library [" + current + "/" + totalLibraries + "]");
    		}

    		updateProgress();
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
    @:noCompletion private function start():Void
    	{
    		if (complete || simulateProgress || !preloadComplete) return;

    		complete = true;

    		#if flash
    		if (Lib.current.contains(this))
    		{
    			Lib.current.removeChild(this);
    		}
    		#end

    		onComplete.dispatch();
    	}
    @:noCompletion private function update(loaded:Int, total:Int):Void {}
    @:noCompletion private function updateProgress():Void
    	{
    		if (!simulateProgress)
    		{
    			onProgress.dispatch(bytesLoaded, bytesTotal);
    		}

    		#if !disable_preloader_assets
    		if (#if flash loadedStage && #end loadedLibraries == libraries.length && !initLibraryNames)
    		{
    			initLibraryNames = true;

    			for (name in libraryNames)
    			{
    				Log.verbose("Preloading asset library: " + name);

    				Assets.loadLibrary(name)
    					.onProgress(function(loaded, total)
    					{
    						if (total > 0)
    						{
    							if (!bytesTotalCache.exists(name))
    							{
    								bytesTotalCache.set(name, total);
    								bytesTotal += (total - 200);
    							}

    							if (loaded > total) loaded = total;

    							if (!bytesLoadedCache2.exists(name))
    							{
    								bytesLoaded += loaded;
    							}
    							else
    							{
    								bytesLoaded += loaded - bytesLoadedCache2.get(name);
    							}

    							bytesLoadedCache2.set(name, loaded);

    							if (!simulateProgress)
    							{
    								onProgress.dispatch(bytesLoaded, bytesTotal);
    							}
    						}
    					})
    					.onComplete(function(library)
    					{
    						var total = 200;

    						if (bytesTotalCache.exists(name))
    						{
    							total = bytesTotalCache.get(name);
    						}

    						if (!bytesLoadedCache2.exists(name))
    						{
    							bytesLoaded += total;
    						}
    						else
    						{
    							bytesLoaded += total - bytesLoadedCache2.get(name);
    						}

    						loadedAssetLibrary(name);
    					})
    					.onError(function(e)
    					{
    						Log.error(e);
    					});
    			}
    		}
    		#end

    		if (!simulateProgress #if flash && loadedStage #end
    			&& loadedLibraries == (libraries.length + libraryNames.length))
    		{
    			if (!preloadComplete)
    			{
    				preloadComplete = true;

    				Log.verbose("Preload complete");
    			}

    			start();
    		}
    	}
}
