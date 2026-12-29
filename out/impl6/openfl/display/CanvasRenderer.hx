package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CanvasRenderer {

    public function __clear():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__clear");
    }
    public function __popMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__popMask");
    }
    public function __popMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__popMaskObject");
    }
    public function __popMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__popMaskRect");
    }
    public function __pushMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__pushMask");
    }
    public function __pushMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__pushMaskObject");
    }
    public function __pushMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__pushMaskRect");
    }
    public function __render():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__render");
    }
    public function __renderDrawable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__renderDrawable");
    }
    public function __renderDrawableMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__renderDrawableMask");
    }
    public function __setBlendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__setBlendMode");
    }
    public function __setBlendModeContext():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.__setBlendModeContext");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function applySmoothing(context:#if lime Canvas2DRenderContext #else Dynamic #end, value:Bool):Void
    	{
    		context.imageSmoothingEnabled = value;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.boot");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.display.CanvasRenderer.new");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function setTransform(transform:Matrix, context:#if lime Canvas2DRenderContext #else Dynamic #end = null):Void
    	{
    		if (context == null)
    		{
    			context = this.context;
    		}
    		else if (this.context == context && __worldTransform != null)
    		{
    			__tempMatrix.copyFrom(transform);
    			__tempMatrix.concat(__worldTransform);
    			transform = __tempMatrix;
    		}

    		if (__roundPixels)
    		{
    			context.setTransform(transform.a, transform.b, transform.c, transform.d, Std.int(transform.tx), Std.int(transform.ty));
    		}
    		else
    		{
    			context.setTransform(transform.a, transform.b, transform.c, transform.d, transform.tx, transform.ty);
    		}
    	}
}
