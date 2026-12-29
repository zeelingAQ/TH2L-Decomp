package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GlowFilter {

    @:noCompletion private override function __applyFilter(bitmapData:BitmapData, sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point):BitmapData
    	{
    		// TODO: Support knockout, inner

    		#if lime
    		var r = (__color >> 16) & 0xFF;
    		var g = (__color >> 8) & 0xFF;
    		var b = __color & 0xFF;

    		var finalImage = ImageDataUtil.gaussianBlur(bitmapData.image, sourceBitmapData.image, sourceRect.__toLimeRectangle(), destPoint.__toLimeVector2(),
    			__blurX, __blurY, __quality, __strength);
    		finalImage.colorTransform(finalImage.rect, new ColorTransform(0, 0, 0, __alpha, r, g, b, 0).__toLimeColorMatrix());

    		if (finalImage == bitmapData.image) return bitmapData;
    		#end
    		return sourceBitmapData;
    	}
    @:noCompletion private function __calculateNumShaderPasses():Void
    	{
    		__horizontalPasses = (__blurX <= 0) ? 0 : Math.round(__blurX * (__quality / 4)) + 1;
    		__verticalPasses = (__blurY <= 0) ? 0 : Math.round(__blurY * (__quality / 4)) + 1;
    		__numShaderPasses = __horizontalPasses + __verticalPasses + (__inner ? 2 : 1);
    	}
    @:noCompletion private override function __initShader(renderer:DisplayObjectRenderer, pass:Int, sourceBitmapData:BitmapData):Shader
    	{
    		#if !macro
    		// First pass of inner glow is invert alpha
    		if (__inner && pass == 0)
    		{
    			return __invertAlphaShader;
    		}

    		var blurPass = pass - (__inner ? 1 : 0);
    		var numBlurPasses = __horizontalPasses + __verticalPasses;

    		if (blurPass < numBlurPasses)
    		{
    			var shader = __blurAlphaShader;
    			if (blurPass < __horizontalPasses)
    			{
    				var scale = Math.pow(0.5, blurPass >> 1) * 0.5;
    				shader.uRadius.value[0] = blurX * scale;
    				shader.uRadius.value[1] = 0;
    			}
    			else
    			{
    				var scale = Math.pow(0.5, (blurPass - __horizontalPasses) >> 1) * 0.5;
    				shader.uRadius.value[0] = 0;
    				shader.uRadius.value[1] = blurY * scale;
    			}
    			shader.uColor.value[0] = ((color >> 16) & 0xFF) / 255;
    			shader.uColor.value[1] = ((color >> 8) & 0xFF) / 255;
    			shader.uColor.value[2] = (color & 0xFF) / 255;
    			var finalBlurPass = blurPass == (numBlurPasses - 1);
    			shader.uColor.value[3] = finalBlurPass ? alpha : 1.0;
    			shader.uStrength.value[0] = finalBlurPass ? __strength : 1.0;
    			return shader;
    		}
    		if (__inner)
    		{
    			if (__knockout)
    			{
    				var shader = __innerCombineKnockoutShader;
    				shader.sourceBitmap.input = sourceBitmapData;
    				shader.offset.value[0] = 0.0;
    				shader.offset.value[1] = 0.0;
    				return shader;
    			}
    			var shader = __innerCombineShader;
    			shader.sourceBitmap.input = sourceBitmapData;
    			shader.offset.value[0] = 0.0;
    			shader.offset.value[1] = 0.0;
    			return shader;
    		}
    		else
    		{
    			if (__knockout)
    			{
    				var shader = __combineKnockoutShader;
    				shader.sourceBitmap.input = sourceBitmapData;
    				shader.offset.value[0] = 0.0;
    				shader.offset.value[1] = 0.0;
    				return shader;
    			}
    			var shader = __combineShader;
    			shader.sourceBitmap.input = sourceBitmapData;
    			shader.offset.value[0] = 0.0;
    			shader.offset.value[1] = 0.0;
    			return shader;
    		}
    		#else
    		return null;
    		#end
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
