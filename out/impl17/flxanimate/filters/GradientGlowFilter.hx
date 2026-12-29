package flxanimate.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GradientGlowFilter {

    @:noCompletion private function __calculateNumShaderPasses():Void
    	{
    		__horizontalPasses = (__blurX <= 0) ? 0 : Math.round(__blurX * (__quality / 4)) + 1;
    		__verticalPasses = (__blurY <= 0) ? 0 : Math.round(__blurY * (__quality / 4)) + 1;
    		__numShaderPasses = __horizontalPasses + __verticalPasses + 2;
    	}
    @:noCompletion private override function __initShader(renderer:DisplayObjectRenderer, pass:Int, sourceBitmapData:BitmapData):Shader
    	{
    		var blurPass = pass;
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
    			shader.uColor.value = [1, 1, 1, 1];
    			shader.uStrength.value[0] = blurPass == (numBlurPasses - 1) ? __strength : 1.0;

    			return shader;
    		}

    		if (pass == numBlurPasses)
    		{
    			var shader = __colorRatioShader;
    			__colorFadeBmp.setPixels(__colorFadeBmp.rect, __colorFadeArr);
    			shader.colorGradient.input = __colorFadeBmp;

    			return shader;
    		}
    		switch (type)
    		{
    			case "outer":
    			{
    				if (__knockout)
    				{
    					var shader = GlowFilter.__combineKnockoutShader;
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
    			case "inner":
    			{
    				if (__knockout)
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
    			case "full":
    			{
    				if (__knockout)
    				{
    					var shader = DropShadowFilter.__hideShader;
    					shader.sourceBitmap.input = sourceBitmapData;
    					shader.offset.value[0] = __offsetX;
    					shader.offset.value[1] = __offsetY;
    					return shader;
    				}

    				var shader = __fullCombineShader;
    				shader.sourceBitmap.input = sourceBitmapData;
    				shader.offset.value[0] = __offsetX;
    				shader.offset.value[1] = __offsetY;
    				return shader;
    			}
    		}

    		return null;

    	}
    @:noCompletion private function __setColorBitmap()
    	{
    		__colorFadeArr.clear();
    		if (__colors.length < 0) return;

    		var _rat = 0;

    		for (i in 0...255)
    		{
    			var preRatio = __ratios[_rat];


    			var currentRatio = (__ratios.length - 1 < _rat + 1) ? 255 : __ratios[_rat + 1];

    			if (currentRatio < i)
    			{
    				_rat++;
    				preRatio = __ratios[_rat];
    				currentRatio = (__ratios.length - 1 < _rat + 1) ? 255 : __ratios[_rat + 1];
    			}
    			var preAlpha = (__alphas.length - 1 > _rat) ? __alphas[_rat] : 1.;
    			var postAlpha = (__alphas.length - 1 > _rat + 1) ? __alphas[_rat + 1] : 1.;

    			var preColor = __colors[_rat];

    			var postColor = (__colors.length - 1 < _rat + 1) ? preColor : __colors[_rat + 1];

    			if (_rat == 0 && preRatio > i)
    			{
    				__colorFadeArr.writeInt(Std.int(preAlpha * 255) | preColor);
    				continue;
    			}
    			var preA = (Std.int(preAlpha * 255)) & 0xFF;
    			var preR = (preColor >> 16) & 0xFF;
    			var preG = (preColor >> 8) & 0xFF;
    			var preB = preColor & 0xFF;

    			var postA = (Std.int(postAlpha * 255)) & 0xFF;
    			var postR = (postColor >> 16) & 0xFF;
    			var postG = (postColor >> 8) & 0xFF;
    			var postB = postColor & 0xFF;

    			var progr = (i - preRatio) / (currentRatio - preRatio);
    			var q = 1 - progr;

    			__colorFadeArr.writeInt(Std.int(preA * q + postA * progr) << 24 | Std.int(preR * q + postR * progr) << 16 | Std.int(preG * q + postG * progr) << 8 | Std.int(preB * q + postB * progr));
    		}

    		__colorFadeArr.position = 0;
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
        throw new haxe.Exception("TODO flxanimate.filters.GradientGlowFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		return new GradientGlowFilter(__distance, __angle, __colors, __alphas, __ratios, __blurX, __blurY, __strength, __quality, __type, __knockout);
    	}
    private function get_alphas() : Array<Dynamic>;
    	private function get_angle() : Float;
    	private function get_blurX() : Float;
    	private function get_blurY() : Float;
    	private function get_colors() : Array<Dynamic>;
    	private function get_distance() : Float;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_angle() : Float;
    	private function get_blurX() : Float;
    	private function get_blurY() : Float;
    	private function get_colors() : Array<Dynamic>;
    	private function get_distance() : Float;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_blurX() : Float;
    	private function get_blurY() : Float;
    	private function get_colors() : Array<Dynamic>;
    	private function get_distance() : Float;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_blurY() : Float;
    	private function get_colors() : Array<Dynamic>;
    	private function get_distance() : Float;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_colors() : Array<Dynamic>;
    	private function get_distance() : Float;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_distance() : Float;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_quality() : Int;
    	private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_ratios() : Array<Dynamic>;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_type() : BitmapFilterType;
    	private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_alphas(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_blurY(value : Float) : Float;
    	private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_colors(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_distance(value : Float) : Float;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_quality(value : Int) : Int;
    	private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_ratios(value : Array<Dynamic>) : Array<Dynamic>;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
}
