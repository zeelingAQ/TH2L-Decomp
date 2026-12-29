package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OpenGLRenderer {

    public function __cleanup():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__cleanup");
    }
    public function __clear():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__clear");
    }
    public function __clearShader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__clearShader");
    }
    public function __copyShader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__copyShader");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function getMatrix(transform:Matrix):#if lime Matrix4 #else Dynamic #end
    	{
    		if (gl != null)
    		{
    			var values = __getMatrix(transform, AUTO);

    			for (i in 0...16)
    			{
    				__matrix[i] = values[i];
    			}

    			return __matrix;
    		}
    		else
    		{
    			__matrix.identity();
    			__matrix[0] = transform.a;
    			__matrix[1] = transform.b;
    			__matrix[4] = transform.c;
    			__matrix[5] = transform.d;
    			__matrix[12] = transform.tx;
    			__matrix[13] = transform.ty;

    			return __matrix;
    		}
    	}
    public function __initDisplayShader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__initDisplayShader");
    }
    public function __initGraphicsShader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__initGraphicsShader");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__initShader");
    }
    public function __initShaderBuffer():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__initShaderBuffer");
    }
    public function __popMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__popMask");
    }
    public function __popMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__popMaskObject");
    }
    public function __popMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__popMaskRect");
    }
    public function __pushMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__pushMask");
    }
    public function __pushMaskObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__pushMaskObject");
    }
    public function __pushMaskRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__pushMaskRect");
    }
    public function __render():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__render");
    }
    public function __renderDrawable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__renderDrawable");
    }
    public function __renderDrawableMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__renderDrawableMask");
    }
    public function __renderFilterPass():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__renderFilterPass");
    }
    public function __resize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__resize");
    }
    public function __resumeClipAndMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__resumeClipAndMask");
    }
    public function __scissorRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__scissorRect");
    }
    public function __setBlendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__setBlendMode");
    }
    public function __setRenderTarget():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__setRenderTarget");
    }
    @:noCompletion private function __setShaderBuffer(shaderBuffer:ShaderBuffer):Void
    	{
    		setShader(shaderBuffer.shader);
    		__currentShaderBuffer = shaderBuffer;
    	}
    public function __suspendClipAndMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__suspendClipAndMask");
    }
    public function __updateShaderBuffer():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.__updateShaderBuffer");
    }
    public function applyAlpha(alpha:Float):Void
    	{
    		__alphaValue[0] = alpha * __worldAlpha;

    		if (__currentShaderBuffer != null)
    		{
    			__currentShaderBuffer.addFloatOverride("openfl_Alpha", __alphaValue);
    		}
    		else if (__currentShader != null)
    		{
    			if (__currentShader.__alpha != null) __currentShader.__alpha.value = __alphaValue;
    		}
    	}
    public function applyBitmapData(bitmapData:BitmapData, smooth:Bool, repeat:Bool = false):Void
    	{
    		if (__currentShaderBuffer != null)
    		{
    			if (bitmapData != null)
    			{
    				__textureSizeValue[0] = bitmapData.__textureWidth;
    				__textureSizeValue[1] = bitmapData.__textureHeight;

    				__currentShaderBuffer.addFloatOverride("openfl_TextureSize", __textureSizeValue);
    			}
    		}
    		else if (__currentShader != null)
    		{
    			if (__currentShader.__bitmap != null)
    			{
    				__currentShader.__bitmap.input = bitmapData;
    				__currentShader.__bitmap.filter = (smooth && __allowSmoothing) ? LINEAR : NEAREST;
    				__currentShader.__bitmap.mipFilter = MIPNONE;
    				__currentShader.__bitmap.wrap = repeat ? REPEAT : CLAMP;
    			}

    			if (__currentShader.__texture != null)
    			{
    				__currentShader.__texture.input = bitmapData;
    				__currentShader.__texture.filter = (smooth && __allowSmoothing) ? LINEAR : NEAREST;
    				__currentShader.__texture.mipFilter = MIPNONE;
    				__currentShader.__texture.wrap = repeat ? REPEAT : CLAMP;
    			}

    			if (__currentShader.__textureSize != null)
    			{
    				if (bitmapData != null)
    				{
    					__textureSizeValue[0] = bitmapData.__textureWidth;
    					__textureSizeValue[1] = bitmapData.__textureHeight;

    					__currentShader.__textureSize.value = __textureSizeValue;
    				}
    				else
    				{
    					__currentShader.__textureSize.value = null;
    				}
    			}
    		}
    	}
    public function applyColorTransform(colorTransform:ColorTransform):Void
    	{
    		var enabled = (colorTransform != null && !colorTransform.__isDefault(true));
    		applyHasColorTransform(enabled);

    		if (enabled)
    		{
    			colorTransform.__setArrays(__colorMultipliersValue, __colorOffsetsValue);

    			if (__currentShaderBuffer != null)
    			{
    				__currentShaderBuffer.addFloatOverride("openfl_ColorMultiplier", __colorMultipliersValue);
    				__currentShaderBuffer.addFloatOverride("openfl_ColorOffset", __colorOffsetsValue);
    			}
    			else if (__currentShader != null)
    			{
    				if (__currentShader.__colorMultiplier != null) __currentShader.__colorMultiplier.value = __colorMultipliersValue;
    				if (__currentShader.__colorOffset != null) __currentShader.__colorOffset.value = __colorOffsetsValue;
    			}
    		}
    		else
    		{
    			if (__currentShaderBuffer != null)
    			{
    				__currentShaderBuffer.addFloatOverride("openfl_ColorMultiplier", __emptyColorValue);
    				__currentShaderBuffer.addFloatOverride("openfl_ColorOffset", __emptyColorValue);
    			}
    			else if (__currentShader != null)
    			{
    				if (__currentShader.__colorMultiplier != null) __currentShader.__colorMultiplier.value = __emptyColorValue;
    				if (__currentShader.__colorOffset != null) __currentShader.__colorOffset.value = __emptyColorValue;
    			}
    		}
    	}
    public function applyHasColorTransform(enabled:Bool):Void
    	{
    		__hasColorTransformValue[0] = enabled;

    		if (__currentShaderBuffer != null)
    		{
    			__currentShaderBuffer.addBoolOverride("openfl_HasColorTransform", __hasColorTransformValue);
    		}
    		else if (__currentShader != null)
    		{
    			if (__currentShader.__hasColorTransform != null) __currentShader.__hasColorTransform.value = __hasColorTransformValue;
    		}
    	}
    public function applyMatrix(matrix:Array<Float>):Void
    	{
    		if (__currentShaderBuffer != null)
    		{
    			__currentShaderBuffer.addFloatOverride("openfl_Matrix", matrix);
    		}
    		else if (__currentShader != null)
    		{
    			if (__currentShader.__matrix != null) __currentShader.__matrix.value = matrix;
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.boot");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function getMatrix(transform:Matrix):#if lime Matrix4 #else Dynamic #end
    	{
    		if (gl != null)
    		{
    			var values = __getMatrix(transform, AUTO);

    			for (i in 0...16)
    			{
    				__matrix[i] = values[i];
    			}

    			return __matrix;
    		}
    		else
    		{
    			__matrix.identity();
    			__matrix[0] = transform.a;
    			__matrix[1] = transform.b;
    			__matrix[4] = transform.c;
    			__matrix[5] = transform.d;
    			__matrix[12] = transform.tx;
    			__matrix[13] = transform.ty;

    			return __matrix;
    		}
    	}
    public function new() {
        throw new haxe.Exception("TODO openfl.display.OpenGLRenderer.new");
    }
    public function setShader(shader:Shader):Void
    	{
    		__currentShaderBuffer = null;

    		// The shader may have been drawn by another window's renderer since, with its context
    		if (__currentShader == shader && (shader == null || shader.__context == __context3D)) return;

    		if (__currentShader != null)
    		{
    			// TODO: Integrate cleanup with Context3D
    			// __currentShader.__disable ();
    		}

    		if (shader == null)
    		{
    			__currentShader = null;
    			__context3D.setProgram(null);
    			// __context3D.__flushGLProgram ();
    			return;
    		}
    		else
    		{
    			__currentShader = shader;
    			__initShader(shader);
    			__context3D.setProgram(shader.program);
    			__context3D.__flushGLProgram();
    			// __context3D.__flushGLTextures ();
    			__currentShader.__enable();
    			__context3D.__state.shader = shader;
    		}
    	}
    public function setViewport():Void
    	{
    		__gl.viewport(__offsetX, __offsetY, __displayWidth, __displayHeight);
    	}
    public function updateShader():Void
    	{
    		if (__currentShader != null)
    		{
    			if (__currentShader.__position != null) __currentShader.__position.__useArray = true;
    			if (__currentShader.__textureCoord != null) __currentShader.__textureCoord.__useArray = true;
    			__context3D.setProgram(__currentShader.program);
    			__context3D.__flushGLProgram();
    			__context3D.__flushGLTextures();
    			__currentShader.__update();
    		}
    	}
    public function useAlphaArray():Void
    	{
    		if (__currentShader != null)
    		{
    			if (__currentShader.__alpha != null) __currentShader.__alpha.__useArray = true;
    		}
    	}
    public function useColorTransformArray():Void
    	{
    		if (__currentShader != null)
    		{
    			if (__currentShader.__colorMultiplier != null) __currentShader.__colorMultiplier.__useArray = true;
    			if (__currentShader.__colorOffset != null) __currentShader.__colorOffset.__useArray = true;
    		}
    	}
}
