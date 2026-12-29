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
    @:noCompletion private override function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		var bounds = Rectangle.__pool.get();
    		if (__bitmapData != null)
    		{
    			bounds.setTo(0, 0, __bitmapData.width, __bitmapData.height);
    		}
    		else
    		{
    			bounds.setTo(0, 0, 0, 0);
    		}

    		bounds.__transform(bounds, matrix);
    		rect.__expand(bounds.x, bounds.y, bounds.width, bounds.height);
    		Rectangle.__pool.release(bounds);
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (!hitObject.visible || __isMask || __bitmapData == null) return false;
    		if (mask != null && !mask.__hitTestMask(x, y)) return false;

    		__getRenderTransform();

    		var px = __renderTransform.__transformInverseX(x, y);
    		var py = __renderTransform.__transformInverseY(x, y);

    		if (px > 0 && py > 0 && px <= __bitmapData.width && py <= __bitmapData.height)
    		{
    			if (__scrollRect != null && !__scrollRect.contains(px, py))
    			{
    				return false;
    			}

    			if (stack != null && !interactiveOnly)
    			{
    				stack.push(hitObject);
    			}

    			return true;
    		}

    		return false;
    	}
    @:noCompletion private override function __hitTestMask(x:Float, y:Float):Bool
    	{
    		if (__bitmapData == null) return false;

    		__getRenderTransform();

    		var px = __renderTransform.__transformInverseX(x, y);
    		var py = __renderTransform.__transformInverseY(x, y);

    		if (px > 0 && py > 0 && px <= __bitmapData.width && py <= __bitmapData.height)
    		{
    			return true;
    		}

    		return false;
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
