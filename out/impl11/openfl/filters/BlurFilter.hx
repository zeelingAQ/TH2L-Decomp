package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BlurFilter {

    @:noCompletion private function __applyFilter(bitmapData:BitmapData, sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point):BitmapData
    	{
    		#if lime
    		var time = Timer.stamp();
    		var finalImage = ImageDataUtil.gaussianBlur(bitmapData.image, sourceBitmapData.image, sourceRect.__toLimeRectangle(), destPoint.__toLimeVector2(),
    			__blurX, __blurY, __quality);
    		var elapsed = Timer.stamp() - time;
    		// trace("blurX: " + __blurX + " blurY: " + __blurY + " quality: " + __quality + " elapsed: " + elapsed * 1000 + "ms");
    		if (finalImage == bitmapData.image) return bitmapData;
    		#end
    		return sourceBitmapData;
    	}
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.__initShader");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		return new BlurFilter(__blurX, __blurY, __quality);
    	}
    private function get_blurX():Float;
    	private function get_blurY():Float;
    	private function get_quality():Int;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_quality(value:Int):Int;
    	#end
    }
    #else
    typedef BlurFilter = openfl.filters.BlurFilter;
    #end
    private function get_blurY():Float;
    	private function get_quality():Int;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_quality(value:Int):Int;
    	#end
    }
    #else
    typedef BlurFilter = openfl.filters.BlurFilter;
    #end
    private function get_quality():Int;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_quality(value:Int):Int;
    	#end
    }
    #else
    typedef BlurFilter = openfl.filters.BlurFilter;
    #end
    public function new(blurX:Float = 4, blurY:Float = 4, quality:Int = 1)
    	{
    		super();

    		this.blurX = blurX;
    		this.blurY = blurY;
    		this.quality = quality;

    		__needSecondBitmapData = true;
    		__preserveObject = false;
    		__renderDirty = true;
    	}
    private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_quality(value:Int):Int;
    	#end
    }
    #else
    typedef BlurFilter = openfl.filters.BlurFilter;
    #end
    private function set_blurY(value:Float):Float;
    	private function set_quality(value:Int):Int;
    	#end
    }
    #else
    typedef BlurFilter = openfl.filters.BlurFilter;
    #end
    private function set_quality(value:Int):Int;
    	#end
    }
    #else
    typedef BlurFilter = openfl.filters.BlurFilter;
    #end
}
