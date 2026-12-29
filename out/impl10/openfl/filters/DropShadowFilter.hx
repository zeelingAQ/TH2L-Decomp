package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DropShadowFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.__applyFilter");
    }
    @:noCompletion private function __calculateNumShaderPasses():Void
    	{
    		__horizontalPasses = (__blurX <= 0) ? 0 : Math.round(__blurX * (__quality / 4)) + 1;
    		__verticalPasses = (__blurY <= 0) ? 0 : Math.round(__blurY * (__quality / 4)) + 1;
    		__numShaderPasses = __horizontalPasses + __verticalPasses + (__inner ? 2 : 1);
    	}
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.__initShader");
    }
    @:noCompletion private function __updateSize():Void
    	{
    		__offsetX = Std.int(__distance * Math.cos(__angle * Math.PI / 180));
    		__offsetY = Std.int(__distance * Math.sin(__angle * Math.PI / 180));
    		__topExtension = Math.ceil((__offsetY < 0 ? -__offsetY : 0) + __blurY);
    		__bottomExtension = Math.ceil((__offsetY > 0 ? __offsetY : 0) + __blurY);
    		__leftExtension = Math.ceil((__offsetX < 0 ? -__offsetX : 0) + __blurX);
    		__rightExtension = Math.ceil((__offsetX > 0 ? __offsetX : 0) + __blurX);
    		__calculateNumShaderPasses();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.DropShadowFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		return new DropShadowFilter(__distance, __angle, __color, __alpha, __blurX, __blurY, __strength, __quality, __inner, __knockout, __hideObject);
    	}
    private function get_alpha():Float;
    	private function get_angle():Float;
    	private function get_blurX():Float;
    	private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_distance():Float;
    	private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_angle():Float;
    	private function get_blurX():Float;
    	private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_distance():Float;
    	private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_blurX():Float;
    	private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_distance():Float;
    	private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_distance():Float;
    	private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_color():UInt;
    	private function get_distance():Float;
    	private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_distance():Float;
    	private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_hideObject():Bool;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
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
    private function set_alpha(value:Float):Float;
    	private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_angle(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_color(value:UInt):UInt;
    	private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_distance(value:Float):Float;
    	private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_hideObject(value:Bool):Bool;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
    private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef DropShadowFilter = openfl.filters.DropShadowFilter;
    #end
}
