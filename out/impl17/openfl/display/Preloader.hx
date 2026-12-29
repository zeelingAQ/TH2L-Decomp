package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Preloader {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Preloader.boot");
    }
    @:noCompletion private function display_onUnload(event:Event):Void
    	{
    		if (display != null)
    		{
    			display.removeEventListener(Event.UNLOAD, display_onUnload);

    			if (display.parent == Lib.current)
    			{
    				Lib.current.removeChild(display);
    			}

    			Lib.current.stage.focus = null;
    			display = null;
    		}

    		if (ready)
    		{
    			#if lime
    			if (!complete)
    			{
    				complete = true;
    				onComplete.dispatch();
    			}
    			#end
    		}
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
    public function start()
    	{
    		lifeTime = FlxG.random.float(0.6, 0.9);
    		decay = FlxG.random.float(0.8, 1);
    		if(!ClientPrefs.data.flashing)
    		{
    			decay *= 0.5;
    			alpha = 0.5;
    		}
    		else alpha = 1;

    		originalScale = FlxG.random.float(0.75, 1);
    		scale.set(originalScale, originalScale);

    		scrollFactor.set(FlxG.random.float(0.3, 0.75), FlxG.random.float(0.65, 0.75));
    		velocity.set(FlxG.random.float(-40, 40), FlxG.random.float(-175, -250));
    		acceleration.set(FlxG.random.float(-10, 10), 25);
    	}
    function update(elapsed:Float)
    	{
    		lifeTime -= elapsed;
    		if(lifeTime < 0)
    		{
    			lifeTime = 0;
    			alpha -= decay * elapsed;
    			if(alpha > 0)
    			{
    				scale.set(originalScale * alpha, originalScale * alpha);
    			}
    		}
    		this.update(elapsed);
    	}
}
