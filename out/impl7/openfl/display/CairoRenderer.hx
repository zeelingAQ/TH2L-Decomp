package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CairoRenderer {

    public function __clear():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__clear");
    }
    public function __popMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__popMask");
    }
    public function __popMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__popMaskObject");
    }
    public function __popMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__popMaskRect");
    }
    public function __pushMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__pushMask");
    }
    public function __pushMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__pushMaskObject");
    }
    public function __pushMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__pushMaskRect");
    }
    public function __render():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__render");
    }
    public function __renderDrawable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__renderDrawable");
    }
    public function __renderDrawableMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__renderDrawableMask");
    }
    public function __setBlendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__setBlendMode");
    }
    public function __setBlendModeCairo():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.__setBlendModeCairo");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function applyMatrix(transform:Matrix, cairo:#if lime Cairo #else Dynamic #end = null):Void
    	{
    		if (cairo == null) cairo = this.cairo;

    		__matrix.copyFrom(transform);

    		if (this.cairo == cairo && __worldTransform != null)
    		{
    			__matrix.concat(__worldTransform);
    		}

    		__matrix3.a = __matrix.a;
    		__matrix3.b = __matrix.b;
    		__matrix3.c = __matrix.c;
    		__matrix3.d = __matrix.d;

    		if (__roundPixels)
    		{
    			__matrix3.tx = Math.round(__matrix.tx);
    			__matrix3.ty = Math.round(__matrix.ty);
    		}
    		else
    		{
    			__matrix3.tx = __matrix.tx;
    			__matrix3.ty = __matrix.ty;
    		}

    		cairo.matrix = __matrix3;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.boot");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CairoRenderer.new");
    }
}
