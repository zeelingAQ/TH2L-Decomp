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
    		super.onInit();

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
    		super.onUpdate(bytesLoaded, bytesTotal);
    		#end
    	}
    public function this_onAddedToStage():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DefaultPreloader.this_onAddedToStage");
    }
    public function this_onComplete():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DefaultPreloader.this_onComplete");
    }
    public function this_onEnterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DefaultPreloader.this_onEnterFrame");
    }
    public function this_onProgress():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DefaultPreloader.this_onProgress");
    }
}
