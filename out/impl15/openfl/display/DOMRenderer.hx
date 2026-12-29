package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DOMRenderer {

    @SuppressWarnings("checkstyle:Dynamic")
    	public function applyStyle(parent:DisplayObject, childElement:#if (js && html5 && !display) Element #else Dynamic #end):Void
    	{
    		#if (js && html5)
    		if (parent != null && childElement != null)
    		{
    			if (parent.__style == null || childElement.parentElement != element)
    			{
    				__initializeElement(parent, childElement);
    			}

    			parent.__style = childElement.style;

    			__updateClip(parent);
    			__applyStyle(parent, true, true, true);
    		}
    		#end
    	}
    @:noCompletion private function __popMask():Void
    	{
    		__popMaskRect();
    	}
    @:noCompletion private override function __popMaskObject(object:DisplayObject, handleScrollRect:Bool = true):Void
    	{
    		if (object.__mask != null)
    		{
    			__popMask();
    		}

    		if (handleScrollRect && object.__scrollRect != null)
    		{
    			__popMaskRect();
    		}
    	}
    @:noCompletion private override function __popMaskRect():Void
    	{
    		if (__numClipRects > 0)
    		{
    			__numClipRects--;

    			if (__numClipRects > 0)
    			{
    				__currentClipRect = __clipRects[__numClipRects - 1];
    			}
    			else
    			{
    				__currentClipRect = null;
    			}
    		}
    	}
    @:noCompletion private override function __pushMask(mask:DisplayObject):Void
    	{
    		// TODO: Handle true mask shape, as well as alpha test

    		__pushMaskRect(mask.getBounds(mask), mask.__renderTransform);
    	}
    @:noCompletion private override function __pushMaskObject(object:DisplayObject, handleScrollRect:Bool = true):Void
    	{
    		if (handleScrollRect && object.__scrollRect != null)
    		{
    			__pushMaskRect(object.__scrollRect, object.__renderTransform);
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

    		var clipRect = __clipRects[__numClipRects];
    		rect.__transform(clipRect, transform);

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

    		__currentClipRect = clipRect;
    		__numClipRects++;
    	}
    @:noCompletion private override function __render(object:IBitmapDrawable):Void
    	{
    		if (!__stage.__transparent)
    		{
    			element.style.background = __stage.__colorString;
    		}
    		else
    		{
    			element.style.background = "none";
    		}

    		__z = 1;
    		__renderDrawable(object);
    	}
    @:noCompletion private function __renderDrawable(object:IBitmapDrawable):Void
    	{
    		if (object == null) return;

    		switch (object.__drawableType)
    		{
    			case BITMAP_DATA:
    				// DOMBitmapData.renderDrawable(cast object, this);
    			case STAGE, SPRITE:
    				DOMDisplayObjectContainer.renderDrawable(cast object, this);
    			case BITMAP:
    				DOMBitmap.renderDrawable(cast object, this);
    			case SHAPE:
    				DOMDisplayObject.renderDrawable(cast object, this);
    			case SIMPLE_BUTTON:
    				DOMSimpleButton.renderDrawable(cast object, this);
    			case TEXT_FIELD:
    				DOMTextField.renderDrawable(cast object, this);
    			case VIDEO:
    				DOMVideo.renderDrawable(cast object, this);
    			case TILEMAP:
    				DOMTilemap.renderDrawable(cast object, this);
    			case DOM_ELEMENT:
    				#if (js && html5)
    				var domElement:DOMElement = cast object;
    				if (domElement.stage != null && domElement.__worldVisible && domElement.__renderable)
    				{
    					if (!domElement.__active)
    					{
    						__initializeElement(domElement, domElement.__element);
    						domElement.__active = true;
    					}

    					__updateClip(domElement);
    					__applyStyle(domElement, true, true, true);
    				}
    				else
    				{
    					if (domElement.__active)
    					{
    						element.removeChild(domElement.__element);
    						domElement.__active = false;
    					}
    				}

    				DOMDisplayObject.renderDrawable(domElement, this);
    				#end
    			default:
    		}
    	}
    @:noCompletion private function __renderDrawableClear(object:IBitmapDrawable):Void
    	{
    		if (object == null) return;

    		switch (object.__drawableType)
    		{
    			case BITMAP_DATA:
    				// DOMBitmapData.renderDrawableClear(cast object, this);
    			case STAGE, SPRITE:
    				DOMDisplayObjectContainer.renderDrawableClear(cast object, this);
    			case BITMAP:
    				DOMBitmap.renderDrawableClear(cast object, this);
    			case SHAPE:
    				DOMDisplayObject.renderDrawableClear(cast object, this);
    			case SIMPLE_BUTTON:
    				DOMSimpleButton.renderDrawableClear(cast object, this);
    			case TEXT_FIELD:
    				DOMTextField.renderDrawableClear(cast object, this);
    			case VIDEO:
    				DOMVideo.renderDrawableClear(cast object, this);
    			case TILEMAP:
    				DOMTilemap.renderDrawableClear(cast object, this);
    			default:
    		}
    	}
    @:noCompletion private override function __setBlendMode(value:BlendMode):Void
    	{
    		if (__overrideBlendMode != null) value = __overrideBlendMode;
    		if (__blendMode == value) return;

    		__blendMode = value;

    		// if (__context != null) {

    		// 	switch (blendMode) {

    		// 		case ADD:

    		// 			__context.globalCompositeOperation = "lighter";

    		// 		case ALPHA:

    		// 			__context.globalCompositeOperation = "destination-in";

    		// 		case DARKEN:

    		// 			__context.globalCompositeOperation = "darken";

    		// 		case DIFFERENCE:

    		// 			__context.globalCompositeOperation = "difference";

    		// 		case ERASE:

    		// 			__context.globalCompositeOperation = "destination-out";

    		// 		case HARDLIGHT:

    		// 			__context.globalCompositeOperation = "hard-light";

    		// 		//case INVERT:

    		// 			//__context.globalCompositeOperation = "";

    		// 		case LAYER:

    		// 			__context.globalCompositeOperation = "source-over";

    		// 		case LIGHTEN:

    		// 			__context.globalCompositeOperation = "lighten";

    		// 		case MULTIPLY:

    		// 			__context.globalCompositeOperation = "multiply";

    		// 		case OVERLAY:

    		// 			__context.globalCompositeOperation = "overlay";

    		// 		case SCREEN:

    		// 			__context.globalCompositeOperation = "screen";

    		// 		//case SHADER:

    		// 			//__context.globalCompositeOperation = "";

    		// 		//case SUBTRACT:

    		// 			//__context.globalCompositeOperation = "";

    		// 		default:

    		// 			__context.globalCompositeOperation = "source-over";

    		// 	}

    		// }
    	}
    @:noCompletion private function __updateClip(displayObject:DisplayObject):Void
    	{
    		if (__currentClipRect == null)
    		{
    			displayObject.__worldClipChanged = (displayObject.__worldClip != null);
    			displayObject.__worldClip = null;
    		}
    		else
    		{
    			if (displayObject.__worldClip == null)
    			{
    				displayObject.__worldClip = new Rectangle();
    			}

    			var clip = Rectangle.__pool.get();
    			var matrix = Matrix.__pool.get();

    			matrix.copyFrom(displayObject.__renderTransform);
    			matrix.invert();

    			__currentClipRect.__transform(clip, matrix);

    			if (clip.equals(displayObject.__worldClip))
    			{
    				displayObject.__worldClipChanged = false;
    			}
    			else
    			{
    				displayObject.__worldClip.copyFrom(clip);
    				displayObject.__worldClipChanged = true;
    			}

    			Rectangle.__pool.release(clip);
    			Matrix.__pool.release(matrix);
    		}
    	}
    @SuppressWarnings("checkstyle:Dynamic")
    	public function applyStyle(parent:DisplayObject, childElement:#if (js && html5 && !display) Element #else Dynamic #end):Void
    	{
    		#if (js && html5)
    		if (parent != null && childElement != null)
    		{
    			if (parent.__style == null || childElement.parentElement != element)
    			{
    				__initializeElement(parent, childElement);
    			}

    			parent.__style = childElement.style;

    			__updateClip(parent);
    			__applyStyle(parent, true, true, true);
    		}
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.boot");
    }
    @SuppressWarnings("checkstyle:Dynamic")
    	public function clearStyle(childElement:#if (js && html5 && !display) Element #else Dynamic #end):Void
    	{
    		#if (js && html5)
    		if (childElement != null && childElement.parentElement == element)
    		{
    			element.removeChild(childElement);
    		}
    		#end
    	}
    public function new() {
        throw new haxe.Exception("TODO openfl.display.DOMRenderer.new");
    }
}
