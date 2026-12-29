package lime.graphics;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Image {
    // ---- 字段（成员表实证，95 个）----
    public var data:Dynamic;
    public var get_src:Dynamic;
    public var set_src:Dynamic;
    public var colorTransform:Dynamic;
    public var copyChannel:Dynamic;
    public var copyPixels:Dynamic;
    public var fillRect:Dynamic;
    public var floodFill:Dynamic;
    public var getPixel:Dynamic;
    public var getPixel32:Dynamic;
    public var getPixels:Dynamic;
    public var merge:Dynamic;
    public var resize:Dynamic;
    public var scroll:Dynamic;
    public var setPixel:Dynamic;
    public var setPixel32:Dynamic;
    public var setPixels:Dynamic;
    public var data:Dynamic;
    public var format:Dynamic;
    public var premultiplied:Dynamic;
    public var transparent:Dynamic;
    public var clone:Dynamic;
    public var get_src:Dynamic;
    public var set_src:Dynamic;
    public var fromBytes:Dynamic;
    public var fromFile:Dynamic;
    public var rect:Dynamic;
    public var clone:Dynamic;
    public var colorTransform:Dynamic;
    public var copyChannel:Dynamic;
    public var copyPixels:Dynamic;
    public var encode:Dynamic;
    public var fillRect:Dynamic;
    public var floodFill:Dynamic;
    public var getColorBoundsRect:Dynamic;
    public var getPixel:Dynamic;
    public var getPixel32:Dynamic;
    public var getPixels:Dynamic;
    public var merge:Dynamic;
    public var resize:Dynamic;
    public var scroll:Dynamic;
    public var setPixel:Dynamic;
    public var setPixel32:Dynamic;
    public var setPixels:Dynamic;
    public var threshold:Dynamic;
    public var __clipRect:Dynamic;
    public var __fromBase64:Dynamic;
    public var __fromBytes:Dynamic;
    public var __fromFile:Dynamic;
    public var __fromImageBuffer:Dynamic;
    public var get_data:Dynamic;
    public var set_data:Dynamic;
    public var get_format:Dynamic;
    public var set_format:Dynamic;
    public var get_powerOfTwo:Dynamic;
    public var set_powerOfTwo:Dynamic;
    public var get_premultiplied:Dynamic;
    public var set_premultiplied:Dynamic;
    public var get_rect:Dynamic;
    public var get_src:Dynamic;
    public var set_src:Dynamic;
    public var get_transparent:Dynamic;
    public var set_transparent:Dynamic;
    public var fromBase64:Dynamic;
    public var fromBitmapData:Dynamic;
    public var fromBytes:Dynamic;
    public var fromCanvas:Dynamic;
    public var fromFile:Dynamic;
    public var fromImageElement:Dynamic;
    public var loadFromBase64:Dynamic;
    public var loadFromBytes:Dynamic;
    public var loadFromFile:Dynamic;
    public var __isGIF:Dynamic;
    public var __isJPG:Dynamic;
    public var __isPNG:Dynamic;
    public var __isWebP:Dynamic;
    public var get_data:Dynamic;
    public var get_format:Dynamic;
    public var fromBytes:Dynamic;
    public var fromFile:Dynamic;
    public var colorTransform:Dynamic;
    public var copyChannel:Dynamic;
    public var copyPixels:Dynamic;
    public var fillRect:Dynamic;
    public var floodFill:Dynamic;
    public var getColorBoundsRect:Dynamic;
    public var getPixel:Dynamic;
    public var getPixel32:Dynamic;
    public var getPixels:Dynamic;
    public var merge:Dynamic;
    public var resize:Dynamic;
    public var setPixel:Dynamic;
    public var setPixel32:Dynamic;
    public var setPixels:Dynamic;
    public var threshold:Dynamic;

    public function __clipRect():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.__clipRect");
    }
    public function __fromBase64():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.__fromBase64");
    }
    public function __fromBytes():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.__fromBytes");
    }
    public function __fromFile():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.__fromFile");
    }
    public function __fromImageBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.__fromImageBuffer");
    }
    private static function __isGIF(bytes:Bytes):Bool
    	{
    		if (bytes == null || bytes.length < 6) return false;

    		var header = bytes.getString(0, 6);
    		return (header == "GIF87a" || header == "GIF89a");
    	}
    private static function __isJPG(bytes:Bytes):Bool
    	{
    		if (bytes == null || bytes.length < 4) return false;

    		return bytes.get(0) == 0xFF
    			&& bytes.get(1) == 0xD8
    			&& bytes.get(bytes.length - 2) == 0xFF
    			&& bytes.get(bytes.length - 1) == 0xD9;
    	}
    private static function __isPNG(bytes:Bytes):Bool
    	{
    		if (bytes == null || bytes.length < 8) return false;

    		return (bytes.get(0) == 0x89 && bytes.get(1) == "P".code && bytes.get(2) == "N".code && bytes.get(3) == "G".code && bytes.get(4) == "\r".code
    			&& bytes.get(5) == "\n".code && bytes.get(6) == 0x1A && bytes.get(7) == "\n".code);
    	}
    private static function __isWebP(bytes:Bytes):Bool
    	{
    		if (bytes == null || bytes.length < 16) return false;

    		return (bytes.getString(0, 4) == "RIFF" && bytes.getString(8, 4) == "WEBP");
    	}
    public function clone():Image
    	{
    		if (buffer != null)
    		{
    			#if (js && html5)
    			if (type == CANVAS)
    			{
    				ImageCanvasUtil.convertToCanvas(this);
    			}
    			else
    			{
    				ImageCanvasUtil.convertToData(this);
    			}
    			#end

    			var image = new Image(buffer.clone(), offsetX, offsetY, width, height, null, type);
    			image.version = version;
    			return image;
    		}
    		else
    		{
    			return new Image(null, offsetX, offsetY, width, height, null, type);
    		}
    	}
    public function colorTransform(rect:Rectangle, colorMatrix:ColorMatrix):Void
    	{
    		rect = __clipRect(rect);
    		if (buffer == null || rect == null) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.colorTransform(this, rect, colorMatrix);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				ImageDataUtil.colorTransform(this, rect, colorMatrix);

    			case FLASH:
    				rect.offset(offsetX, offsetY);
    				buffer.__srcBitmapData.colorTransform(rect.__toFlashRectangle(), colorMatrix.__toFlashColorTransform());

    			default:
    		}
    	}
    public function copyChannel(sourceImage:Image, sourceRect:Rectangle, destPoint:Vector2, sourceChannel:ImageChannel, destChannel:ImageChannel):Void
    	{
    		sourceRect = __clipRect(sourceRect);
    		if (buffer == null || sourceRect == null) return;
    		if (destChannel == ALPHA && !transparent) return;
    		if (sourceRect.width <= 0 || sourceRect.height <= 0) return;
    		if (sourceRect.x + sourceRect.width > sourceImage.width) sourceRect.width = sourceImage.width - sourceRect.x;
    		if (sourceRect.y + sourceRect.height > sourceImage.height) sourceRect.height = sourceImage.height - sourceRect.y;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.copyChannel(this, sourceImage, sourceRect, destPoint, sourceChannel, destChannel);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				ImageCanvasUtil.convertToData(sourceImage);
    				#end

    				ImageDataUtil.copyChannel(this, sourceImage, sourceRect, destPoint, sourceChannel, destChannel);

    			case FLASH:
    				var srcChannel = switch (sourceChannel)
    				{
    					case RED: 1;
    					case GREEN: 2;
    					case BLUE: 4;
    					case ALPHA: 8;
    				}

    				var dstChannel = switch (destChannel)
    				{
    					case RED: 1;
    					case GREEN: 2;
    					case BLUE: 4;
    					case ALPHA: 8;
    				}

    				sourceRect.offset(sourceImage.offsetX, sourceImage.offsetY);
    				destPoint.offset(offsetX, offsetY);

    				buffer.__srcBitmapData.copyChannel(sourceImage.buffer.src, sourceRect.__toFlashRectangle(), destPoint.__toFlashPoint(), srcChannel,
    					dstChannel);

    			default:
    		}
    	}
    public function copyPixels(sourceImage:Image, sourceRect:Rectangle, destPoint:Vector2, alphaImage:Image = null, alphaPoint:Vector2 = null,
    			mergeAlpha:Bool = false):Void
    	{
    		if (buffer == null || sourceImage == null) return;
    		if (sourceRect.width <= 0 || sourceRect.height <= 0) return;
    		if (width <= 0 || height <= 0) return;

    		if (sourceRect.x + sourceRect.width > sourceImage.width) sourceRect.width = sourceImage.width - sourceRect.x;
    		if (sourceRect.y + sourceRect.height > sourceImage.height) sourceRect.height = sourceImage.height - sourceRect.y;

    		if (sourceRect.x < 0)
    		{
    			sourceRect.width += sourceRect.x;
    			sourceRect.x = 0;
    		}

    		if (sourceRect.y < 0)
    		{
    			sourceRect.height += sourceRect.y;
    			sourceRect.y = 0;
    		}

    		if (destPoint.x + sourceRect.width > width) sourceRect.width = width - destPoint.x;
    		if (destPoint.y + sourceRect.height > height) sourceRect.height = height - destPoint.y;

    		if (destPoint.x < 0)
    		{
    			sourceRect.width += destPoint.x;
    			sourceRect.x -= destPoint.x;
    			destPoint.x = 0;
    		}

    		if (destPoint.y < 0)
    		{
    			sourceRect.height += destPoint.y;
    			sourceRect.y -= destPoint.y;
    			destPoint.y = 0;
    		}

    		if (sourceImage == this && destPoint.x < sourceRect.right && destPoint.y < sourceRect.bottom)
    		{
    			// TODO: Optimize further?
    			sourceImage = clone();
    		}

    		if (alphaImage == sourceImage && (alphaPoint == null || (alphaPoint.x == 0 && alphaPoint.y == 0)))
    		{
    			alphaImage = null;
    			alphaPoint = null;
    		}

    		switch (type)
    		{
    			case CANVAS:
    				if (alphaImage != null)
    				{
    					ImageCanvasUtil.convertToData(this);
    					ImageCanvasUtil.convertToData(sourceImage);
    					if (alphaImage != null) ImageCanvasUtil.convertToData(alphaImage);

    					ImageDataUtil.copyPixels(this, sourceImage, sourceRect, destPoint, alphaImage, alphaPoint, mergeAlpha);
    				}
    				else
    				{
    					ImageCanvasUtil.convertToCanvas(this);
    					ImageCanvasUtil.convertToCanvas(sourceImage);
    					ImageCanvasUtil.copyPixels(this, sourceImage, sourceRect, destPoint, alphaImage, alphaPoint, mergeAlpha);
    				}

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				ImageCanvasUtil.convertToData(sourceImage);
    				if (alphaImage != null) ImageCanvasUtil.convertToData(alphaImage);
    				#end

    				ImageDataUtil.copyPixels(this, sourceImage, sourceRect, destPoint, alphaImage, alphaPoint, mergeAlpha);

    			case FLASH:
    				sourceRect.offset(sourceImage.offsetX, sourceImage.offsetY);
    				destPoint.offset(offsetX, offsetY);

    				if (alphaImage != null && alphaPoint != null)
    				{
    					alphaPoint.offset(alphaImage.offsetX, alphaImage.offsetY);
    				}

    				buffer.__srcBitmapData.copyPixels(sourceImage.buffer.__srcBitmapData, sourceRect.__toFlashRectangle(), destPoint.__toFlashPoint(),
    					alphaImage != null ? alphaImage.buffer.src : null, alphaPoint != null ? alphaPoint.__toFlashPoint() : null, mergeAlpha);

    			default:
    		}
    	}
    public function encode(format:ImageFileFormat = null, quality:Int = 90):Bytes
    	{
    		switch (format)
    		{
    			case null, ImageFileFormat.PNG:
    				return PNG.encode(this);

    			case ImageFileFormat.JPEG:
    				return JPEG.encode(this, quality);

    			case ImageFileFormat.BMP:
    				return BMP.encode(this);

    			default:
    		}

    		return null;
    	}
    public function fillRect(rect:Rectangle, color:Int, format:PixelFormat = null):Void
    	{
    		rect = __clipRect(rect);
    		if (buffer == null || rect == null) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.fillRect(this, rect, color, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				if (buffer.data.length == 0) return;

    				ImageDataUtil.fillRect(this, rect, color, format);

    			case FLASH:
    				rect.offset(offsetX, offsetY);

    				var argb:ARGB = switch (format)
    				{
    					case ARGB32: color;
    					case BGRA32: (color : BGRA);
    					default: (color : RGBA);
    				}

    				buffer.__srcBitmapData.fillRect(rect.__toFlashRectangle(), argb);

    			default:
    		}
    	}
    public function floodFill(x:Int, y:Int, color:Int, format:PixelFormat = null):Void
    	{
    		if (buffer == null) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.floodFill(this, x, y, color, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				ImageDataUtil.floodFill(this, x, y, color, format);

    			case FLASH:
    				var argb:ARGB = switch (format)
    				{
    					case ARGB32: color;
    					case BGRA32: (color : BGRA);
    					default: (color : RGBA);
    				}

    				buffer.__srcBitmapData.floodFill(x + offsetX, y + offsetY, argb);

    			default:
    		}
    	}
    public static function fromBase64(base64:String, type:String):Image
    	{
    		if (base64 == null) return null;
    		var image = new Image();
    		image.__fromBase64(base64, type);
    		return image;
    	}
    public static function fromBitmapData(bitmapData:#if flash BitmapData #else Dynamic #end):Image
    	{
    		if (bitmapData == null) return null;
    		#if flash
    		var buffer = new ImageBuffer(null, bitmapData.width, bitmapData.height);
    		buffer.__srcBitmapData = bitmapData;
    		buffer.transparent = bitmapData.transparent;
    		return new Image(buffer);
    		#else
    		return bitmapData.image;
    		#end
    	}
    public static function fromBytes(bytes:Bytes):Image
    	{
    		if (bytes == null) return null;
    		var image = new Image();
    		if (image.__fromBytes(bytes))
    		{
    			return image;
    		}
    		else
    		{
    			return null;
    		}
    	}
    public static function fromCanvas(canvas:#if (js && html5) CanvasElement #else Dynamic #end):Image
    	{
    		if (canvas == null) return null;
    		var buffer = new ImageBuffer(null, canvas.width, canvas.height);
    		buffer.src = canvas;
    		var image = new Image(buffer);

    		image.type = CANVAS;
    		return image;
    	}
    public static function fromFile(path:String):Image
    	{
    		if (path == null) return null;
    		var image = new Image();
    		if (image.__fromFile(path))
    		{
    			return image;
    		}
    		else
    		{
    			return null;
    		}
    	}
    public static function fromImageElement(image:#if (js && html5) ImageElement #else Dynamic #end):Image
    	{
    		if (image == null) return null;
    		var buffer = new ImageBuffer(null, image.width, image.height);
    		buffer.src = image;
    		var _image = new Image(buffer);

    		_image.type = CANVAS;
    		return _image;
    	}
    public function getColorBoundsRect(mask:Int, color:Int, findColor:Bool = true, format:PixelFormat = null):Rectangle
    	{
    		if (buffer == null) return null;

    		switch (type)
    		{
    			case CANVAS:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				return ImageDataUtil.getColorBoundsRect(this, mask, color, findColor, format);

    			case DATA:
    				return ImageDataUtil.getColorBoundsRect(this, mask, color, findColor, format);

    			case FLASH:
    				var rect = buffer.__srcBitmapData.getColorBoundsRect(mask, color, findColor);
    				return new Rectangle(rect.x, rect.y, rect.width, rect.height);

    			default:
    				return null;
    		}
    	}
    public function getPixel(x:Int, y:Int, format:PixelFormat = null):Int
    	{
    		if (buffer == null || x < 0 || y < 0 || x >= width || y >= height) return 0;

    		switch (type)
    		{
    			case CANVAS:
    				return ImageCanvasUtil.getPixel(this, x, y, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				return ImageDataUtil.getPixel(this, x, y, format);

    			case FLASH:
    				var color:ARGB = buffer.__srcBitmapData.getPixel(x + offsetX, y + offsetY);

    				switch (format)
    				{
    					case ARGB32: return color;
    					case BGRA32:
    						var bgra:BGRA = color;
    						return bgra;
    					default:
    						var rgba:RGBA = color;
    						return rgba;
    				}

    			default:
    				return 0;
    		}
    	}
    public function getPixel32(x:Int, y:Int, format:PixelFormat = null):Int
    	{
    		if (buffer == null || x < 0 || y < 0 || x >= width || y >= height) return 0;

    		switch (type)
    		{
    			case CANVAS:
    				return ImageCanvasUtil.getPixel32(this, x, y, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				return ImageDataUtil.getPixel32(this, x, y, format);

    			case FLASH:
    				var color:ARGB = buffer.__srcBitmapData.getPixel32(x + offsetX, y + offsetY);

    				switch (format)
    				{
    					case ARGB32: return color;
    					case BGRA32:
    						var bgra:BGRA = color;
    						return bgra;
    					default:
    						var rgba:RGBA = color;
    						return rgba;
    				}

    			default:
    				return 0;
    		}
    	}
    public function getPixels(rect:Rectangle, format:PixelFormat = null):Bytes
    	{
    		if (buffer == null) return null;

    		switch (type)
    		{
    			case CANVAS:
    				return ImageCanvasUtil.getPixels(this, rect, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				return ImageDataUtil.getPixels(this, rect, format);

    			case FLASH:
    				#if flash
    				rect.offset(offsetX, offsetY);
    				var byteArray:ByteArray = buffer.__srcBitmapData.getPixels(rect.__toFlashRectangle());

    				switch (format)
    				{
    					case ARGB32: // do nothing
    					case BGRA32:
    						var color:BGRA;
    						var length = Std.int(byteArray.length / 4);

    						for (i in 0...length)
    						{
    							color = (byteArray.readUnsignedInt() : ARGB);
    							byteArray.position -= 4;
    							byteArray.writeUnsignedInt(color);
    						}

    						byteArray.position = 0;

    					default:
    						var color:RGBA;
    						var length = Std.int(byteArray.length / 4);

    						for (i in 0...length)
    						{
    							color = (byteArray.readUnsignedInt() : ARGB);
    							byteArray.position -= 4;
    							byteArray.writeUnsignedInt(color);
    						}

    						byteArray.position = 0;
    				}

    				return Bytes.ofData(byteArray);
    				#else
    				return null;
    				#end

    			default:
    				return null;
    		}
    	}
    public function get_data():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_data");
    }
    public function get_format():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_format");
    }
    public function get_powerOfTwo():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_powerOfTwo");
    }
    public function get_premultiplied():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_premultiplied");
    }
    public function get_rect():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_rect");
    }
    public function get_src():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_src");
    }
    public function get_transparent():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.get_transparent");
    }
    public static function loadFromBase64(base64:String, type:String):Future<Image>
    	{
    		if (base64 == null || type == null) return Future.withValue(null);

    		#if (js && html5 && !display)
    		return HTML5HTTPRequest.loadImage("data:" + type + ";base64," + base64);
    		#else
    		if (base64 != null)
    		{
    			return loadFromBytes(Base64.decode(base64));
    		}
    		else
    		{
    			return cast Future.withError("");
    		}
    		#end
    	}
    public static function loadFromBytes(bytes:Bytes):Future<Image>
    	{
    		if (bytes == null) return Future.withValue(null);

    		#if (js && html5)
    		var type = "";

    		if (__isPNG(bytes))
    		{
    			type = "image/png";
    		}
    		else if (__isJPG(bytes))
    		{
    			type = "image/jpeg";
    		}
    		else if (__isGIF(bytes))
    		{
    			type = "image/gif";
    		}
    		else if (__isWebP(bytes))
    		{
    			type = "image/webp";
    		}
    		else
    		{
    			// throw "Image tried to read PNG/JPG Bytes, but found an invalid header.";
    			return Future.withValue(null);
    		}
    		#if !display
    		return HTML5HTTPRequest.loadImageFromBytes(bytes, type);
    		#else
    		return loadFromBase64(Base64.encode(bytes), type);
    		#end
    		#elseif flash
    		var promise = new Promise<Image>();

    		var loader = new Loader();

    		loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(event)
    		{
    			promise.complete(Image.fromBitmapData(cast(loader.content, Bitmap).bitmapData));
    		});

    		loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS, function(event)
    		{
    			promise.progress(Std.int(event.bytesLoaded), Std.int(event.bytesTotal));
    		});

    		loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(event)
    		{
    			promise.error(event.errorID);
    		});

    		loader.loadBytes(bytes.getData());

    		return promise.future;
    		#else
    		return new Future<Image>(function() return fromBytes(bytes), true);
    		#end
    	}
    public static function loadFromFile(path:String):Future<Image>
    	{
    		if (path == null) return Future.withValue(null);

    		#if kha
    		var promise = new Promise<Image>();

    		function fromFileAsync(path:String, onload:Image->Void)
    		{
    			if (path == null) return null;
    			var image = new Image();
    			image.__fromFile(path, onload);
    			return image;
    		}

    		fromFileAsync(path.substring(path.lastIndexOf('/') + 1), function(image:Image)
    		{
    			promise.complete(image);
    		});

    		return promise.future;
    		#elseif (js && html5 && !display)
    		return HTML5HTTPRequest.loadImage(path);
    		#elseif flash
    		var promise = new Promise<Image>();

    		var loader = new Loader();

    		loader.contentLoaderInfo.addEventListener(Event.COMPLETE, function(event)
    		{
    			promise.complete(Image.fromBitmapData(cast(loader.content, Bitmap).bitmapData));
    		});

    		loader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS, function(event)
    		{
    			promise.progress(Std.int(event.bytesLoaded), Std.int(event.bytesTotal));
    		});

    		loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR, function(event)
    		{
    			promise.error(event.errorID);
    		});

    		loader.load(new URLRequest(path), new LoaderContext(true));

    		return promise.future;
    		#else
    		var request = new HTTPRequest<Image>();
    		return request.load(path).then(function(image)
    		{
    			if (image != null)
    			{
    				return Future.withValue(image);
    			}
    			else
    			{
    				return cast Future.withError("");
    			}
    		});
    		#end
    	}
    public function merge(sourceImage:Image, sourceRect:Rectangle, destPoint:Vector2, redMultiplier:Int, greenMultiplier:Int, blueMultiplier:Int,
    			alphaMultiplier:Int):Void
    	{
    		if (buffer == null || sourceImage == null) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.convertToCanvas(this);
    				ImageCanvasUtil.merge(this, sourceImage, sourceRect, destPoint, redMultiplier, greenMultiplier, blueMultiplier, alphaMultiplier);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				ImageCanvasUtil.convertToData(sourceImage);
    				#end

    				ImageDataUtil.merge(this, sourceImage, sourceRect, destPoint, redMultiplier, greenMultiplier, blueMultiplier, alphaMultiplier);

    			case FLASH:
    				sourceRect.offset(offsetX, offsetY);
    				buffer.__srcBitmapData.merge(sourceImage.buffer.__srcBitmapData, sourceRect.__toFlashRectangle(), destPoint.__toFlashPoint(), redMultiplier,
    					greenMultiplier, blueMultiplier, alphaMultiplier);

    			default:
    				return;
    		}
    	}
    public function new(buffer:ImageBuffer = null, offsetX:Int = 0, offsetY:Int = 0, width:Int = -1, height:Int = -1, color:Null<Int> = null,
    			type:ImageType = null)
    	{
    		this.offsetX = offsetX;
    		this.offsetY = offsetY;
    		this.width = width;
    		this.height = height;

    		version = 0;

    		if (type == null)
    		{
    			#if (js && html5)
    			type = CANVAS;
    			#elseif flash
    			type = FLASH;
    			#else
    			type = DATA;
    			#end
    		}

    		this.type = type;

    		if (buffer == null)
    		{
    			if (width > 0 && height > 0)
    			{
    				switch (this.type)
    				{
    					case CANVAS:
    						this.buffer = new ImageBuffer(null, width, height);
    						ImageCanvasUtil.createCanvas(this, width, height);

    						if (color != null && color != 0)
    						{
    							fillRect(new Rectangle(0, 0, width, height), color);
    						}

    					case DATA:
    						this.buffer = new ImageBuffer(new UInt8Array(width * height * 4), width, height);

    						if (color != null && color != 0)
    						{
    							fillRect(new Rectangle(0, 0, width, height), color);
    						}

    					case FLASH:
    						#if flash
    						this.buffer = new ImageBuffer(null, width, height);
    						this.buffer.src = new BitmapData(width, height, true, ((color & 0xFF) << 24) | (color >> 8));
    						#end

    					default:
    				}
    			}
    		}
    		else
    		{
    			__fromImageBuffer(buffer);
    		}
    	}
    public function resize(newWidth:Int, newHeight:Int):Void
    	{
    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.resize(this, newWidth, newHeight);

    			case DATA:
    				ImageDataUtil.resize(this, newWidth, newHeight);

    			case FLASH:
    				#if flash
    				var matrix = new Matrix();
    				matrix.scale(newWidth / buffer.__srcBitmapData.width, newHeight / buffer.__srcBitmapData.height);
    				var data = new BitmapData(newWidth, newHeight, true, 0x00FFFFFF);
    				data.draw(buffer.__srcBitmapData, matrix, null, null, null, true);
    				buffer.__srcBitmapData = data;
    				#end

    			default:
    		}

    		buffer.width = newWidth;
    		buffer.height = newHeight;

    		offsetX = 0;
    		offsetY = 0;
    		width = newWidth;
    		height = newHeight;
    	}
    public function scroll(x:Int, y:Int):Void
    	{
    		if (buffer == null) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.scroll(this, x, y);

    			case DATA:
    				copyPixels(this, rect, new Vector2(x, y));

    			case FLASH:
    				buffer.__srcBitmapData.scroll(x + offsetX, y + offsetX);

    			default:
    		}
    	}
    public function setPixel(x:Int, y:Int, color:Int, format:PixelFormat = null):Void
    	{
    		if (buffer == null || x < 0 || y < 0 || x >= width || y >= height) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.setPixel(this, x, y, color, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				ImageDataUtil.setPixel(this, x, y, color, format);

    			case FLASH:
    				var argb:ARGB = switch (format)
    				{
    					case ARGB32: color;
    					case BGRA32: (color : BGRA);
    					default: (color : RGBA);
    				}

    				buffer.__srcBitmapData.setPixel(x + offsetX, y + offsetX, argb);

    			default:
    		}
    	}
    public function setPixel32(x:Int, y:Int, color:Int, format:PixelFormat = null):Void
    	{
    		if (buffer == null || x < 0 || y < 0 || x >= width || y >= height) return;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.setPixel32(this, x, y, color, format);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				ImageDataUtil.setPixel32(this, x, y, color, format);

    			case FLASH:
    				var argb:ARGB = switch (format)
    				{
    					case ARGB32: color;
    					case BGRA32: (color : BGRA);
    					default: (color : RGBA);
    				}

    				buffer.__srcBitmapData.setPixel32(x + offsetX, y + offsetY, argb);

    			default:
    		}
    	}
    public function setPixels(rect:Rectangle, bytePointer:BytePointer, format:PixelFormat = null, endian:Endian = null):Void
    	{
    		rect = __clipRect(rect);
    		if (buffer == null || rect == null) return;
    		if (endian == null) endian = BIG_ENDIAN;

    		switch (type)
    		{
    			case CANVAS:
    				ImageCanvasUtil.setPixels(this, rect, bytePointer, format, endian);

    			case DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				#end

    				ImageDataUtil.setPixels(this, rect, bytePointer, format, endian);

    			case FLASH:
    				#if flash
    				rect.offset(offsetX, offsetY);
    				var byteArray = new ByteArray();

    				switch (format)
    				{
    					case ARGB32: // do nothing
    					case BGRA32:
    						var srcData:ByteArray = bytePointer.bytes.getData();
    						byteArray = new ByteArray();
    						byteArray.position = bytePointer.offset;
    						#if flash
    						byteArray.length = srcData.length;
    						#end

    						var color:BGRA;
    						var length = Std.int(byteArray.length / 4);

    						for (i in 0...length)
    						{
    							color = srcData.readUnsignedInt();
    							byteArray.writeUnsignedInt(cast(color, ARGB));
    						}

    						srcData.position = 0;
    						byteArray.position = 0;

    					default:
    						var srcData = bytePointer.bytes.getData();
    						byteArray = new ByteArray();
    						byteArray.position = bytePointer.offset;
    						#if flash
    						byteArray.length = srcData.length;
    						#end

    						var color:RGBA;
    						var length = Std.int(byteArray.length / 4);

    						for (i in 0...length)
    						{
    							color = srcData.readUnsignedInt();
    							byteArray.writeUnsignedInt(cast(color, ARGB));
    						}

    						srcData.position = 0;
    						byteArray.position = 0;
    				}

    				buffer.__srcBitmapData.setPixels(rect.__toFlashRectangle(), byteArray);
    				#end

    			default:
    		}
    	}
    public function set_data():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.set_data");
    }
    public function set_format():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.set_format");
    }
    public function set_powerOfTwo():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.set_powerOfTwo");
    }
    public function set_premultiplied():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.set_premultiplied");
    }
    public function set_src():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.set_src");
    }
    public function set_transparent():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.Image.set_transparent");
    }
    public function threshold(sourceImage:Image, sourceRect:Rectangle, destPoint:Vector2, operation:String, threshold:Int, color:Int = 0x00000000,
    			mask:Int = 0xFFFFFFFF, copySource:Bool = false, format:PixelFormat = null):Int
    	{
    		if (buffer == null || sourceImage == null || sourceRect == null) return 0;

    		switch (type)
    		{
    			case CANVAS, DATA:
    				#if (js && html5)
    				ImageCanvasUtil.convertToData(this);
    				ImageCanvasUtil.convertToData(sourceImage);
    				#end

    				return ImageDataUtil.threshold(this, sourceImage, sourceRect, destPoint, operation, threshold, color, mask, copySource, format);

    			case FLASH:
    				var _color:ARGB = switch (format)
    				{
    					case ARGB32: color;
    					case BGRA32: (color : BGRA);
    					default: (color : RGBA);
    				}

    				var _mask:ARGB = switch (format)
    				{
    					case ARGB32: mask;
    					case BGRA32: (mask : BGRA);
    					default: (mask : RGBA);
    				}

    				sourceRect.offset(sourceImage.offsetX, sourceImage.offsetY);
    				destPoint.offset(offsetX, offsetY);

    				return buffer.__srcBitmapData.threshold(sourceImage.buffer.src, sourceRect.__toFlashRectangle(), destPoint.__toFlashPoint(), operation,
    					threshold, _color, _mask, copySource);

    			default:
    		}

    		return 0;
    	}
}
