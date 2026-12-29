package lime.graphics;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ImageBuffer {

    public function clone():ImageBuffer
    	{
    		var buffer = new ImageBuffer(data, width, height, bitsPerPixel);

    		#if kha
    		// TODO
    		#elseif flash
    		if (__srcBitmapData != null) buffer.__srcBitmapData = __srcBitmapData.clone();
    		#elseif (js && html5)
    		if (data != null)
    		{
    			buffer.data = new UInt8Array(data.byteLength);
    			var copy = new UInt8Array(data);
    			buffer.data.set(copy);
    		}
    		else if (__srcImageData != null)
    		{
    			buffer.__srcCanvas = cast Browser.document.createElement("canvas");
    			buffer.__srcContext = cast buffer.__srcCanvas.getContext("2d");
    			buffer.__srcCanvas.width = __srcImageData.width;
    			buffer.__srcCanvas.height = __srcImageData.height;
    			buffer.__srcImageData = buffer.__srcContext.createImageData(__srcImageData.width, __srcImageData.height);
    			var copy = new Uint8ClampedArray(__srcImageData.data);
    			buffer.__srcImageData.data.set(copy);
    		}
    		else if (__srcCanvas != null)
    		{
    			buffer.__srcCanvas = cast Browser.document.createElement("canvas");
    			buffer.__srcContext = cast buffer.__srcCanvas.getContext("2d");
    			buffer.__srcCanvas.width = __srcCanvas.width;
    			buffer.__srcCanvas.height = __srcCanvas.height;
    			buffer.__srcContext.drawImage(__srcCanvas, 0, 0);
    		}
    		else
    		{
    			buffer.__srcImage = __srcImage;
    		}
    		#elseif nodejs
    		if (data != null)
    		{
    			buffer.data = new UInt8Array(data.byteLength);
    			var copy = new UInt8Array(data);
    			buffer.data.set(copy);
    		}
    		buffer.__srcCustom = __srcCustom;
    		#else
    		if (data != null)
    		{
    			var bytes = Bytes.alloc(data.byteLength);
    			bytes.blit(0, buffer.data.buffer, 0, data.byteLength);
    			buffer.data = new UInt8Array(bytes);
    		}
    		#end

    		buffer.bitsPerPixel = bitsPerPixel;
    		buffer.format = format;
    		buffer.premultiplied = premultiplied;
    		buffer.transparent = transparent;
    		return buffer;
    	}
    @:noCompletion private function get_src():Dynamic
    	{
    		#if (js && html5)
    		if (__srcImage != null) return __srcImage;
    		return __srcCanvas;
    		#elseif flash
    		return __srcBitmapData;
    		#else
    		return __srcCustom;
    		#end
    	}
    @:noCompletion private function get_stride():Int
    	{
    		return width * Std.int(bitsPerPixel / 8);
    	}
    public function new(data:UInt8Array = null, width:Int = 0, height:Int = 0, bitsPerPixel:Int = 32, format:PixelFormat = null)
    	{
    		this.data = data;
    		this.width = width;
    		this.height = height;
    		this.bitsPerPixel = bitsPerPixel;
    		this.format = (format == null ? RGBA32 : format);
    		premultiplied = false;
    		transparent = true;
    	}
    @:noCompletion private function set_src(value:Dynamic):Dynamic
    	{
    		#if (js && html5)
    		if ((value is HTMLImage))
    		{
    			__srcImage = cast value;
    		}
    		else if ((value is CanvasElement))
    		{
    			__srcCanvas = cast value;
    			__srcContext = cast __srcCanvas.getContext("2d");
    		}
    		#elseif flash
    		__srcBitmapData = cast value;
    		#else
    		__srcCustom = value;
    		#end

    		return value;
    	}
}
