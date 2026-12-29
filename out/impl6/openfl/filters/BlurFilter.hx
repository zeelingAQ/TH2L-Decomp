package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BlurFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.__applyFilter");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.__initShader");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.boot");
    }
    public override function clone():BitmapFilter
    	{
    		return new BlurFilter(__blurX, __blurY, __quality);
    	}
    public function get_blurX():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.get_blurX");
    }
    public function get_blurY():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.get_blurY");
    }
    public function get_quality():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.get_quality");
    }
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
    public function set_blurX():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.set_blurX");
    }
    public function set_blurY():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.set_blurY");
    }
    public function set_quality():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.BlurFilter.set_quality");
    }
}
