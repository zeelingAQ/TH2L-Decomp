package flixel.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBasePreloader {
    // ---- 字段（成员表实证，17 个）----
    public var create:Dynamic;
    public var onInit:Dynamic;
    public var onUpdate:Dynamic;
    public var onEnterFrame:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var onLoaded:Dynamic;
    public var createBitmap:Dynamic;
    public var loadBitmapData:Dynamic;
    public var checkSiteLock:Dynamic;
    public var onUpdate:Dynamic;
    public var create:Dynamic;
    public var update:Dynamic;
    public var destroy:Dynamic;
    public var onInit:Dynamic;
    public var onLoaded:Dynamic;
    public var onUpdate:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxBasePreloader.boot");
    }
    function checkSiteLock():Void
    	{
    		#if web
    		if (_urlChecked)
    			return;

    		if (!isHostUrlAllowed())
    		{
    			removeChildren();
    			removeEventListener(Event.ENTER_FRAME, onEnterFrame);

    			createSiteLockFailureScreen();
    		}
    		else
    		{
    			_urlChecked = true;
    		}
    		#end
    	}
    public function create():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxBasePreloader.create");
    }
    function createBitmap(bitmapDataClass:Class<BitmapData>, onLoad:Bitmap->Void):Bitmap
    	{
    		#if html5
    		var bmp = new Bitmap();
    		bmp.bitmapData = Type.createInstance(bitmapDataClass, [0, 0, true, 0xFFFFFFFF, function(_) onLoad(bmp)]);
    		return bmp;
    		#else
    		var bmp = new Bitmap(Type.createInstance(bitmapDataClass, [0, 0]));
    		onLoad(bmp);
    		return bmp;
    		#end
    	}
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxBasePreloader.destroy");
    }
    function loadBitmapData(bitmapDataClass:Class<BitmapData>, onLoad:BitmapData->Void):BitmapData
    	{
    		#if html5
    		return Type.createInstance(bitmapDataClass, [0, 0, true, 0xFFFFFFFF, onLoad]);
    		#else
    		var bmpData = Type.createInstance(bitmapDataClass, [0, 0]);
    		onLoad(bmpData);
    		return bmpData;
    		#end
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
    function onEnterFrame(E:Event):Void
    	{
    		var time = Date.now().getTime() - _startTime;
    		var min = minDisplayTime * 1000;
    		var percent:Float = _percent;
    		if ((min > 0) && (_percent > time / min))
    			percent = time / min;
    		if (!_destroyed)
    			update(percent);

    		if (_loaded && (min <= 0 || time / min >= 1))
    		{
    			removeEventListener(Event.ENTER_FRAME, onEnterFrame);
    			super.onLoaded();
    			destroy();
    			_destroyed = true;
    		}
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
    public function update():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxBasePreloader.update");
    }
}
