package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OpenGLRenderer {

    @:noCompletion private function __cleanup():Void
    	{
    		if (__stencilReference > 0)
    		{
    			__stencilReference = 0;
    			__context3D.setStencilActions();
    			__context3D.setStencilReferenceValue(0, 0, 0);
    		}

    		if (__numClipRects > 0)
    		{
    			__numClipRects = 0;
    			__scissorRect();
    		}
    	}
    @:noCompletion private override function __clear():Void
    	{
    		if (__stage == null || __stage.__transparent)
    		{
    			__context3D.clear(0, 0, 0, 0, 0, 0, Context3DClearMask.COLOR);
    		}
    		else
    		{
    			__context3D.clear(__stage.__colorSplit[0], __stage.__colorSplit[1], __stage.__colorSplit[2], 1, 0, 0, Context3DClearMask.COLOR);
    		}

    		__cleared = true;
    	}
    @:noCompletion private function __clearShader():Void
    	{
    		if (__currentShader != null)
    		{
    			if (__currentShaderBuffer == null)
    			{
    				if (__currentShader.__bitmap != null) __currentShader.__bitmap.input = null;
    			}
    			else
    			{
    				__currentShaderBuffer.clearOverride();
    			}

    			if (__currentShader.__texture != null) __currentShader.__texture.input = null;
    			if (__currentShader.__textureSize != null) __currentShader.__textureSize.value = null;
    			if (__currentShader.__hasColorTransform != null) __currentShader.__hasColorTransform.value = null;
    			if (__currentShader.__position != null) __currentShader.__position.value = null;
    			if (__currentShader.__matrix != null) __currentShader.__matrix.value = null;
    			__currentShader.__clearUseArray();
    		}
    	}
    @:noCompletion private function __copyShader(other:OpenGLRenderer):Void
    	{
    		__currentShader = other.__currentShader;
    		__currentShaderBuffer = other.__currentShaderBuffer;
    		__currentDisplayShader = other.__currentDisplayShader;
    		__currentGraphicsShader = other.__currentGraphicsShader;

    		// __gl.glProgram = other.__gl.glProgram;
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
    @:noCompletion private function __initDisplayShader(shader:Shader):Shader
    	{
    		if (shader != null)
    		{
    			// A shader can be drawn by the renderer of each window, so it takes this one's context
    			if (shader.__context != __context3D)
    			{
    				shader.__context = __context3D;
    				shader.__init();
    			}

    			// currentShader = shader;
    			return shader;
    		}

    		return __defaultDisplayShader;
    	}
    @:noCompletion private function __initGraphicsShader(shader:Shader):Shader
    	{
    		if (shader != null)
    		{
    			// A shader can be drawn by the renderer of each window, so it takes this one's context
    			if (shader.__context != __context3D)
    			{
    				shader.__context = __context3D;
    				shader.__init();
    			}

    			// currentShader = shader;
    			return shader;
    		}

    		return __defaultGraphicsShader;
    	}
    @:noCompletion private function __initShader(shader:Shader):Shader
    	{
    		if (shader != null)
    		{
    			// A shader can be drawn by the renderer of each window, so it takes this one's context
    			if (shader.__context != __context3D)
    			{
    				shader.__context = __context3D;
    				shader.__init();
    			}

    			// currentShader = shader;
    			return shader;
    		}

    		return __defaultShader;
    	}
    @:noCompletion private function __initShaderBuffer(shaderBuffer:ShaderBuffer):Shader
    	{
    		if (shaderBuffer != null)
    		{
    			return __initGraphicsShader(shaderBuffer.shader);
    		}

    		return __defaultGraphicsShader;
    	}
    @:noCompletion private override function __popMask():Void
    	{
    		if (__stencilReference == 0) return;

    		var mask = __maskObjects.pop();

    		if (__stencilReference > 1)
    		{
    			__context3D.setStencilActions(FRONT_AND_BACK, EQUAL, DECREMENT_SATURATE, DECREMENT_SATURATE, KEEP);
    			__context3D.setStencilReferenceValue(__stencilReference, 0xFF, 0xFF);
    			__context3D.setColorMask(false, false, false, false);

    			__renderDrawableMask(mask);
    			__stencilReference--;

    			__context3D.setStencilActions(FRONT_AND_BACK, EQUAL, KEEP, KEEP, KEEP);
    			__context3D.setStencilReferenceValue(__stencilReference, 0xFF, 0);
    			__context3D.setColorMask(true, true, true, true);
    		}
    		else
    		{
    			__stencilReference = 0;
    			__context3D.setStencilActions();
    			__context3D.setStencilReferenceValue(0, 0, 0);
    		}
    	}
    @:noCompletion private override function __popMaskObject(object:DisplayObject, handleScrollRect:Bool = true):Void
    	{
    		if (object.__mask != null)
    		{
    			__popMask();
    		}

    		if (handleScrollRect && object.__scrollRect != null)
    		{
    			if (object.__renderTransform.b != 0 || object.__renderTransform.c != 0)
    			{
    				__scrollRectMasks.release(cast __maskObjects[__maskObjects.length - 1]);
    				__popMask();
    			}
    			else
    			{
    				__popMaskRect();
    			}
    		}
    	}
    @:noCompletion private override function __popMaskRect():Void
    	{
    		if (__numClipRects > 0)
    		{
    			__numClipRects--;

    			if (__numClipRects > 0)
    			{
    				__scissorRect(__clipRects[__numClipRects - 1]);
    			}
    			else
    			{
    				__scissorRect();
    			}
    		}
    	}
    @:noCompletion private override function __pushMask(mask:DisplayObject):Void
    	{
    		if (__stencilReference == 0)
    		{
    			__context3D.clear(0, 0, 0, 0, 0, 0, Context3DClearMask.STENCIL);
    			__updatedStencil = true;
    		}

    		__context3D.setStencilActions(FRONT_AND_BACK, EQUAL, INCREMENT_SATURATE, KEEP, KEEP);
    		__context3D.setStencilReferenceValue(__stencilReference, 0xFF, 0xFF);
    		__context3D.setColorMask(false, false, false, false);

    		__renderDrawableMask(mask);
    		__maskObjects.push(mask);
    		__stencilReference++;

    		__context3D.setStencilActions(FRONT_AND_BACK, EQUAL, KEEP, KEEP, KEEP);
    		__context3D.setStencilReferenceValue(__stencilReference, 0xFF, 0);
    		__context3D.setColorMask(true, true, true, true);
    	}
    @:noCompletion private override function __pushMaskObject(object:DisplayObject, handleScrollRect:Bool = true):Void
    	{
    		if (handleScrollRect && object.__scrollRect != null)
    		{
    			if (object.__renderTransform.b != 0 || object.__renderTransform.c != 0)
    			{
    				var shape = __scrollRectMasks.get();
    				shape.graphics.clear();
    				shape.graphics.beginFill(0x00FF00);
    				shape.graphics.drawRect(object.__scrollRect.x, object.__scrollRect.y, object.__scrollRect.width, object.__scrollRect.height);
    				shape.__renderTransform.copyFrom(object.__renderTransform);
    				__pushMask(shape);
    			}
    			else
    			{
    				__pushMaskRect(object.__scrollRect, object.__renderTransform);
    			}
    		}

    		if (object.__mask != null)
    		{
    			__pushMask(object.__mask);
    		}
    	}
    @:noCompletion private override function __pushMaskRect(rect:Rectangle, transform:Matrix):Void
    	{
    		// TODO: Handle rotation?

    		if (__numClipRects == __clipRects.length)
    		{
    			__clipRects[__numClipRects] = new Rectangle();
    		}

    		var _matrix = Matrix.__pool.get();
    		_matrix.copyFrom(transform);
    		_matrix.concat(__worldTransform);

    		var clipRect = __clipRects[__numClipRects];
    		rect.__transform(clipRect, _matrix);

    		if (__numClipRects > 0)
    		{
    			var parentClipRect = __clipRects[__numClipRects - 1];
    			clipRect.__contract(parentClipRect.x, parentClipRect.y, parentClipRect.width, parentClipRect.height);
    		}

    		if (clipRect.height < 0)
    		{
    			clipRect.height = 0;
    		}

    		if (clipRect.width < 0)
    		{
    			clipRect.width = 0;
    		}

    		Matrix.__pool.release(_matrix);

    		__scissorRect(clipRect);
    		__numClipRects++;
    	}
    @:noCompletion private override function __render(object:IBitmapDrawable):Void
    	{
    		__context3D.setColorMask(true, true, true, true);
    		__context3D.setCulling(NONE);
    		__context3D.setDepthTest(false, ALWAYS);
    		__context3D.setStencilActions();
    		__context3D.setStencilReferenceValue(0, 0, 0);
    		__context3D.setScissorRectangle(null);

    		__blendMode = null;
    		__setBlendMode(NORMAL);

    		if (__defaultRenderTarget == null)
    		{
    			#if openfl_dpi_aware
    			__scissorRectangle.setTo(__offsetX, __offsetY, __displayWidth, __displayHeight);
    			#else
    			if (__context3D.__backBufferWantsBestResolution)
    			{
    				__scissorRectangle.setTo(__offsetX / __pixelRatio, __offsetY / __pixelRatio, __displayWidth / __pixelRatio, __displayHeight / __pixelRatio);
    			}
    			else
    			{
    				__scissorRectangle.setTo(__offsetX, __offsetY, __displayWidth, __displayHeight);
    			}
    			#end
    			__context3D.setScissorRectangle(__scissorRectangle);

    			__upscaled = (__worldTransform.a != 1 || __worldTransform.d != 1);

    			__renderDrawable(object);

    			// TODO: Handle this in Context3D as a viewport?

    			if (__offsetX > 0 || __offsetY > 0)
    			{
    				// __context3D.__setGLScissorTest (true);

    				if (__offsetX > 0)
    				{
    					// __gl.scissor (0, 0, __offsetX, __height);
    					__scissorRectangle.setTo(0, 0, __offsetX, __height);
    					__context3D.setScissorRectangle(__scissorRectangle);

    					__context3D.__flushGL();
    					__gl.clearColor(0, 0, 0, 1);
    					__gl.clear(__gl.COLOR_BUFFER_BIT);
    					// __context3D.clear (0, 0, 0, 1, 0, 0, Context3DClearMask.COLOR);

    					// __gl.scissor (__offsetX + __displayWidth, 0, __width, __height);
    					__scissorRectangle.setTo(__offsetX + __displayWidth, 0, __width, __height);
    					__context3D.setScissorRectangle(__scissorRectangle);

    					__context3D.__flushGL();
    					__gl.clearColor(0, 0, 0, 1);
    					__gl.clear(__gl.COLOR_BUFFER_BIT);
    					// __context3D.clear (0, 0, 0, 1, 0, 0, Context3DClearMask.COLOR);
    				}

    				if (__offsetY > 0)
    				{
    					// __gl.scissor (0, 0, __width, __offsetY);
    					__scissorRectangle.setTo(0, 0, __width, __offsetY);
    					__context3D.setScissorRectangle(__scissorRectangle);

    					__context3D.__flushGL();
    					__gl.clearColor(0, 0, 0, 1);
    					__gl.clear(__gl.COLOR_BUFFER_BIT);
    					// __context3D.clear (0, 0, 0, 1, 0, 0, Context3DClearMask.COLOR);

    					// __gl.scissor (0, __offsetY + __displayHeight, __width, __height);
    					__scissorRectangle.setTo(0, __offsetY + __displayHeight, __width, __height);
    					__context3D.setScissorRectangle(__scissorRectangle);

    					__context3D.__flushGL();
    					__gl.clearColor(0, 0, 0, 1);
    					__gl.clear(__gl.COLOR_BUFFER_BIT);
    					// __context3D.clear (0, 0, 0, 1, 0, 0, Context3DClearMask.COLOR);
    				}

    				__context3D.setScissorRectangle(null);
    			}
    		}
    		else
    		{
    			#if openfl_dpi_aware
    			__scissorRectangle.setTo(__offsetX, __offsetY, __displayWidth, __displayHeight);
    			#else
    			if (__context3D.__backBufferWantsBestResolution)
    			{
    				__scissorRectangle.setTo(__offsetX / __pixelRatio, __offsetY / __pixelRatio, __displayWidth / __pixelRatio, __displayHeight / __pixelRatio);
    			}
    			else
    			{
    				__scissorRectangle.setTo(__offsetX, __offsetY, __displayWidth, __displayHeight);
    			}
    			#end
    			__context3D.setScissorRectangle(__scissorRectangle);
    			// __gl.viewport (__offsetX, __offsetY, __displayWidth, __displayHeight);

    			// __upscaled = (__worldTransform.a != 1 || __worldTransform.d != 1);

    			// TODO: Cleaner approach?

    			var cacheMask = object.__mask;
    			var cacheScrollRect = object.__scrollRect;
    			object.__mask = null;
    			object.__scrollRect = null;

    			__renderDrawable(object);

    			object.__mask = cacheMask;
    			object.__scrollRect = cacheScrollRect;
    		}

    		__context3D.present();
    	}
    @:noCompletion private function __renderDrawable(object:IBitmapDrawable):Void
    	{
    		if (object == null) return;

    		switch (object.__drawableType)
    		{
    			case BITMAP_DATA:
    				Context3DBitmapData.renderDrawable(cast object, this);
    			case STAGE, SPRITE:
    				Context3DDisplayObjectContainer.renderDrawable(cast object, this);
    			case BITMAP:
    				Context3DBitmap.renderDrawable(cast object, this);
    			case SHAPE:
    				Context3DDisplayObject.renderDrawable(cast object, this);
    			case SIMPLE_BUTTON:
    				Context3DSimpleButton.renderDrawable(cast object, this);
    			case TEXT_FIELD:
    				Context3DTextField.renderDrawable(cast object, this);
    			case VIDEO:
    				Context3DVideo.renderDrawable(cast object, this);
    			case TILEMAP:
    				Context3DTilemap.renderDrawable(cast object, this);
    			default:
    		}
    	}
    @:noCompletion private function __renderDrawableMask(object:IBitmapDrawable):Void
    	{
    		if (object == null) return;

    		switch (object.__drawableType)
    		{
    			case BITMAP_DATA:
    				Context3DBitmapData.renderDrawableMask(cast object, this);
    			case STAGE, SPRITE:
    				Context3DDisplayObjectContainer.renderDrawableMask(cast object, this);
    			case BITMAP:
    				Context3DBitmap.renderDrawableMask(cast object, this);
    			case SHAPE:
    				Context3DDisplayObject.renderDrawableMask(cast object, this);
    			case SIMPLE_BUTTON:
    				Context3DSimpleButton.renderDrawableMask(cast object, this);
    			case TEXT_FIELD:
    				Context3DTextField.renderDrawableMask(cast object, this);
    			case VIDEO:
    				Context3DVideo.renderDrawableMask(cast object, this);
    			case TILEMAP:
    				Context3DTilemap.renderDrawableMask(cast object, this);
    			default:
    		}
    	}
    @:noCompletion private function __renderFilterPass(source:BitmapData, shader:Shader, smooth:Bool, clear:Bool = true):Void
    	{
    		if (source == null || shader == null) return;
    		if (__defaultRenderTarget == null) return;

    		var cacheRTT = __context3D.__state.renderToTexture;
    		var cacheRTTDepthStencil = __context3D.__state.renderToTextureDepthStencil;
    		var cacheRTTAntiAlias = __context3D.__state.renderToTextureAntiAlias;
    		var cacheRTTSurfaceSelector = __context3D.__state.renderToTextureSurfaceSelector;

    		__context3D.setRenderToTexture(__defaultRenderTarget.getTexture(__context3D), false);

    		if (clear)
    		{
    			__context3D.clear(0, 0, 0, 0, 0, 0, Context3DClearMask.COLOR);
    		}

    		var shader = __initShader(shader);
    		setShader(shader);
    		applyAlpha(1);
    		applyBitmapData(source, smooth);
    		applyColorTransform(null);
    		applyMatrix(__getMatrix(source.__renderTransform, AUTO));
    		updateShader();

    		var vertexBuffer = source.getVertexBuffer(__context3D);
    		if (shader.__position != null) __context3D.setVertexBufferAt(shader.__position.index, vertexBuffer, 0, FLOAT_3);
    		if (shader.__textureCoord != null) __context3D.setVertexBufferAt(shader.__textureCoord.index, vertexBuffer, 3, FLOAT_2);
    		var indexBuffer = source.getIndexBuffer(__context3D);
    		__context3D.drawTriangles(indexBuffer);

    		if (cacheRTT != null)
    		{
    			__context3D.setRenderToTexture(cacheRTT, cacheRTTDepthStencil, cacheRTTAntiAlias, cacheRTTSurfaceSelector);
    		}
    		else
    		{
    			__context3D.setRenderToBackBuffer();
    		}

    		__clearShader();
    	}
    @:noCompletion private override function __resize(width:Int, height:Int):Void
    	{
    		__width = width;
    		__height = height;

    		__offsetX = 0;
    		__offsetY = 0;
    		__displayWidth = (__defaultRenderTarget == null) ? width : __defaultRenderTarget.width;
    		__displayHeight = (__defaultRenderTarget == null) ? height : __defaultRenderTarget.height;

    		__projection.createOrtho(0, __displayWidth + __offsetX * 2, 0, __displayHeight + __offsetY * 2, -1000, 1000);
    		__projectionFlipped.createOrtho(0, __displayWidth + __offsetX * 2, __displayHeight + __offsetY * 2, 0, -1000, 1000);
    	}
    @:noCompletion private function __resumeClipAndMask(childRenderer:OpenGLRenderer):Void
    	{
    		if (__stencilReference > 0)
    		{
    			__context3D.setStencilActions(FRONT_AND_BACK, EQUAL, KEEP, KEEP, KEEP);
    			__context3D.setStencilReferenceValue(__stencilReference, 0xFF, 0);
    		}
    		else
    		{
    			__context3D.setStencilActions();
    			__context3D.setStencilReferenceValue(0, 0, 0);
    		}

    		if (__numClipRects > 0)
    		{
    			__scissorRect(__clipRects[__numClipRects - 1]);
    		}
    		else
    		{
    			__scissorRect();
    		}
    	}
    @:noCompletion private function __scissorRect(clipRect:Rectangle = null):Void
    	{
    		if (clipRect != null)
    		{
    			// Every pixel that the rectangle touches, so that clipped neighbors leave no gap between them. The small
    			// amount keeps a rounding error from adding a pixel to an edge that is on a whole one
    			var x = Math.ffloor(clipRect.x + 0.001);
    			var y = Math.ffloor(clipRect.y + 0.001);
    			var width = clipRect.width > 0 ? Math.fceil(clipRect.right - 0.001) - x : 0;
    			var height = clipRect.height > 0 ? Math.fceil(clipRect.bottom - 0.001) - y : 0;
    			#if !openfl_dpi_aware
    			if (__context3D.__backBufferWantsBestResolution)
    			{
    				// Context3D multiplies by the scale again, and drops the fraction, also of what is outside of the window
    				x = (x < 0 ? x - 0.01 : x + 0.01) / __pixelRatio;
    				y = (y < 0 ? y - 0.01 : y + 0.01) / __pixelRatio;
    				width = width > 0 ? (width + 0.01) / __pixelRatio : 0;
    				height = height > 0 ? (height + 0.01) / __pixelRatio : 0;
    			}
    			#end

    			if (width < 0) width = 0;
    			if (height < 0) height = 0;

    			// __scissorRectangle.setTo (x, __flipped ? __height - y - height : y, width, height);
    			__scissorRectangle.setTo(x, y, width, height);
    			__context3D.setScissorRectangle(__scissorRectangle);
    		}
    		else
    		{
    			__context3D.setScissorRectangle(null);
    		}
    	}
    @:noCompletion private override function __setBlendMode(value:BlendMode):Void
    	{
    		if (__overrideBlendMode != null) value = __overrideBlendMode;
    		if (__blendMode == value) return;

    		__blendMode = value;

    		switch (value)
    		{
    			case ADD:
    				__context3D.setBlendFactors(ONE, ONE);

    			case MULTIPLY:
    				__context3D.setBlendFactors(DESTINATION_COLOR, ONE_MINUS_SOURCE_ALPHA);

    			case SCREEN:
    				__context3D.setBlendFactors(ONE, ONE_MINUS_SOURCE_COLOR);

    			case SUBTRACT:
    				__context3D.setBlendFactors(ONE, ONE);
    				__context3D.__setGLBlendEquation(__gl.FUNC_REVERSE_SUBTRACT);

    			#if (desktop || webassembly)
    			case DARKEN:
    				__context3D.setBlendFactors(ONE, ONE);
    				__context3D.__setGLBlendEquation(0x8007); // GL_MIN

    			case LIGHTEN:
    				__context3D.setBlendFactors(ONE, ONE);
    				__context3D.__setGLBlendEquation(0x8008); // GL_MAX
    			#end

    			default:
    				__context3D.setBlendFactors(ONE, ONE_MINUS_SOURCE_ALPHA);
    		}
    	}
    @:noCompletion private function __setRenderTarget(renderTarget:BitmapData):Void
    	{
    		__defaultRenderTarget = renderTarget;
    		__flipped = (renderTarget == null);

    		if (renderTarget != null)
    		{
    			__resize(renderTarget.width, renderTarget.height);
    		}
    	}
    @:noCompletion private function __setShaderBuffer(shaderBuffer:ShaderBuffer):Void
    	{
    		setShader(shaderBuffer.shader);
    		__currentShaderBuffer = shaderBuffer;
    	}
    @:noCompletion private function __suspendClipAndMask():Void
    	{
    		if (__stencilReference > 0)
    		{
    			__context3D.setStencilActions();
    			__context3D.setStencilReferenceValue(0, 0, 0);
    		}

    		if (__numClipRects > 0)
    		{
    			__scissorRect();
    		}
    	}
    @:noCompletion private function __updateShaderBuffer(bufferOffset:Int):Void
    	{
    		if (__currentShader != null && __currentShaderBuffer != null)
    		{
    			__currentShader.__updateFromBuffer(__currentShaderBuffer, bufferOffset);
    		}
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
