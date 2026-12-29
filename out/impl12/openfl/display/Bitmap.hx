package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Bitmap {
    // ---- 字段（成员表实证，2 个）----
    public var height:Dynamic;
    public var width:Dynamic;

    @:noCompletion private function __enterFrame(deltaTime:Int):Void
    	{
    		if (__bitmapData != null && __bitmapData.image != null && __bitmapData.image.version != __imageVersion)
    		{
    			__setRenderDirty();
    		}
    	}
    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Bitmap.__getBounds");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Bitmap.__hitTest");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Bitmap.__hitTestMask");
    }
    private function get_bitmapData():BitmapData;
    	private function get_pixelSnapping():PixelSnapping;
    	private function get_smoothing():Bool;
    	private function set_bitmapData(value:BitmapData):BitmapData;
    	private function set_pixelSnapping(value:PixelSnapping):PixelSnapping;
    	private function set_smoothing(value:Bool):Bool;
    	#end
    }
    #else
    typedef Bitmap = openfl.display.Bitmap;
    #end
    public function new(bitmapData:BitmapData = null, pixelSnapping:PixelSnapping = null, smoothing:Bool = false)
    	{
    		super();

    		__drawableType = BITMAP;
    		__bitmapData = bitmapData;
    		this.pixelSnapping = pixelSnapping;
    		this.smoothing = smoothing;

    		if (pixelSnapping == null)
    		{
    			this.pixelSnapping = PixelSnapping.AUTO;
    		}
    	}
    private function set_bitmapData(value:BitmapData):BitmapData;
    	private function set_pixelSnapping(value:PixelSnapping):PixelSnapping;
    	private function set_smoothing(value:Bool):Bool;
    	#end
    }
    #else
    typedef Bitmap = openfl.display.Bitmap;
    #end
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
}
