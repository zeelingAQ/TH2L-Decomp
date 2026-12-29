package flxanimate.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BevelFilter {

    public function __calculateNumShaderPasses():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.__calculateNumShaderPasses");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.__initShader");
    }
    public function __updateSize():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.__updateSize");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.boot");
    }
    public override function clone():BitmapFilter
    	{
    		return new BevelFilter(__distance, __angle, __highlightColor, __highlightAlpha, __shadowColor, __shadowAlpha, __blurX, __blurY, __strength, __quality, __type, __knockout);
    	}
    public function get_angle():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_angle");
    }
    public function get_blurX():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_blurX");
    }
    public function get_blurY():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_blurY");
    }
    public function get_distance():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_distance");
    }
    public function get_highlightAlpha():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_highlightAlpha");
    }
    public function get_highlightColor():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_highlightColor");
    }
    public function get_knockout():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_knockout");
    }
    public function get_quality():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_quality");
    }
    public function get_shadowAlpha():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_shadowAlpha");
    }
    public function get_shadowColor():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_shadowColor");
    }
    public function get_strength():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_strength");
    }
    public function get_type():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.get_type");
    }
    public function new(distance:Float = 4, angle:Float = 45, highlightColor:Int = 0xFFFFFF, highlightAlpha:Float = 1, shadowColor:Int = 0x000000, shadowAlpha:Float = 1, blurX:Float = 4, blurY:Float = 4, strength:Float = 1, quality:Int = 1, type:String = "inner", knockout:Bool = false)
    	{
    		super();

    		__offsetX = 0;
    		__offsetY = 0;

    		__distance = distance;
    		__angle = angle;
    		__highlightColor = highlightColor;
    		__highlightAlpha = highlightAlpha;
    		__shadowColor = shadowColor;
    		__shadowAlpha = shadowAlpha;
    		__blurX = blurX;
    		__blurY = blurY;
    		__strength = strength;
    		__quality = quality;
    		__type = type;
    		__knockout = knockout;

    		__updateSize();

    		__needSecondBitmapData = true;
    		__preserveObject = true;
    		__renderDirty = true;
    	}
    public function set_angle():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_angle");
    }
    public function set_blurX():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_blurX");
    }
    public function set_blurY():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_blurY");
    }
    public function set_distance():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_distance");
    }
    public function set_highlightAlpha():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_highlightAlpha");
    }
    public function set_highlightColor():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_highlightColor");
    }
    public function set_knockout():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_knockout");
    }
    public function set_quality():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_quality");
    }
    public function set_shadowAlpha():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_shadowAlpha");
    }
    public function set_shadowColor():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_shadowColor");
    }
    public function set_strength():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_strength");
    }
    public function set_type():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.set_type");
    }
}
