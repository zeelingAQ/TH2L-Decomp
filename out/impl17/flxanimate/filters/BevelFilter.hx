package flxanimate.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BevelFilter {

    @:noCompletion private function __calculateNumShaderPasses():Void
    	{
    		__horizontalPasses = (__blurX <= 0) ? 0 : Math.round(__blurX * (__quality / 4)) + 1;
    		__verticalPasses = (__blurY <= 0) ? 0 : Math.round(__blurY * (__quality / 4)) + 1;
    		__numShaderPasses = __horizontalPasses + __verticalPasses + 1;
    	}
    @:noCompletion private override function __initShader(renderer:DisplayObjectRenderer, pass:Int, sourceBitmapData:BitmapData):Shader
    	{
    		#if !macro
    		var blurPass = pass;
    		var numBlurPasses = __horizontalPasses + __verticalPasses;
    		if (blurPass < numBlurPasses)
    		{
    			var shader = BlurFilter.__blurShader;
    			if (pass < __horizontalPasses)
    			{
    				var scale = Math.pow(0.5, pass >> 1);
    				shader.uRadius.value[0] = blurX * scale;
    				shader.uRadius.value[1] = 0;
    			}
    			else
    			{
    				var scale = Math.pow(0.5, (pass - __horizontalPasses) >> 1);
    				shader.uRadius.value[0] = 0;
    				shader.uRadius.value[1] = blurY * scale;
    			}
    			return shader;
    		}

    		__bevelShader.sourceBitmap.input = sourceBitmapData;
    		#end

    		return __bevelShader;
    	}
    @:noCompletion private function __updateSize():Void
    	{
    		__offsetX = Std.int(__distance * Math.cos(__angle * Math.PI / 180));
    		__offsetY = Std.int(__distance * Math.sin(__angle * Math.PI / 180));
    		__topExtension = (type != BitmapFilterType.INNER) ? Math.ceil(Math.abs(__offsetY) + __blurY) : 0;
    		__bottomExtension =  __topExtension;
    		__leftExtension = (type != BitmapFilterType.INNER) ? Math.ceil(Math.abs(__offsetX) + __blurX) : 0;
    		__rightExtension = __leftExtension;
    		__calculateNumShaderPasses();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.BevelFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		return new BevelFilter(__distance, __angle, __highlightColor, __highlightAlpha, __shadowColor, __shadowAlpha, __blurX, __blurY, __strength, __quality, __type, __knockout);
    	}
    private function get_angle() : Float;
    	private function get_blurX() : Float;
    	private function get_blurY() : Float;
    	private function get_distance() : Float;
    	private function get_highlightAlpha() : Float;
    	private function get_highlightColor() : UInt;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_blurX() : Float;
    	private function get_blurY() : Float;
    	private function get_distance() : Float;
    	private function get_highlightAlpha() : Float;
    	private function get_highlightColor() : UInt;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_blurY() : Float;
    	private function get_distance() : Float;
    	private function get_highlightAlpha() : Float;
    	private function get_highlightColor() : UInt;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_distance() : Float;
    	private function get_highlightAlpha() : Float;
    	private function get_highlightColor() : UInt;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_highlightAlpha() : Float;
    	private function get_highlightColor() : UInt;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_highlightColor() : UInt;
    	private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_knockout() : Bool;
    	private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_quality() : Int;
    	private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_shadowAlpha() : Float;
    	private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_shadowColor() : UInt;
    	private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_strength() : Float;
    	private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function get_type() : BitmapFilterType;
    	private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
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
    private function set_angle(value : Float) : Float;
    	private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_blurX(value : Float) : Float;
    	private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_blurY(value : Float) : Float;
    	private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_distance(value : Float) : Float;
    	private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_highlightAlpha(value : Float) : Float;
    	private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_highlightColor(value : UInt) : UInt;
    	private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_knockout(value : Bool) : Bool;
    	private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_quality(value : Int) : Int;
    	private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_shadowAlpha(value : Float) : Float;
    	private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_shadowColor(value : UInt) : UInt;
    	private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_strength(value : Float) : Float;
    	private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
    private function set_type(value : BitmapFilterType) : BitmapFilterType;
    }
}
