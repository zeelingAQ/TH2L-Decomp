package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DropShadowFilter {

    @:noCompletion private override function __applyFilter(bitmapData:BitmapData, sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point):BitmapData
    	{
    		// TODO: Support knockout, inner

    		#if lime
    		var r = (__color >> 16) & 0xFF;
    		var g = (__color >> 8) & 0xFF;
    		var b = __color & 0xFF;

    		var point = new Point(destPoint.x + __offsetX, destPoint.y + __offsetY);

    		var finalImage = ImageDataUtil.gaussianBlur(bitmapData.image, sourceBitmapData.image, sourceRect.__toLimeRectangle(), point.__toLimeVector2(),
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
    		// Drop shadow is glow with an offset
    		if (__inner && pass == 0)
    		{
    			return GlowFilter.__invertAlphaShader;
    		}

    		var blurPass = pass - (__inner ? 1 : 0);
    		var numBlurPasses = __horizontalPasses + __verticalPasses;

    		if (blurPass < numBlurPasses)
    		{
    			var shader = GlowFilter.__blurAlphaShader;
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
    			if (__knockout || __hideObject)
    			{
    				var shader = GlowFilter.__innerCombineKnockoutShader;
    				shader.sourceBitmap.input = sourceBitmapData;
    				shader.offset.value[0] = __offsetX;
    				shader.offset.value[1] = __offsetY;
    				return shader;
    			}
    			var shader = GlowFilter.__innerCombineShader;
    			shader.sourceBitmap.input = sourceBitmapData;
    			shader.offset.value[0] = __offsetX;
    			shader.offset.value[1] = __offsetY;
    			return shader;
    		}
    		else
    		{
    			if (__knockout)
    			{
    				var shader = GlowFilter.__combineKnockoutShader;
    				shader.sourceBitmap.input = sourceBitmapData;
    				shader.offset.value[0] = __offsetX;
    				shader.offset.value[1] = __offsetY;
    				return shader;
    			}
    			else if (__hideObject)
    			{
    				var shader = __hideShader;
    				shader.sourceBitmap.input = sourceBitmapData;
    				shader.offset.value[0] = __offsetX;
    				shader.offset.value[1] = __offsetY;
    				return shader;
    			}
    			var shader = GlowFilter.__combineShader;
    			shader.sourceBitmap.input = sourceBitmapData;
    			shader.offset.value[0] = __offsetX;
    			shader.offset.value[1] = __offsetY;
    			return shader;
    		}
    		#else
    		return null;
    		#end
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
