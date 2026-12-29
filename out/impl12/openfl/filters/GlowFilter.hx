package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GlowFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.__applyFilter");
    }
    @:noCompletion private function __calculateNumShaderPasses():Void
    	{
    		__horizontalPasses = (__blurX <= 0) ? 0 : Math.round(__blurX * (__quality / 4)) + 1;
    		__verticalPasses = (__blurY <= 0) ? 0 : Math.round(__blurY * (__quality / 4)) + 1;
    		__numShaderPasses = __horizontalPasses + __verticalPasses + (__inner ? 2 : 1);
    	}
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.__initShader");
    }
    @:noCompletion private function __updateSize():Void
    	{
    		__leftExtension = (__blurX > 0 ? Math.ceil(__blurX * 1.5) : 0);
    		__rightExtension = __leftExtension;
    		__topExtension = (__blurY > 0 ? Math.ceil(__blurY * 1.5) : 0);
    		__bottomExtension = __topExtension;
    		__calculateNumShaderPasses();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.GlowFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		return new GlowFilter(__color, __alpha, __blurX, __blurY, __strength, __quality, __inner, __knockout);
    	}
    private function get_alpha():Float;
    	private function get_blurX():Float;
    	private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_blurX():Float;
    	private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_blurY():Float;
    	private function get_color():UInt;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_color():UInt;
    	private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_inner():Bool;
    	private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_knockout():Bool;
    	private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_quality():Int;
    	private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function get_strength():Float;
    	private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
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
    private function set_alpha(value:Float):Float;
    	private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_blurX(value:Float):Float;
    	private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_blurY(value:Float):Float;
    	private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_color(value:UInt):UInt;
    	private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_inner(value:Bool):Bool;
    	private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_knockout(value:Bool):Bool;
    	private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_quality(value:Int):Int;
    	private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
    private function set_strength(value:Float):Float;
    	#end
    }
    #else
    typedef GlowFilter = openfl.filters.GlowFilter;
    #end
}
