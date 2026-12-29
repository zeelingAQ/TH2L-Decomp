package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Video {
    // ---- 字段（成员表实证，2 个）----
    public var videoHeight:Dynamic;
    public var videoWidth:Dynamic;

    private function __enterFrame(event):Void
    	{
    		__backend.update();
    	}
    @:noCompletion private override function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		var bounds = Rectangle.__pool.get();
    		bounds.setTo(0, 0, __width, __height);
    		bounds.__transform(bounds, matrix);

    		rect.__expand(bounds.x, bounds.y, bounds.width, bounds.height);

    		Rectangle.__pool.release(bounds);
    	}
    @:noCompletion private function __getIndexBuffer(context:Context3D):IndexBuffer3D
    	{
    		#if (lime || js)
    		var gl = context.gl;

    		if (__indexBuffer == null || __indexBufferContext != context.__context)
    		{
    			// TODO: Use shared buffer on context

    			__indexBufferData = new UInt16Array(6);
    			__indexBufferData[0] = 0;
    			__indexBufferData[1] = 1;
    			__indexBufferData[2] = 2;
    			__indexBufferData[3] = 2;
    			__indexBufferData[4] = 1;
    			__indexBufferData[5] = 3;

    			__indexBufferContext = context.__context;
    			__indexBuffer = context.createIndexBuffer(6);
    			__indexBuffer.uploadFromTypedArray(__indexBufferData);
    		}
    		#end

    		return __indexBuffer;
    	}
    @:noCompletion private function __getTexture(context:Context3D):RectangleTexture
    	{
    		#if (js && html5)
    		if (__stream == null || __stream.__video == null) return null;

    		var gl = context.__context.webgl;
    		var internalFormat = gl.RGBA;
    		var format = gl.RGBA;

    		if (!__stream.__closed && __stream.__video.currentTime != __textureTime)
    		{
    			if (__texture == null)
    			{
    				__texture = context.createRectangleTexture(__stream.__video.videoWidth, __stream.__video.videoHeight, BGRA, false);
    			}

    			context.__bindGLTexture2D(__texture.__textureID);
    			gl.texImage2D(gl.TEXTURE_2D, 0, internalFormat, format, gl.UNSIGNED_BYTE, __stream.__video);

    			__textureTime = __stream.__video.currentTime;
    		}

    		return __texture;
    		#elseif (cpp && windows)
    		if (__nativeVideo == null || __nativeVideo.bitmapData == null) return null;

    		var nativeTexture = __nativeVideo.bitmapData.getTexture(context);
    		if (nativeTexture == null) return null;

    		__texture = cast nativeTexture;
    		__textureTime = __nativeVideo.currentTime;
    		return __texture;
    		#else
    		return null;
    		#end
    	}
    @:noCompletion private function __getVertexBuffer(context:Context3D):VertexBuffer3D
    	{
    		#if (lime || js)
    		var gl = context.gl;

    		if (__vertexBuffer == null
    			|| __vertexBufferContext != context.__context
    			|| __currentWidth != width
    			|| __currentHeight != height)
    		{
    			__currentWidth = width;
    			__currentHeight = height;
    			#if openfl_power_of_two
    			var newWidth = 1;
    			var newHeight = 1;

    			while (newWidth < width)
    			{
    				newWidth <<= 1;
    			}

    			while (newHeight < height)
    			{
    				newHeight <<= 1;
    			}

    			var uvWidth = width / newWidth;
    			var uvHeight = height / newHeight;
    			#else
    			var uvWidth = 1;
    			var uvHeight = 1;
    			#end

    			__vertexBufferData = new Float32Array(VERTEX_BUFFER_STRIDE * 4);

    			__vertexBufferData[0] = width;
    			__vertexBufferData[1] = height;
    			__vertexBufferData[3] = uvWidth;
    			__vertexBufferData[4] = uvHeight;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE + 1] = height;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE + 4] = uvHeight;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 2] = width;
    			__vertexBufferData[VERTEX_BUFFER_STRIDE * 2 + 3] = uvWidth;

    			__vertexBufferContext = context.__context;
    			__vertexBuffer = context.createVertexBuffer(4, VERTEX_BUFFER_STRIDE);
    			__vertexBuffer.uploadFromTypedArray(__vertexBufferData);
    		}
    		#end

    		return __vertexBuffer;
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (!hitObject.visible || __isMask) return false;
    		if (mask != null && !mask.__hitTestMask(x, y)) return false;

    		__getRenderTransform();

    		var px = __renderTransform.__transformInverseX(x, y);
    		var py = __renderTransform.__transformInverseY(x, y);

    		if (px > 0 && py > 0 && px <= __width && py <= __height)
    		{
    			if (stack != null && !interactiveOnly)
    			{
    				stack.push(hitObject);
    			}

    			return true;
    		}

    		return false;
    	}
    @:noCompletion private override function __hitTestMask(x:Float, y:Float):Bool
    	{
    		var point = Point.__pool.get();
    		point.setTo(x, y);

    		__globalToLocal(point, point);

    		var hit = (point.x > 0 && point.y > 0 && point.x <= __width && point.y <= __height);

    		Point.__pool.release(point);
    		return hit;
    	}
    public function attachNetStream(netStream:NetStream):Void
    	{
    		__stream = netStream;

    		#if (js && html5)
    		if (__stream != null && __stream.__video != null && !__stream.__closed)
    		{
    			__stream.__video.play();
    		}
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.boot");
    }
    public function clear():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.clear");
    }
    @:noCompletion private function get_height():Float
    	{
    		return __height * scaleY;
    	}
    public function get_videoHeight():Dynamic {
        return videoHeight;
    }
    public function get_videoWidth():Dynamic {
        return videoWidth;
    }
    @:noCompletion private function get_width():Float
    	{
    		return __width * __scaleX;
    	}
    public function new(?instance:#if cpp Instance #else Dynamic #end, smoothing:Bool = true):Void
    	{
    		super(new BitmapData(1, 1, true, 0x000000), NEVER, smoothing);

    		#if cpp
    		__backend = new LibVLCVideo(this, instance);
    		#else
    		__backend = new HTML5Video(this, instance);
    		#end
    	}
    @:noCompletion private override function set_height(value:Float):Float
    	{
    		if (scaleY != 1 || value != __height)
    		{
    			__setTransformDirty();
    			__dirty = true;
    		}

    		scaleY = 1;
    		return __height = value;
    	}
    @:noCompletion private override function set_width(value:Float):Float
    	{
    		if (__scaleX != 1 || __width != value)
    		{
    			__setTransformDirty();
    			__dirty = true;
    		}

    		scaleX = 1;
    		return __width = value;
    	}
}
