package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GlowFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.__applyFilter");
    }
    public function __calculateNumShaderPasses():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.__calculateNumShaderPasses");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.__initShader");
    }
    public function __updateSize():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.__updateSize");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.boot");
    }
    public override function clone():BitmapFilter
    	{
    		return new GlowFilter(__color, __alpha, __blurX, __blurY, __strength, __quality, __inner, __knockout);
    	}
    public function get_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_alpha");
    }
    public function get_blurX():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_blurX");
    }
    public function get_blurY():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_blurY");
    }
    public function get_color():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_color");
    }
    public function get_inner():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_inner");
    }
    public function get_knockout():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_knockout");
    }
    public function get_quality():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_quality");
    }
    public function get_strength():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.get_strength");
    }
    public function new(color:Int = 0xFF0000, alpha:Float = 1, blurX:Float = 6, blurY:Float = 6, strength:Float = 2, quality:Int = 1, inner:Bool = false,
    			knockout:Bool = false)
    	{
    		super();

    		__color = color;
    		__alpha = alpha;
    		__blurX = blurX;
    		__blurY = blurY;
    		__strength = strength;
    		__inner = inner;
    		__knockout = knockout;
    		__quality = quality;

    		__updateSize();

    		__needSecondBitmapData = true;
    		__preserveObject = true;
    		__renderDirty = true;
    	}
    public function set_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_alpha");
    }
    public function set_blurX():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_blurX");
    }
    public function set_blurY():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_blurY");
    }
    public function set_color():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_color");
    }
    public function set_inner():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_inner");
    }
    public function set_knockout():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_knockout");
    }
    public function set_quality():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_quality");
    }
    public function set_strength():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.set_strength");
    }
}
