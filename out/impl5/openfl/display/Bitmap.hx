package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Bitmap {
    // ---- 字段（成员表实证，2 个）----
    public var height:Dynamic;
    public var width:Dynamic;

    public function __enterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Bitmap.__enterFrame");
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
    public function get_bitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Bitmap.get_bitmapData");
    }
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
    public function set_bitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Bitmap.set_bitmapData");
    }
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
}
