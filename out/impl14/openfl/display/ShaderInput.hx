package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ShaderInput {

    @:noCompletion private function __disableGL(context:Context3D, id:Int):Void
    	{
    		if (id < 0) return;

    		var gl = context.gl;
    		context.setTextureAt(id, null);
    	}
    @:noCompletion private function __updateGL(context:Context3D, id:Int, overrideInput:T = null, overrideFilter:Context3DTextureFilter = null,
    			overrideMipFilter:Context3DMipFilter = null, overrideWrap:Context3DWrapMode = null):Void
    	{
    		var gl = context.gl;
    		var input = overrideInput != null ? overrideInput : this.input;
    		var filter = overrideFilter != null ? overrideFilter : this.filter;
    		var mipFilter = overrideMipFilter != null ? overrideMipFilter : this.mipFilter;
    		var wrap = overrideWrap != null ? overrideWrap : this.wrap;

    		if (input != null)
    		{
    			// TODO: Improve for other input types? Use an interface perhaps

    			var bitmapData:BitmapData = cast input;
    			context.setTextureAt(id, bitmapData.getTexture(context));
    			context.setSamplerStateAt(id, wrap, filter, mipFilter);
    		}
    		else
    		{
    			context.setTextureAt(id, null);
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.ShaderInput.boot");
    }
    public function new()
    	{
    		channels = 0;
    		filter = NEAREST;
    		height = 0;
    		index = 0;
    		mipFilter = MIPNONE;
    		width = 0;
    		wrap = CLAMP;
    	}
}
