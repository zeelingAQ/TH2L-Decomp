package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BitmapData {

    @:noCompletion private function __applyAlpha(alpha:ByteArray):Void
    	{
    		#if (js && html5)
    		ImageCanvasUtil.convertToCanvas(image);
    		ImageCanvasUtil.createImageData(image);
    		#end

    		var data = image.buffer.data;

    		for (i in 0...alpha.length)
    		{
    			data[i * 4 + 3] = alpha.readUnsignedByte();
    		}

    		image.version++;
    	}
    @:noCompletion private function __drawCairo(source:IBitmapDrawable, renderer:CairoRenderer):Void
    	{
    		#if lime_cairo
    		var cairo = renderer.cairo;

    		if (source == this)
    		{
    			source = clone();
    		}

    		if (!renderer.__allowSmoothing) cairo.antialias = NONE;

    		renderer.__render(source);

    		if (!renderer.__allowSmoothing) cairo.antialias = GOOD;

    		cairo.target.flush();

    		image.dirty = true;
    		image.version++;
    		#end
    	}
    @:noCompletion private function __drawCanvas(source:IBitmapDrawable, renderer:CanvasRenderer):Void
    	{
    		var buffer = image.buffer;

    		if (!renderer.__allowSmoothing) renderer.applySmoothing(buffer.__srcContext, false);

    		renderer.__render(source);

    		if (!renderer.__allowSmoothing) renderer.applySmoothing(buffer.__srcContext, true);

    		buffer.__srcContext.setTransform(1, 0, 0, 1, 0, 0);
    		buffer.__srcImageData = null;
    		buffer.data = null;

    		image.dirty = true;
    		image.version++;
    	}
    @:noCompletion private function __drawGL(source:IBitmapDrawable, renderer:OpenGLRenderer):Void
    	{
    		var context = renderer.__context3D;

    		var cacheRTT = context.__state.renderToTexture;
    		var cacheRTTDepthStencil = context.__state.renderToTextureDepthStencil;
    		var cacheRTTAntiAlias = context.__state.renderToTextureAntiAlias;
    		var cacheRTTSurfaceSelector = context.__state.renderToTextureSurfaceSelector;

    		context.setRenderToTexture(getTexture(context), true);

    		renderer.__render(source);

    		if (cacheRTT != null)
    		{
    			context.setRenderToTexture(cacheRTT, cacheRTTDepthStencil, cacheRTTAntiAlias, cacheRTTSurfaceSelector);
    		}
    		else
    		{
    			context.setRenderToBackBuffer();
    		}
    	}
    public function fillRect(rect:Rectangle, color:Int):Void
    	{
    		__fillRect(rect, color, true);
    	}
    public static function fromBase64(base64:String, type:String):BitmapData
    	{
    		#if (js && html5)
    		return null;
    		#else
    		var bitmapData = new BitmapData(0, 0, true, 0);
    		bitmapData.__fromBase64(base64, type);
    		return bitmapData;
    		#end
    	}
    public static function fromBytes(bytes:ByteArray, rawAlpha:ByteArray = null):BitmapData
    	{
    		#if (js && html5)
    		return null;
    		#else
    		var bitmapData = new BitmapData(0, 0, true, 0);
    		bitmapData.__fromBytes(bytes, rawAlpha);
    		return bitmapData;
    		#end
    	}
    public static function fromFile(path:String):BitmapData
    	{
    		#if (js && html5)
    		return null;
    		#else
    		var bitmapData = new BitmapData(0, 0, true, 0);
    		bitmapData.__fromFile(path);
    		return bitmapData.image != null ? bitmapData : null;
    		#end
    	}
    public static function fromImage(image:Image, transparent:Bool = true):BitmapData
    	{
    		if (image == null || image.buffer == null) return null;

    		var bitmapData = new BitmapData(0, 0, transparent, 0);
    		bitmapData.__fromImage(image);
    		bitmapData.image.transparent = transparent;
    		return bitmapData.image != null ? bitmapData : null;
    	}
    @:noCompletion private function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		var bounds = Rectangle.__pool.get();
    		this.rect.__transform(bounds, matrix);
    		rect.__expand(bounds.x, bounds.y, bounds.width, bounds.height);
    		Rectangle.__pool.release(bounds);
    	}
    public static function loadFromBase64(base64:String, type:String):Future<BitmapData>
    	{
    		#if lime
    		return Image.loadFromBase64(base64, type).then(function(image)
    		{
    			return Future.withValue(BitmapData.fromImage(image));
    		});
    		#else
    		return cast Future.withValue(null);
    		#end
    	}
    public static function loadFromBytes(bytes:ByteArray, rawAlpha:ByteArray = null):Future<BitmapData>
    	{
    		#if lime
    		return Image.loadFromBytes(bytes).then(function(image)
    		{
    			var bitmapData = BitmapData.fromImage(image);

    			if (rawAlpha != null)
    			{
    				bitmapData.__applyAlpha(rawAlpha);
    			}

    			return Future.withValue(bitmapData);
    		});
    		#else
    		return cast Future.withValue(null);
    		#end
    	}
    public static function loadFromFile(path:String):Future<BitmapData>
    	{
    		#if lime
    		return Image.loadFromFile(path).then(function(image)
    		{
    			return Future.withValue(BitmapData.fromImage(image));
    		});
    		#else
    		return cast Future.withValue(null);
    		#end
    	}
    @:noCompletion private function __resize(width:Int, height:Int):Void
    	{
    		this.width = width;
    		this.height = height;
    		this.rect.width = width;
    		this.rect.height = height;

    		__textureWidth = width;
    		__textureHeight = height;
    	}
    @:noCompletion private function __setUVRect(context:Context3D, x:Float, y:Float, width:Float, height:Float):Void
    	{
    		var buffer = getVertexBuffer(context);

    		if (buffer != null && (width != __uvRect.width || height != __uvRect.height || x != __uvRect.x || y != __uvRect.y))
    		{
    			var gl = context.gl;

    			if (__uvRect == null) __uvRect = new Rectangle();
    			__uvRect.setTo(x, y, width, height);

    			var uvX = __textureWidth > 0 ? x / __textureWidth : 0;
    			var uvY = __textureHeight > 0 ? y / __textureHeight : 0;
    			var uvWidth = __textureWidth > 0 ? width / __textureWidth : 0;
    			var uvHeight = __textureHeight > 0 ? height / __textureHeight : 0;

    			__vertexBufferData[0] = width;
    			__vertexBufferData[1] = height;
    			__vertexBufferData[3] = uvX + uvWidth;
    			__vertexBufferData[4] = uvY + uvHeight;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE + 1] = height;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE + 3] = uvX;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE + 4] = uvY + uvHeight;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 2] = width;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 2 + 3] = uvX + uvWidth;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 2 + 4] = uvY;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 3 + 3] = uvX;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 3 + 4] = uvY;

    			__vertexBuffer.uploadFromTypedArray(__vertexBufferData);
    		}
    	}
    @:noCompletion private function __sync():Void
    	{
    		#if (js && html5 && lime)
    		ImageCanvasUtil.sync(image, false);
    		#end
    	}
    @:noCompletion private function __update(transformOnly:Bool, updateChildren:Bool):Void
    	{
    		__updateTransforms();
    	}
    @:noCompletion private function __updateTransforms(overrideTransform:Matrix = null):Void
    	{
    		if (overrideTransform == null)
    		{
    			__worldTransform.identity();
    		}
    		else
    		{
    			__worldTransform.copyFrom(overrideTransform);
    		}

    		__renderTransform.copyFrom(__worldTransform);
    	}
    public function applyFilter(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, filter:BitmapFilter):Void
    	{
    		if (!readable || sourceBitmapData == null || !sourceBitmapData.readable) return;

    		// TODO: Ways to optimize this?

    		var needSecondBitmapData = filter.__needSecondBitmapData;
    		var needCopyOfOriginal = filter.__preserveObject;

    		var bitmapData2:BitmapData = null;
    		var bitmapData3:BitmapData = null;

    		if (needSecondBitmapData)
    		{
    			bitmapData2 = new BitmapData(width, height, true, 0);
    		}
    		else
    		{
    			bitmapData2 = this;
    		}

    		if (needCopyOfOriginal)
    		{
    			bitmapData3 = new BitmapData(width, height, true, 0);
    		}

    		if (filter.__preserveObject)
    		{
    			bitmapData3.copyPixels(this, rect, destPoint);
    		}

    		var lastBitmap = filter.__applyFilter(bitmapData2, this, sourceRect, destPoint);

    		if (filter.__preserveObject)
    		{
    			lastBitmap.draw(bitmapData3, null, null);
    		}

    		if (needSecondBitmapData && lastBitmap == bitmapData2)
    		{
    			bitmapData2.image.version = image.version;
    			image = bitmapData2.image;
    		}

    		image.dirty = true;
    		image.version++;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.BitmapData.boot");
    }
    public function clone():BitmapData
    	{
    		#if lime
    		var bitmapData:BitmapData;

    		if (!__isValid)
    		{
    			bitmapData = new BitmapData(width, height, transparent, 0);
    		}
    		else if (!readable && image == null)
    		{
    			bitmapData = new BitmapData(0, 0, transparent, 0);

    			bitmapData.width = width;
    			bitmapData.height = height;
    			bitmapData.__textureWidth = __textureWidth;
    			bitmapData.__textureHeight = __textureHeight;
    			bitmapData.rect.copyFrom(rect);

    			bitmapData.__framebuffer = __framebuffer;
    			bitmapData.__framebufferContext = __framebufferContext;
    			bitmapData.__texture = __texture;
    			bitmapData.__textureContext = __textureContext;
    			bitmapData.__isValid = true;
    		}
    		else
    		{
    			bitmapData = BitmapData.fromImage(image.clone(), transparent);
    		}

    		bitmapData.__worldTransform.copyFrom(__worldTransform);
    		bitmapData.__renderTransform.copyFrom(__renderTransform);

    		return bitmapData;
    		#else
    		return null;
    		#end
    	}
    public function colorTransform(rect:Rectangle, colorTransform:ColorTransform):Void
    	{
    		if (!readable) return;

    		#if lime
    		image.colorTransform(rect.__toLimeRectangle(), colorTransform.__toLimeColorMatrix());
    		#end
    	}
    @SuppressWarnings("checkstyle:Dynamic")
    	public function compare(otherBitmapData:BitmapData):Dynamic
    	{
    		#if lime
    		if (otherBitmapData == this)
    		{
    			return 0;
    		}
    		else if (otherBitmapData == null)
    		{
    			return -1;
    		}
    		else if (readable == false || otherBitmapData.readable == false)
    		{
    			return -2;
    		}
    		else if (width != otherBitmapData.width)
    		{
    			return -3;
    		}
    		else if (height != otherBitmapData.height)
    		{
    			return -4;
    		}

    		if (image != null && otherBitmapData.image != null && image.format == otherBitmapData.image.format)
    		{
    			var bytes = image.data;
    			var otherBytes = otherBitmapData.image.data;
    			var equal = true;

    			for (i in 0...bytes.length)
    			{
    				if (bytes[i] != otherBytes[i])
    				{
    					equal = false;
    					break;
    				}
    			}

    			if (equal)
    			{
    				return 0;
    			}
    		}

    		var bitmapData:BitmapData = null;
    		var foundDifference:Bool = false;
    		var pixel:ARGB;
    		var otherPixel:ARGB;
    		var comparePixel:ARGB;

    		for (y in 0...height)
    		{
    			for (x in 0...width)
    			{
    				foundDifference = false;

    				pixel = getPixel32(x, y);
    				otherPixel = otherBitmapData.getPixel32(x, y);
    				comparePixel = 0;

    				if (pixel != otherPixel)
    				{
    					var r = pixel.r - otherPixel.r;
    					var g = pixel.g - otherPixel.g;
    					var b = pixel.b - otherPixel.b;

    					if (r < 0) r *= -1;
    					if (g < 0) g *= -1;
    					if (b < 0) b *= -1;

    					if (r == 0 && g == 0 && b == 0)
    					{
    						var a = pixel.a - otherPixel.a;

    						if (a != 0)
    						{
    							comparePixel.r = 0xFF;
    							comparePixel.g = 0xFF;
    							comparePixel.b = 0xFF;
    							comparePixel.a = a;

    							foundDifference = true;
    						}
    					}
    					else
    					{
    						comparePixel.r = r;
    						comparePixel.g = g;
    						comparePixel.b = b;
    						comparePixel.a = 0xFF;

    						foundDifference = true;
    					}
    				}

    				if (foundDifference)
    				{
    					if (bitmapData == null)
    					{
    						bitmapData = new BitmapData(width, height, transparent || otherBitmapData.transparent, 0x00000000);
    					}

    					bitmapData.setPixel32(x, y, comparePixel);
    				}
    			}
    		}

    		if (bitmapData == null)
    		{
    			return 0;
    		}

    		return bitmapData;
    		#else
    		return 0;
    		#end
    	}
    public function copyChannel(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, sourceChannel:BitmapDataChannel,
    			destChannel:BitmapDataChannel):Void
    	{
    		if (!readable) return;

    		#if lime
    		var sourceChannel = switch (sourceChannel)
    		{
    			case 1: ImageChannel.RED;
    			case 2: ImageChannel.GREEN;
    			case 4: ImageChannel.BLUE;
    			case 8: ImageChannel.ALPHA;
    			default: return;
    		}

    		var destChannel = switch (destChannel)
    		{
    			case 1: ImageChannel.RED;
    			case 2: ImageChannel.GREEN;
    			case 4: ImageChannel.BLUE;
    			case 8: ImageChannel.ALPHA;
    			default: return;
    		}

    		image.copyChannel(sourceBitmapData.image, sourceRect.__toLimeRectangle(), destPoint.__toLimeVector2(), sourceChannel, destChannel);
    		#end
    	}
    public function copyPixels(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, alphaBitmapData:BitmapData = null, alphaPoint:Point = null,
    			mergeAlpha:Bool = false):Void
    	{
    		if (!readable || sourceBitmapData == null) return;

    		#if lime
    		if (alphaPoint != null)
    		{
    			__tempVector.x = alphaPoint.x;
    			__tempVector.y = alphaPoint.y;
    		}

    		image.copyPixels(sourceBitmapData.image, sourceRect.__toLimeRectangle(), destPoint.__toLimeVector2(),
    			alphaBitmapData != null ? alphaBitmapData.image : null, alphaPoint != null ? __tempVector : null, mergeAlpha);
    		#end
    	}
    public function dispose():Void
    	{
    		#if (js && html5 && lime)
    		// if this BitmapData was created with Assets.getBitmapData(), then
    		// don't destroy the underlying image buffer.
    		// on html5, images are loaded asynchronously, and cloning is too
    		// expensive, so Lime's asset manager reuses the same Image instance
    		// every time that you call Assets.getImage() with the same asset ID.
    		if (image != null && image.type == CANVAS && !__asset)
    		{
    			var canvas = image.buffer.__srcCanvas;
    			var context = image.buffer.__srcContext;

    			if (canvas != null)
    			{
    				canvas.width = 0;
    				canvas.height = 0;
    				canvas = null;
    			}

    			if (context != null)
    			{
    				context.clearRect(0, 0, 0, 0);
    				context = null;
    			}
    		}
    		#end

    		image = null;

    		width = 0;
    		height = 0;
    		rect = null;

    		__isValid = false;
    		readable = false;

    		__surface = null;

    		__vertexBuffer = null;
    		__framebuffer = null;
    		__framebufferContext = null;
    		__texture = null;
    		__textureContext = null;
    		__otherTextures = null;
    		__otherTextureVersions = null;

    		// if (__texture != null) {
    		//
    		// var renderer = @:privateAccess Lib.current.stage.__renderer;
    		//
    		// if(renderer != null) {
    		//
    		// var renderer = @:privateAccess renderer.renderer;
    		// var gl = renderer.__gl;
    		//
    		// if (gl != null) {
    		//
    		// gl.deleteTexture (__texture);
    		// __texture = null;
    		//
    		// }
    		//
    		// }
    		//
    		// }
    	}
    public inline function disposeImage():Void {}
    	public function draw(source:IBitmapDrawable, matrix:Matrix = null, colorTransform:ColorTransform = null, blendMode:BlendMode = null,
    		clipRect:Rectangle = null, smoothing:Bool = false):Void;
    	@:require(flash11_3) public function drawWithQuality(source:IBitmapDrawable, matrix:Matrix = null, colorTransform:ColorTransform = null,
    		blendMode:BlendMode = null, clipRect:Rectangle = null, smoothing:Bool = false, quality:StageQuality = null):Void;
    	@:require(flash11_3) public function encode(rect:Rectangle, compressor:Object, byteArray:ByteArray = null):ByteArray;
    	public function fillRect(rect:Rectangle, color:UInt):Void;
    	public function floodFill(x:Int, y:Int, color:UInt):Void;
    	public static inline function fromBase64(base64:String, type:String):BitmapData
    	{
    		return null;
    	}
    	public static inline function fromBytes(bytes:ByteArray, rawAlpha:ByteArray = null):BitmapData
    	{
    		return null;
    	}
    	public static inline function fromFile(path:String):BitmapData
    	{
    		return null;
    	}
    	public static inline function fromImage(image:Image, transparent:Bool = true):BitmapData
    	{
    		return image.src;
    	}
    	public static inline function fromTexture(texture:TextureBase):BitmapData
    	{
    		return null;
    	}
    	public function generateFilterRect(sourceRect:Rectangle, filter:BitmapFilter):Rectangle;
    	public function getColorBoundsRect(mask:UInt, color:UInt, findColor:Bool = true):Rectangle;
    	public function getPixel(x:Int, y:Int):Int;
    	public function getPixel32(x:Int, y:Int):Int;
    	public function getPixels(rect:Rectangle):ByteArray;
    	@:require(flash10) public function getVector(rect:Rectangle):Vector<UInt>;
    	@:require(flash10) public function histogram(hRect:Rectangle = null):Vector<Vector<Float>>;
    	public function hitTest(firstPoint:Point, firstAlphaThreshold:UInt, secondObject:Object, secondBitmapDataPoint:Point = null,
    		secondAlphaThreshold:UInt = 1):Bool;
    	public static inline function loadFromBase64(base64:String, type:String):Future<BitmapData>
    	{
    		return Image.loadFromBase64(base64, type).then(function(image)
    		{
    			if (image == null)
    			{
    				return Future.withValue(null);
    			}
    			else
    			{
    				return Future.withValue(image.src);
    			}
    		});
    	}
    	public static inline function loadFromBytes(bytes:ByteArray, rawAlpha:ByteArray = null):Future<BitmapData>
    	{
    		return Image.loadFromBytes(bytes).then(function(image)
    		{
    			if (image == null)
    			{
    				return Future.withValue(null);
    			}
    			else
    			{
    				var bitmapData:BitmapData = image.src;
    public function draw(source:IBitmapDrawable, matrix:Matrix = null, colorTransform:ColorTransform = null, blendMode:BlendMode = null,
    			clipRect:Rectangle = null, smoothing:Bool = false):Void
    	{
    		if (source == null) return;

    		var wasVisible = true;
    		var sourceAsDisplayObject:DisplayObject = null;
    		if (#if (haxe_ver >= 4.2) Std.isOfType #else Std.is #end (source, DisplayObject))
    		{
    			sourceAsDisplayObject = cast(source, DisplayObject);
    			if (!sourceAsDisplayObject.visible)
    			{
    				wasVisible = false;
    				sourceAsDisplayObject.visible = true;
    			}
    		}

    		source.__update(false, true);

    		var transform = Matrix.__pool.get();

    		// a clipping layer of the parent's timeline belongs to the parent, which is not drawn: in Flash
    		// it is not the source's mask, and is not applied (a mask set on the source is)
    		var clippingLayer:DisplayObject = null;

    		if (sourceAsDisplayObject != null)
    		{
    			if (sourceAsDisplayObject.__hasClippingLayer)
    			{
    				clippingLayer = sourceAsDisplayObject.__mask;
    				sourceAsDisplayObject.__mask = null;
    			}

    			// As in Flash, draw a display object in its own space: from an identity transform, its
    			// children relative to it, rather than through the inverse of its render transform. That
    			// product does not cancel exactly, and moved anti-aliased edges with the object's position.
    			// The identity keeps what is part of the content: a scrollRect, a text field's text offset.
    			__updateTransformsInOwnSpace(sourceAsDisplayObject);
    			transform.identity();
    		}
    		else
    		{
    			transform.copyFrom(source.__renderTransform);
    			transform.invert();
    		}

    		if (matrix != null)
    		{
    			transform.concat(matrix);
    		}

    		var clipMatrix:Matrix = null;

    		if (clipRect != null)
    		{
    			clipMatrix = Matrix.__pool.get();
    			clipMatrix.copyFrom(transform);
    			clipMatrix.invert();
    		}

    		var _colorTransform = new ColorTransform();
    		_colorTransform.__copyFrom(source.__worldColorTransform);
    		_colorTransform.__invert();

    		if (!readable && Lib.current.stage.context3D != null)
    		{
    			// The texture is drawn with the context it was made in, which another window's
    			// render may have replaced as the current one
    			var context3D = __texture != null ? __texture.__context : Lib.current.stage.context3D;
    			var contextStage = context3D.__stage.__beginContext();

    			if (__textureContext == null)
    			{
    				__textureContext = context3D.__context;
    			}

    			if (colorTransform != null)
    			{
    				_colorTransform.__combine(colorTransform);
    			}

    			var renderer = new OpenGLRenderer(context3D, this);
    			renderer.__allowSmoothing = smoothing;
    			renderer.__pixelRatio = #if openfl_disable_hdpi 1 #else context3D.__stage.window.scale #end;
    			renderer.__overrideBlendMode = blendMode;

    			renderer.__worldTransform = transform;
    			renderer.__worldAlpha = 1 / source.__worldAlpha;
    			renderer.__worldColorTransform = _colorTransform;

    			renderer.__resize(width, height);

    			if (clipRect != null)
    			{
    				renderer.__pushMaskRect(clipRect, clipMatrix);
    			}

    			__drawGL(source, renderer);

    			if (clipRect != null)
    			{
    				renderer.__popMaskRect();
    				Matrix.__pool.release(clipMatrix);
    			}

    			__dropOtherTextures();
    			Stage.__endContext(contextStage);
    		}
    		else
    		{
    			#if ((js && html5) || lime_cairo)
    			if (colorTransform != null)
    			{
    				var bounds = Rectangle.__pool.get();
    				var boundsMatrix = Matrix.__pool.get();

    				if (source.__drawableType == BITMAP_DATA)
    				{
    					source.__getBounds(bounds, boundsMatrix);
    				}
    				else
    				{
    					// all that is drawn, a stroke past the bounds included
    					(cast source : DisplayObject).__getRenderBounds(bounds, boundsMatrix);
    				}

    				var width:Int = Math.ceil(bounds.width);
    				var height:Int = Math.ceil(bounds.height);

    				boundsMatrix.tx = -bounds.x;
    				boundsMatrix.ty = -bounds.y;

    				var copy = new BitmapData(width, height, true, 0);
    				copy.draw(source, boundsMatrix);

    				copy.colorTransform(copy.rect, colorTransform);
    				copy.__renderTransform.identity();
    				copy.__renderTransform.tx = bounds.x;
    				copy.__renderTransform.ty = bounds.y;
    				copy.__renderTransform.concat(source.__renderTransform);
    				copy.__worldAlpha = source.__worldAlpha;
    				copy.__worldColorTransform.__copyFrom(source.__worldColorTransform);
    				source = copy;

    				Rectangle.__pool.release(bounds);
    				Matrix.__pool.release(boundsMatrix);
    			}

    			#if (js && html5)
    			#if lime
    			ImageCanvasUtil.convertToCanvas(image);
    			#end
    			var renderer = new CanvasRenderer(image.buffer.__srcContext);
    			#else
    			var renderer = new CairoRenderer(new Cairo(getSurface()));
    			#end

    			renderer.__allowSmoothing = smoothing;
    			renderer.__overrideBlendMode = blendMode;

    			renderer.__worldTransform = transform;
    			renderer.__worldAlpha = 1 / source.__worldAlpha;
    			renderer.__worldColorTransform = _colorTransform;

    			if (clipRect != null)
    			{
    				renderer.__pushMaskRect(clipRect, clipMatrix);
    			}

    			#if (js && html5)
    			__drawCanvas(source, renderer);
    			#else
    			__drawCairo(source, renderer);
    			#end

    			if (clipRect != null)
    			{
    				renderer.__popMaskRect();
    				Matrix.__pool.release(clipMatrix);
    			}
    			#end
    		}

    		Matrix.__pool.release(transform);

    		if (sourceAsDisplayObject != null)
    		{
    			// back to its clipping layer and the transforms of its place in the display list
    			if (clippingLayer != null)
    			{
    				sourceAsDisplayObject.__mask = clippingLayer;
    			}
    			sourceAsDisplayObject.__update(false, true);
    		}

    		if (sourceAsDisplayObject != null && !wasVisible)
    		{
    			sourceAsDisplayObject.visible = false;
    		}
    	}
    public function drawWithQuality(source:IBitmapDrawable, matrix:Matrix = null, colorTransform:ColorTransform = null, blendMode:BlendMode = null,
    			clipRect:Rectangle = null, smoothing:Bool = false, quality:StageQuality = null):Void
    	{
    		draw(source, matrix, colorTransform, blendMode, clipRect, quality != LOW ? smoothing : false);
    	}
    public function encode(rect:Rectangle, compressor:Object, byteArray:ByteArray = null):ByteArray
    	{
    		#if lime
    		if (!readable || rect == null) return byteArray = null;
    		if (byteArray == null) byteArray = new ByteArray();

    		var image = this.image;

    		if (!rect.equals(this.rect))
    		{
    			var matrix = Matrix.__pool.get();
    			matrix.tx = Math.round(-rect.x);
    			matrix.ty = Math.round(-rect.y);

    			var bitmapData = new BitmapData(Math.ceil(rect.width), Math.ceil(rect.height), true, 0);
    			bitmapData.draw(this, matrix);

    			image = bitmapData.image;

    			Matrix.__pool.release(matrix);
    		}

    		if ((compressor is PNGEncoderOptions))
    		{
    			byteArray.writeBytes(ByteArray.fromBytes(image.encode(PNG)));
    			return byteArray;
    		}
    		else if ((compressor is JPEGEncoderOptions))
    		{
    			byteArray.writeBytes(ByteArray.fromBytes(image.encode(JPEG, cast(compressor, JPEGEncoderOptions).quality)));
    			return byteArray;
    		}
    		#end

    		return byteArray = null;
    	}
    public function fillRect(rect:Rectangle, color:Int):Void
    	{
    		__fillRect(rect, color, true);
    	}
    public function floodFill(x:Int, y:Int, color:Int):Void
    	{
    		#if lime
    		if (!readable) return;
    		image.floodFill(x, y, color, ARGB32);
    		#end
    	}
    public static function fromBase64(base64:String, type:String):BitmapData
    	{
    		#if (js && html5)
    		return null;
    		#else
    		var bitmapData = new BitmapData(0, 0, true, 0);
    		bitmapData.__fromBase64(base64, type);
    		return bitmapData;
    		#end
    	}
    public static function fromBytes(bytes:ByteArray, rawAlpha:ByteArray = null):BitmapData
    	{
    		#if (js && html5)
    		return null;
    		#else
    		var bitmapData = new BitmapData(0, 0, true, 0);
    		bitmapData.__fromBytes(bytes, rawAlpha);
    		return bitmapData;
    		#end
    	}
    public static function fromFile(path:String):BitmapData
    	{
    		#if (js && html5)
    		return null;
    		#else
    		var bitmapData = new BitmapData(0, 0, true, 0);
    		bitmapData.__fromFile(path);
    		return bitmapData.image != null ? bitmapData : null;
    		#end
    	}
    public static function fromImage(image:Image, transparent:Bool = true):BitmapData
    	{
    		if (image == null || image.buffer == null) return null;

    		var bitmapData = new BitmapData(0, 0, transparent, 0);
    		bitmapData.__fromImage(image);
    		bitmapData.image.transparent = transparent;
    		return bitmapData.image != null ? bitmapData : null;
    	}
    public static function fromTexture(texture:TextureBase):BitmapData
    	{
    		if (texture == null) return null;

    		var bitmapData = new BitmapData(texture.__width, texture.__height, true, 0);
    		bitmapData.readable = false;
    		bitmapData.__texture = texture;
    		bitmapData.__textureContext = texture.__textureContext;
    		bitmapData.image = null;
    		return bitmapData;
    	}
    public function generateFilterRect(sourceRect:Rectangle, filter:BitmapFilter):Rectangle
    	{
    		return sourceRect.clone();
    	}
    public function getColorBoundsRect(mask:Int, color:Int, findColor:Bool = true):Rectangle
    	{
    		#if lime
    		if (!readable) return new Rectangle(0, 0, width, height);

    		if (!transparent || ((mask >> 24) & 0xFF) > 0)
    		{
    			var color = (color : ARGB);
    			if (color.a == 0) color = 0;
    		}

    		var rect = image.getColorBoundsRect(mask, color, findColor, ARGB32);
    		return new Rectangle(rect.x, rect.y, rect.width, rect.height);
    		#else
    		return new Rectangle(0, 0, width, height);
    		#end
    	}
    @:dox(hide) public function getIndexBuffer(context:Context3D, scale9Grid:Rectangle = null):IndexBuffer3D;
    public function getPixel(x:Int, y:Int):Int
    	{
    		if (!readable) return 0;
    		#if lime
    		return image.getPixel(x, y, ARGB32);
    		#else
    		return 0;
    		#end
    	}
    public function getPixel32(x:Int, y:Int):Int
    	{
    		if (!readable) return 0;
    		#if lime
    		return image.getPixel32(x, y, ARGB32);
    		#else
    		return 0;
    		#end
    	}
    public function getPixels(rect:Rectangle):ByteArray
    	{
    		#if lime
    		if (!readable) return null;
    		if (rect == null) rect = this.rect;
    		var byteArray = ByteArray.fromBytes(image.getPixels(rect.__toLimeRectangle(), ARGB32));
    		// TODO: System endian order
    		byteArray.endian = Endian.BIG_ENDIAN;
    		return byteArray;
    		#else
    		return null;
    		#end
    	}
    @:dox(hide) public function getSurface():#if lime CairoImageSurface #else Dynamic #end;
    @:dox(hide) public function getTexture(context:Context3D):TextureBase;
    public function getVector(rect:Rectangle):Vector<UInt>
    	{
    		var pixels = getPixels(rect);
    		var length = Std.int(pixels.length / 4);
    		var result = new Vector<UInt>(length, true);

    		for (i in 0...length)
    		{
    			result[i] = pixels.readUnsignedInt();
    		}

    		return result;
    	}
    @:dox(hide) public function getVertexBuffer(context:Context3D, scale9Grid:Rectangle = null, targetObject:DisplayObject = null):VertexBuffer3D;
    public function histogram(hRect:Rectangle = null):Array<Array<Int>>
    	{
    		var rect = hRect != null ? hRect : new Rectangle(0, 0, width, height);
    		var pixels = getPixels(rect);
    		var result = [for (i in 0...4) [for (j in 0...256) 0]];

    		for (i in 0...pixels.length)
    		{
    			++result[i % 4][pixels.readUnsignedByte()];
    		}

    		return result;
    	}
    public function hitTest(firstPoint:Point, firstAlphaThreshold:Int, secondObject:Object, secondBitmapDataPoint:Point = null,
    			secondAlphaThreshold:Int = 1):Bool
    	{
    		if (!readable) return false;

    		// With a threshold of 0, fully transparent pixels don't hit. Programs pass it for "any pixel that is visible"
    		if (firstAlphaThreshold < 1) firstAlphaThreshold = 1;
    		if (secondAlphaThreshold < 1) secondAlphaThreshold = 1;

    		if ((secondObject is Bitmap))
    		{
    			secondObject = cast(secondObject, Bitmap).__bitmapData;
    		}

    		if ((secondObject is Point))
    		{
    			var secondPoint:Point = cast secondObject;

    			var x = Std.int(secondPoint.x - firstPoint.x);
    			var y = Std.int(secondPoint.y - firstPoint.y);

    			if (rect.contains(x, y))
    			{
    				var pixel = getPixel32(x, y);

    				if ((pixel >> 24) & 0xFF >= firstAlphaThreshold)
    				{
    					return true;
    				}
    			}
    		}
    		else if ((secondObject is BitmapData))
    		{
    			var secondBitmapData:BitmapData = cast secondObject;
    			var x:Int;
    			var y:Int;

    			if (secondBitmapDataPoint == null)
    			{
    				x = 0;
    				y = 0;
    			}
    			else
    			{
    				x = Math.round(secondBitmapDataPoint.x - firstPoint.x);
    				y = Math.round(secondBitmapDataPoint.y - firstPoint.y);
    			}

    			var hitRect = Rectangle.__pool.get();
    			hitRect.setTo(x, y, secondBitmapData.width, secondBitmapData.height);

    			if (rect.intersects(hitRect))
    			{
    				if (x < 0)
    				{
    					hitRect.x = 0;
    					hitRect.width = Math.min(secondBitmapData.width + x, width);
    				}
    				else
    				{
    					hitRect.width = Math.min(secondBitmapData.width, width - x);
    				}

    				if (y < 0)
    				{
    					hitRect.y = 0;
    					hitRect.height = Math.min(secondBitmapData.height + y, height);
    				}
    				else
    				{
    					hitRect.height = Math.min(secondBitmapData.height, height - y);
    				}

    				var pixels = getPixels(hitRect);

    				hitRect.x = (x < 0) ? -x : 0;
    				hitRect.y = (y < 0) ? -y : 0;

    				var testPixels = secondBitmapData.getPixels(hitRect);

    				var length = Std.int(hitRect.width * hitRect.height);
    				var pixel:UInt;
    				var testPixel:UInt;

    				for (i in 0...length)
    				{
    					pixel = pixels.readUnsignedInt();
    					testPixel = testPixels.readUnsignedInt();

    					if ((pixel >> 24) & 0xFF >= firstAlphaThreshold && (testPixel >> 24) & 0xFF >= secondAlphaThreshold)
    					{
    						Rectangle.__pool.release(hitRect);
    						return true;
    					}
    				}
    			}

    			Rectangle.__pool.release(hitRect);
    		}
    		else if ((secondObject is Rectangle))
    		{
    			var secondRectangle = Rectangle.__pool.get();
    			secondRectangle.copyFrom(cast secondObject);
    			secondRectangle.offset(-firstPoint.x, -firstPoint.y);
    			secondRectangle.__contract(0, 0, width, height);

    			if (secondRectangle.width > 0 && secondRectangle.height > 0)
    			{
    				var pixels = getPixels(secondRectangle);
    				var length = Std.int(pixels.length / 4);
    				var pixel:UInt;

    				for (i in 0...length)
    				{
    					pixel = pixels.readUnsignedInt();

    					if ((pixel >> 24) & 0xFF >= firstAlphaThreshold)
    					{
    						Rectangle.__pool.release(secondRectangle);
    						return true;
    					}
    				}
    			}

    			Rectangle.__pool.release(secondRectangle);
    		}

    		return false;
    	}
    public static function loadFromBase64(base64:String, type:String):Future<BitmapData>
    	{
    		#if lime
    		return Image.loadFromBase64(base64, type).then(function(image)
    		{
    			return Future.withValue(BitmapData.fromImage(image));
    		});
    		#else
    		return cast Future.withValue(null);
    		#end
    	}
    public static function loadFromBytes(bytes:ByteArray, rawAlpha:ByteArray = null):Future<BitmapData>
    	{
    		#if lime
    		return Image.loadFromBytes(bytes).then(function(image)
    		{
    			var bitmapData = BitmapData.fromImage(image);

    			if (rawAlpha != null)
    			{
    				bitmapData.__applyAlpha(rawAlpha);
    			}

    			return Future.withValue(bitmapData);
    		});
    		#else
    		return cast Future.withValue(null);
    		#end
    	}
    public static function loadFromFile(path:String):Future<BitmapData>
    	{
    		#if lime
    		return Image.loadFromFile(path).then(function(image)
    		{
    			return Future.withValue(BitmapData.fromImage(image));
    		});
    		#else
    		return cast Future.withValue(null);
    		#end
    	}
    public function lock():Void;
    	public function merge(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, redMultiplier:UInt, greenMultiplier:UInt, blueMultiplier:UInt,
    		alphaMultiplier:UInt):Void;
    	public function noise(randomSeed:Int, low:UInt = 0, high:UInt = 255, channelOptions:UInt = 7, grayScale:Bool = false):Void;
    	public function paletteMap(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, redArray:Array<Int> = null, greenArray:Array<Int> = null,
    		blueArray:Array<Int> = null, alphaArray:Array<Int> = null):Void;
    	public function perlinNoise(baseX:Float, baseY:Float, numOctaves:UInt, randomSeed:Int, stitch:Bool, fractalNoise:Bool, channelOptions:UInt = 7,
    		grayScale:Bool = false, offsets:Array<Point> = null):Void;
    	public function pixelDissolve(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, randomSeed:Int = 0, numPixels:Int = 0,
    		fillColor:UInt = 0):Int;
    	public function scroll(x:Int, y:Int):Void;
    	public function setPixel(x:Int, y:Int, color:UInt):Void;
    	public function setPixel32(x:Int, y:Int, color:UInt):Void;
    	public function setPixels(rect:Rectangle, byteArray:ByteArray):Void;
    	@:require(flash10) public function setVector(rect:Rectangle, inputVector:Vector<UInt>):Void;
    	public function threshold(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, operation:String, threshold:UInt, color:UInt = 0x00000000,
    		mask:UInt = 0xFFFFFFFF, copySource:Bool = false):Int;
    	public function unlock(changeRect:Rectangle = null):Void;
    }
    #else
    typedef BitmapData = openfl.display.BitmapData;
    #end
    public function merge(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, redMultiplier:UInt, greenMultiplier:UInt, blueMultiplier:UInt,
    			alphaMultiplier:UInt):Void
    	{
    		#if lime
    		if (!readable || sourceBitmapData == null || !sourceBitmapData.readable || sourceRect == null || destPoint == null) return;
    		image.merge(sourceBitmapData.image, sourceRect.__toLimeRectangle(), destPoint.__toLimeVector2(), redMultiplier, greenMultiplier, blueMultiplier,
    			alphaMultiplier);
    		#end
    	}
    public function new(width:Int, height:Int, transparent:Bool = true, fillColor:UInt = 0xFFFFFFFF)
    	{
    		__drawableType = BITMAP_DATA;

    		this.transparent = transparent;

    		#if (neko || (js && html5))
    		width = width == null ? 0 : width;
    		height = height == null ? 0 : height;
    		#end

    		width = width < 0 ? 0 : width;
    		height = height < 0 ? 0 : height;

    		this.width = width;
    		this.height = height;
    		rect = new Rectangle(0, 0, width, height);

    		__textureWidth = width;
    		__textureHeight = height;

    		if (width > 0 && height > 0)
    		{
    			if (transparent)
    			{
    				if ((fillColor & 0xFF000000) == 0)
    				{
    					fillColor = 0;
    				}
    			}
    			else
    			{
    				fillColor = (0xFF << 24) | (fillColor & 0xFFFFFF);
    			}

    			fillColor = (fillColor << 8) | ((fillColor >> 24) & 0xFF);

    			#if lime
    			#if sys
    			var buffer = new ImageBuffer(new UInt8Array(width * height * 4), width, height);
    			buffer.format = BGRA32;
    			buffer.premultiplied = true;

    			image = new Image(buffer, 0, 0, width, height);

    			if (fillColor != 0)
    			{
    				image.fillRect(image.rect, fillColor);
    			}
    			// #elseif (js && html5)
    			// var buffer = new ImageBuffer (null, width, height);
    			// var canvas:CanvasElement = cast Browser.document.createElement ("canvas");
    			// buffer.__srcCanvas = canvas;
    			// buffer.__srcContext = canvas.getContext ("2d");
    			//
    			// image = new Image (buffer, 0, 0, width, height);
    			// image.type = CANVAS;
    			//
    			// if (fillColor != 0) {
    			//
    			// image.fillRect (image.rect, fillColor);
    			//
    			// }
    			#else
    			image = new Image(null, 0, 0, width, height, fillColor);
    			#end

    			image.transparent = transparent;
    			#end

    			__isValid = true;
    			readable = true;
    		}

    		__renderTransform = new Matrix();
    		__worldAlpha = 1;
    		__worldTransform = new Matrix();
    		__worldColorTransform = new ColorTransform();
    		__renderable = true;
    		__asset = false;
    	}
    public function noise(randomSeed:Int, low:Int = 0, high:Int = 255, channelOptions:Int = 7, grayScale:Bool = false):Void
    	{
    		if (!readable) return;

    		// Seeded Random Number Generator
    		var rand:Void->Int =
    			{
    				function func():Int
    				{
    					randomSeed = randomSeed * 1103515245 + 12345;
    					return Std.int(Math.abs(randomSeed / 65536)) % 32768;
    				}
    			};
    		rand();

    		// Range of values to value to.
    		var range:Int = high - low;

    		var redChannel:Bool = ((channelOptions & (1 << 0)) >> 0) == 1;
    		var greenChannel:Bool = ((channelOptions & (1 << 1)) >> 1) == 1;
    		var blueChannel:Bool = ((channelOptions & (1 << 2)) >> 2) == 1;
    		var alphaChannel:Bool = ((channelOptions & (1 << 3)) >> 3) == 1;

    		for (y in 0...height)
    		{
    			for (x in 0...width)
    			{
    				// Default channel colours if all channel options are false.
    				var red:Int = 0;
    				var blue:Int = 0;
    				var green:Int = 0;
    				var alpha:Int = 255;

    				if (grayScale)
    				{
    					red = green = blue = low + (rand() % range);
    					alpha = 255;
    				}
    				else
    				{
    					if (redChannel) red = low + (rand() % range);
    					if (greenChannel) green = low + (rand() % range);
    					if (blueChannel) blue = low + (rand() % range);
    					if (alphaChannel) alpha = low + (rand() % range);
    				}

    				var rgb:Int = alpha;
    				rgb = (rgb << 8) + red;
    				rgb = (rgb << 8) + green;
    				rgb = (rgb << 8) + blue;

    				setPixel32(x, y, rgb);
    			}
    		}
    	}
    public function paletteMap(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, redArray:Array<Int> = null, greenArray:Array<Int> = null,
    			blueArray:Array<Int> = null, alphaArray:Array<Int> = null):Void
    	{
    		var sw:Int = Std.int(sourceRect.width);
    		var sh:Int = Std.int(sourceRect.height);

    		var pixels = sourceBitmapData.getPixels(sourceRect);

    		var pixelValue:Int, r:Int, g:Int, b:Int, a:Int, color:Int;

    		for (i in 0...(sh * sw))
    		{
    			pixelValue = pixels.readUnsignedInt();

    			a = (alphaArray == null) ? pixelValue & 0xFF000000 : alphaArray[(pixelValue >> 24) & 0xFF];
    			r = (redArray == null) ? pixelValue & 0x00FF0000 : redArray[(pixelValue >> 16) & 0xFF];
    			g = (greenArray == null) ? pixelValue & 0x0000FF00 : greenArray[(pixelValue >> 8) & 0xFF];
    			b = (blueArray == null) ? pixelValue & 0x000000FF : blueArray[(pixelValue) & 0xFF];

    			color = a + r + g + b;

    			pixels.position = i * 4;
    			pixels.writeUnsignedInt(color);
    		}

    		pixels.position = 0;
    		var destRect = Rectangle.__pool.get();
    		destRect.setTo(destPoint.x, destPoint.y, sw, sh);
    		setPixels(destRect, pixels);
    		Rectangle.__pool.release(destRect);
    	}
    public function perlinNoise(baseX:Float, baseY:Float, numOctaves:UInt, randomSeed:Int, stitch:Bool, fractalNoise:Bool, channelOptions:UInt = 7,
    			grayScale:Bool = false, offsets:Array<Point> = null):Void
    	{
    		if (!readable) return;
    		var noise = new PerlinNoise(randomSeed, numOctaves, channelOptions, grayScale, 0.5, stitch, 0.15);
    		noise.fill(this, baseX, baseY, 0);
    	}
    public function scroll(x:Int, y:Int):Void
    	{
    		if (!readable) return;
    		image.scroll(x, y);
    	}
    public function setPixel(x:Int, y:Int, color:Int):Void
    	{
    		if (!readable) return;
    		#if lime
    		image.setPixel(x, y, color, ARGB32);
    		#end
    	}
    public function setPixel32(x:Int, y:Int, color:Int):Void
    	{
    		if (!readable) return;
    		#if lime
    		image.setPixel32(x, y, color, ARGB32);
    		#end
    	}
    public function setPixels(rect:Rectangle, byteArray:ByteArray):Void
    	{
    		if (!readable || rect == null) return;

    		var length = (rect.width * rect.height * 4);
    		if (byteArray.bytesAvailable < length) throw new Error("End of file was encountered.", 2030);

    		#if lime
    		image.setPixels(rect.__toLimeRectangle(), byteArray, ARGB32, byteArray.endian);
    		#end
    	}
    public function setVector(rect:Rectangle, inputVector:Vector<UInt>):Void
    	{
    		var byteArray = new ByteArray();
    		byteArray.length = inputVector.length * 4;

    		for (color in inputVector)
    		{
    			byteArray.writeUnsignedInt(color);
    		}

    		byteArray.position = 0;
    		setPixels(rect, byteArray);
    	}
    public function threshold(sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point, operation:String, threshold:Int, color:Int = 0x00000000,
    			mask:Int = 0xFFFFFFFF, copySource:Bool = false):Int
    	{
    		if (sourceBitmapData == null
    			|| sourceRect == null
    			|| destPoint == null
    			|| sourceRect.x > sourceBitmapData.width
    			|| sourceRect.y > sourceBitmapData.height
    			|| destPoint.x > width
    			|| destPoint.y > height)
    		{
    			return 0;
    		}

    		#if lime
    		return image.threshold(sourceBitmapData.image, sourceRect.__toLimeRectangle(), destPoint.__toLimeVector2(), operation, threshold, color, mask,
    			copySource, ARGB32);
    		#else
    		return 0;
    		#end
    	}
    public function unlock(changeRect:Rectangle = null):Void {}
}
