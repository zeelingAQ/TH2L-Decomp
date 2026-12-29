package flxanimate.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GradientBevelFilter {
    // ---- 字段（成员表实证，4 个）----
    public var alphas:Dynamic;
    public var colors:Dynamic;
    public var ratios:Dynamic;
    public var type:Dynamic;

    public function __calculateNumShaderPasses():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.__calculateNumShaderPasses");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.__initShader");
    }
    public function __setColorBitmap():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.__setColorBitmap");
    }
    public function __updateSize():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.__updateSize");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.boot");
    }
    public override function clone():BitmapFilter
    	{
    		return new GradientGlowFilter(__distance, __angle, __colors, __alphas, __ratios, __blurX, __blurY, __strength, __quality, __type, __knockout);
    	}
    public function get_alphas():Dynamic {
        return alphas;
    }
    public function get_angle():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_angle");
    }
    public function get_blurX():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_blurX");
    }
    public function get_blurY():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_blurY");
    }
    public function get_colors():Dynamic {
        return colors;
    }
    public function get_distance():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_distance");
    }
    public function get_knockout():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_knockout");
    }
    public function get_quality():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_quality");
    }
    public function get_ratios():Dynamic {
        return ratios;
    }
    public function get_strength():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.get_strength");
    }
    public function get_type():Dynamic {
        return type;
    }
    public function set_alphas(v:Dynamic):Dynamic {
        return alphas = v;
    }
    public function set_angle():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_angle");
    }
    public function set_blurX():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_blurX");
    }
    public function set_blurY():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_blurY");
    }
    public function set_colors(v:Dynamic):Dynamic {
        return colors = v;
    }
    public function set_distance():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_distance");
    }
    public function set_knockout():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_knockout");
    }
    public function set_quality():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_quality");
    }
    public function set_ratios(v:Dynamic):Dynamic {
        return ratios = v;
    }
    public function set_strength():Dynamic {
        throw new haxe.Exception("TODO flxanimate.filters.GradientBevelFilter.set_strength");
    }
    public function set_type(v:Dynamic):Dynamic {
        return type = v;
    }
}
