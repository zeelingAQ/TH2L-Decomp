package flxanimate.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAnimateFilterRenderer {

    public function applyBlend():Dynamic {
        throw new haxe.Exception("TODO flxanimate.display.FlxAnimateFilterRenderer.applyBlend");
    }
    public function applyFilter(bmp:BitmapData, target:BitmapData, target1:BitmapData, target2:BitmapData, filters:Array<BitmapFilter>, ?rect:Rectangle = null, ?mask:BitmapData, ?maskPos:FlxPoint)
    	{
    		if (mask != null)
    		{
    			maskShader.relativePos.value[0] = 0;
    			maskShader.relativePos.value[1] = 0;
    			maskShader.mainPalette.input = mask;
    			maskFilter.invalidate();
    			if (filters == null)
    				filters = [maskFilter];
    			else
    				filters.push(maskFilter);
    		}
    		renderer.__setBlendMode(NORMAL);
    		renderer.__worldAlpha = 1;

    		renderer.__worldTransform.identity();
    		renderer.__worldColorTransform.__identity();

    		var bitmap:BitmapData = target;
    		var bitmap2 = target1;

    		var bitmap3 = target2;


    		if (rect != null && filters != null && filters.length > 0)
    			bmp.__renderTransform.translate(Math.abs(rect.x), Math.abs(rect.y));
    		renderer.__setRenderTarget(bitmap);
    		if (bmp != bitmap)
    			renderer.__renderFilterPass(bmp, renderer.__defaultDisplayShader, true);
    		bmp.__renderTransform.identity();

    		if (filters != null)
    		{
    			for (filter in filters)
    			{
    				if (filter.__preserveObject)
    				{
    					renderer.__setRenderTarget(bitmap3);
    					renderer.__renderFilterPass(bitmap, renderer.__defaultDisplayShader, filter.__smooth);
    				}

    				for (i in 0...filter.__numShaderPasses)
    				{
    					renderer.__setBlendMode(filter.__shaderBlendMode);
    					renderer.__setRenderTarget(bitmap2);
    					renderer.__renderFilterPass(bitmap, filter.__initShader(renderer, i, (filter.__preserveObject) ? bitmap3 : null), filter.__smooth);

    					renderer.__setRenderTarget(bitmap);
    					renderer.__renderFilterPass(bitmap2, renderer.__defaultDisplayShader, filter.__smooth);
    				}

    				filter.__renderDirty = false;
    			}

    			if (mask != null)
    				filters.pop();

    			var gl = renderer.__gl;

    			var renderBuffer = bitmap.getTexture(renderer.__context3D);
    			@:privateAccess
    			gl.readPixels(0, 0, bitmap.width, bitmap.height, renderBuffer.__format, gl.UNSIGNED_BYTE, bitmap.image.data);
    			bitmap.image.version = 0;
    			@:privateAccess
    			bitmap.__textureVersion = -1;
    		}
    	}
    public function graphicstoBitmapData(gfx:Graphics, ?target:BitmapData = null, ?point:FlxPoint = null) // TODO!: Support for CPU based games (Cairo/Canvas only renderers)
    	{
    		if (gfx.__bounds == null) return null;

    		var cacheRTT = renderer.__context3D.__state.renderToTexture;
    		var cacheRTTDepthStencil = renderer.__context3D.__state.renderToTextureDepthStencil;
    		var cacheRTTAntiAlias = renderer.__context3D.__state.renderToTextureAntiAlias;
    		var cacheRTTSurfaceSelector = renderer.__context3D.__state.renderToTextureSurfaceSelector;

    		var bounds = gfx.__owner.getBounds(null);


    		var bmp = (target == null) ? new BitmapData(Math.ceil(bounds.width), Math.ceil(bounds.height), true, 0) : target;

    		renderer.__worldTransform.translate(-bounds.x, -bounds.y);

    		if (point != null)
    		{
    			renderer.__worldTransform.translate(point.x, point.y);
    		}

    		// GfxRenderer.render(gfx, cast renderer.__softwareRenderer);
    		// var bmp = gfx.__bitmap;

    		var context = renderer.__context3D;

    		renderer.__setRenderTarget(bmp);
    		context.setRenderToTexture(bmp.getTexture(context));

    		Context3DGraphics.render(gfx, renderer);

    		renderer.__worldTransform.identity();


    		var gl = renderer.__gl;
    		var renderBuffer = bmp.getTexture(context);

    		@:privateAccess
    		gl.readPixels(0, 0, Math.round(bmp.width), Math.round(bmp.height), renderBuffer.__format, gl.UNSIGNED_BYTE, bmp.image.data);


    		if (cacheRTT != null)
    		{
    			renderer.__context3D.setRenderToTexture(cacheRTT, cacheRTTDepthStencil, cacheRTTAntiAlias, cacheRTTSurfaceSelector);
    		}
    		else
    		{
    			renderer.__context3D.setRenderToBackBuffer();
    		}

    		return bmp;
    	}
    public function new()
    	{
    		// context = new openfl.display3D.Context3D(null);
    		renderer = new OpenGLRenderer(FlxG.game.stage.context3D);
    		renderer.__worldTransform = new Matrix();
    		renderer.__worldColorTransform = new ColorTransform();
    		maskShader = new MaskShader();
    		maskFilter = new ShaderFilter(maskShader);
    	}
    public function setRenderer():Dynamic {
        throw new haxe.Exception("TODO flxanimate.display.FlxAnimateFilterRenderer.setRenderer");
    }
}
