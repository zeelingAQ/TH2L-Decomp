package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DefaultPreloader {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DefaultPreloader.boot");
    }
    public function getBackgroundColor():Int
    	{
    		var attributes = Lib.current.stage.window.context.attributes;

    		if (Reflect.hasField(attributes, "background") && attributes.background != null)
    		{
    			return attributes.background;
    		}
    		else
    		{
    			return 0;
    		}
    	}
    public function getHeight():Float
    	{
    		var height = Lib.current.stage.window.height;

    		if (height > 0)
    		{
    			return height;
    		}
    		else
    		{
    			return Lib.current.stage.stageHeight;
    		}
    	}
    public function getWidth():Float
    	{
    		var width = Lib.current.stage.window.width;

    		if (width > 0)
    		{
    			return width;
    		}
    		else
    		{
    			return Lib.current.stage.stageWidth;
    		}
    	}
    public function new(MinDisplayTime:Float = 0, ?AllowedURLs:Array<String>)
    	{
    		super();

    		minDisplayTime = MinDisplayTime;
    		if (AllowedURLs != null)
    			allowedURLs = AllowedURLs;
    		else
    			allowedURLs = [];

    		_startTime = Date.now().getTime();

    		#if !web
    		// just skip the preloader on native targets
    		onLoaded();
    		#end
    	}
    override public function onInit()
    	{
    		this.onInit();

    		Lib.current.stage.scaleMode = StageScaleMode.NO_SCALE;
    		Lib.current.stage.align = StageAlign.TOP_LEFT;
    		create();
    		addEventListener(Event.ENTER_FRAME, onEnterFrame);
    		checkSiteLock();
    	}
    override public function onLoaded()
    	{
    		_loaded = true;
    		_percent = 1;
    	}
    override public function onUpdate(bytesLoaded:Int, bytesTotal:Int)
    	{
    		#if flash
    		if (root.loaderInfo.bytesTotal == 0)
    			bytesTotal = 50000;
    		#end

    		#if web
    		_percent = (bytesTotal != 0) ? bytesLoaded / bytesTotal : 0;
    		#else
    		this.onUpdate(bytesLoaded, bytesTotal);
    		#end
    	}
    @:noCompletion private function this_onAddedToStage(event:Event):Void
    	{
    		removeEventListener(Event.ADDED_TO_STAGE, this_onAddedToStage);

    		onInit();
    		onUpdate(loaderInfo.bytesLoaded, loaderInfo.bytesTotal);

    		addEventListener(ProgressEvent.PROGRESS, this_onProgress);
    		addEventListener(Event.COMPLETE, this_onComplete);
    	}
    @:noCompletion private function this_onComplete(event:Event):Void
    	{
    		event.preventDefault();

    		removeEventListener(ProgressEvent.PROGRESS, this_onProgress);
    		removeEventListener(Event.COMPLETE, this_onComplete);

    		onLoaded();
    	}
    @:noCompletion private function this_onEnterFrame(event:Event):Void
    	{
    		var elapsed = Lib.getTimer() - startAnimation;
    		var total = endAnimation - startAnimation;

    		var percent = elapsed / total;

    		if (percent < 0) percent = 0;
    		if (percent > 1) percent = 1;

    		outline.alpha = progress.alpha = percent;
    	}
    @:noCompletion private function this_onProgress(event:ProgressEvent):Void
    	{
    		onUpdate(Std.int(event.bytesLoaded), Std.int(event.bytesTotal));
    	}
}
