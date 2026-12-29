package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DropShadowFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.__applyFilter");
    }
    public function __calculateNumShaderPasses():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.__calculateNumShaderPasses");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.__initShader");
    }
    public function __updateSize():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.__updateSize");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.boot");
    }
    public override function clone():BitmapFilter
    	{
    		return new DropShadowFilter(__distance, __angle, __color, __alpha, __blurX, __blurY, __strength, __quality, __inner, __knockout, __hideObject);
    	}
    public function get_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_alpha");
    }
    public function get_angle():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_angle");
    }
    public function get_blurX():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_blurX");
    }
    public function get_blurY():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_blurY");
    }
    public function get_color():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_color");
    }
    public function get_distance():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_distance");
    }
    public function get_hideObject():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_hideObject");
    }
    public function get_inner():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_inner");
    }
    public function get_knockout():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_knockout");
    }
    public function get_quality():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_quality");
    }
    public function get_strength():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.get_strength");
    }
    public function new(distance:Float = 4, angle:Float = 45, color:Int = 0, alpha:Float = 1, blurX:Float = 4, blurY:Float = 4, strength:Float = 1,
    			quality:Int = 1, inner:Bool = false, knockout:Bool = false, hideObject:Bool = false)
    	{
    		super();

    		__offsetX = 0;
    		__offsetY = 0;

    		__distance = distance;
    		__angle = angle;
    		__color = color;
    		__alpha = alpha;
    		__blurX = blurX;
    		__blurY = blurY;
    		__strength = strength;
    		__quality = quality;
    		__inner = inner;
    		__knockout = knockout;
    		__hideObject = hideObject;

    		__updateSize();

    		__needSecondBitmapData = true;
    		__preserveObject = true;
    		__renderDirty = true;
    	}
    public function set_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_alpha");
    }
    public function set_angle():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_angle");
    }
    public function set_blurX():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_blurX");
    }
    public function set_blurY():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_blurY");
    }
    public function set_color():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_color");
    }
    public function set_distance():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_distance");
    }
    public function set_hideObject():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_hideObject");
    }
    public function set_inner():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_inner");
    }
    public function set_knockout():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_knockout");
    }
    public function set_quality():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_quality");
    }
    public function set_strength():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.set_strength");
    }
}
