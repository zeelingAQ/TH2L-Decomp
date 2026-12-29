package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DisplayObject {
    // ---- 字段（成员表实证，4 个）----
    public var height:Dynamic;
    public var name:Dynamic;
    public var width:Dynamic;
    public var mask:Dynamic;

    @:noCompletion private static inline function __calculateAbsoluteTransform(local:Matrix, parentTransform:Matrix, target:Matrix):Void
    	{
    		target.a = local.a * parentTransform.a + local.b * parentTransform.c;
    		target.b = local.a * parentTransform.b + local.b * parentTransform.d;
    		target.c = local.c * parentTransform.a + local.d * parentTransform.c;
    		target.d = local.c * parentTransform.b + local.d * parentTransform.d;
    		target.tx = local.tx * parentTransform.a + local.ty * parentTransform.c + parentTransform.tx;
    		target.ty = local.tx * parentTransform.b + local.ty * parentTransform.d + parentTransform.ty;
    	}
    @:noCompletion private function __cleanup():Void
    	{
    		__cairo = null;

    		#if (js && html5)
    		if (__canvas != null)
    		{
    			__canvas.width = 0;
    			__canvas.height = 0;
    			__canvas = null;
    		}

    		if (__context != null)
    		{
    			__context.clearRect(0, 0, 0, 0);
    			__context = null;
    		}
    		#end

    		if (__graphics != null)
    		{
    			__graphics.__cleanup();
    		}

    		if (__cacheBitmap != null)
    		{
    			__cacheBitmap.__cleanup();
    			__cacheBitmap = null;
    		}

    		if (__cacheBitmapData != null)
    		{
    			__cacheBitmapData.dispose();
    			__cacheBitmapData = null;
    		}

    		if (__cacheBitmapData2 != null)
    		{
    			__cacheBitmapData2.dispose();
    			__cacheBitmapData2 = null;
    		}

    		if (__cacheBitmapData3 != null)
    		{
    			__cacheBitmapData3.dispose();
    			__cacheBitmapData3 = null;
    		}
    	}
    @:noCompletion private function __dispatch(event:Event):Bool
    	{
    		if (__eventMap != null && hasEventListener(event.type))
    		{
    			return super.__dispatchEvent(event);
    		}

    		return true;
    	}
    @:noCompletion private function __dispatchChildren(event:Event):Void {}
    public function dispatchEvent(event:Event):Bool
    	{
    		if (event.__dispatching)
    		{
    			// if the event is already dispatching, it may still need to be
    			// passed to more of the original listeners. to redispatch without
    			// affecting the state of the event object that is passed those
    			// remaining original listeners, we need to create a clone that has
    			// its own distinct state.
    			event = event.__cloneToRedispatch();
    		}
    		event.__dispatching = true;

    		if ((event is MouseEvent))
    		{
    			var mouseEvent:MouseEvent = cast event;
    			mouseEvent.stageX = __getRenderTransform().__transformX(mouseEvent.localX, mouseEvent.localY);
    			mouseEvent.stageY = __getRenderTransform().__transformY(mouseEvent.localX, mouseEvent.localY);
    		}
    		else if ((event is TouchEvent))
    		{
    			var touchEvent:TouchEvent = cast event;
    			touchEvent.stageX = __getRenderTransform().__transformX(touchEvent.localX, touchEvent.localY);
    			touchEvent.stageY = __getRenderTransform().__transformY(touchEvent.localX, touchEvent.localY);
    		}

    		event.target = this;

    		var result = __dispatchWithCapture(event);
    		event.__dispatching = false;
    		return result;
    	}
    @:noCompletion private function __dispatchWithCapture(event:Event):Bool
    	{
    		if (event.target == null)
    		{
    			event.target = this;
    		}

    		var capturingResult = true;
    		if (parent != null)
    		{
    			// The event may have been stopped earlier, when it was dispatched to another object or before.
    			// Only a listener that stops it now, while capturing, keeps it from the target.
    			var wasCanceled = event.__isCanceled;
    			event.__isCanceled = false;

    			event.eventPhase = CAPTURING_PHASE;

    			if (parent == stage)
    			{
    				capturingResult = parent.__dispatch(event);
    			}
    			else
    			{
    				var stack = __tempStack.get();
    				var parent = parent;
    				var i = 0;

    				while (parent != null)
    				{
    					stack[i] = parent;
    					parent = parent.parent;
    					i++;
    				}

    				for (j in 0...i)
    				{
    					capturingResult = stack[i - j - 1].__dispatch(event) && capturingResult;
    				}

    				__tempStack.release(stack);
    			}

    			if (event.__isCanceled)
    			{
    				return capturingResult;
    			}

    			event.__isCanceled = wasCanceled;
    		}

    		event.eventPhase = AT_TARGET;

    		var atTargetResult = __dispatchEvent(event);

    		return capturingResult && atTargetResult;
    	}
    @:noCompletion private function __enterFrame(deltaTime:Int):Void {}
    public function getBounds(targetCoordinateSpace:DisplayObject):Rectangle
    	{
    		var matrix = Matrix.__pool.get();

    		if (targetCoordinateSpace != null && targetCoordinateSpace != this)
    		{
    			matrix.copyFrom(__getWorldTransform());

    			var targetMatrix = Matrix.__pool.get();

    			targetMatrix.copyFrom(targetCoordinateSpace.__getWorldTransform());
    			targetMatrix.invert();

    			matrix.concat(targetMatrix);

    			Matrix.__pool.release(targetMatrix);
    		}
    		else
    		{
    			matrix.identity();
    		}

    		var bounds = new Rectangle();
    		__getBounds(bounds, matrix);

    		Matrix.__pool.release(matrix);

    		return bounds;
    	}
    @:noCompletion private function __getCursor():MouseCursor
    	{
    		return null;
    	}
    @:noCompletion private function __getFilterBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		__getRenderBounds(rect, matrix);

    		if (__filters != null)
    		{
    			var extension = Rectangle.__pool.get();

    			for (filter in __filters)
    			{
    				extension.__expand(-filter.__leftExtension,
    					-filter.__topExtension, filter.__leftExtension
    					+ filter.__rightExtension,
    					filter.__topExtension
    					+ filter.__bottomExtension);
    			}

    			rect.width += extension.width;
    			rect.height += extension.height;
    			rect.x += extension.x;
    			rect.y += extension.y;

    			Rectangle.__pool.release(extension);
    		}
    	}
    @:noCompletion private function __getInteractive(stack:Array<DisplayObject>):Bool
    	{
    		return false;
    	}
    @:noCompletion private function __getLocalBounds(rect:Rectangle):Void
    	{
    		// var cacheX = __transform.tx;
    		// var cacheY = __transform.ty;
    		// __transform.tx = __transform.ty = 0;

    		__getBounds(rect, __transform);

    		// __transform.tx = cacheX;
    		// __transform.ty = cacheY;

    		rect.x -= __transform.tx;
    		rect.y -= __transform.ty;
    	}
    @:noCompletion private function __getRenderBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		if (__scrollRect == null)
    		{
    			__getBounds(rect, matrix);
    			// what is drawn: a stroke reaches past the bounds Flash reports
    			if (__graphics != null) __graphics.__getRenderBounds(rect, matrix);
    		}
    		else
    		{
    			// TODO: Should we have smaller bounds if scrollRect is larger than content?

    			var r = Rectangle.__pool.get();
    			r.copyFrom(__scrollRect);
    			r.__transform(r, matrix);
    			rect.__expand(r.x, r.y, r.width, r.height);
    			Rectangle.__pool.release(r);
    		}
    	}
    @:noCompletion private function __getRenderTransform():Matrix
    	{
    		__getWorldTransform();
    		return __renderTransform;
    	}
    @:noCompletion private function __getWorldTransform():Matrix
    	{
    		var transformDirty = __transformDirty || __worldTransformInvalid;

    		if (transformDirty)
    		{
    			var list:Array<DisplayObject> = [];
    			var current = this;

    			if (parent == null)
    			{
    				__update(true, false);
    			}
    			else
    			{
    				while (current != stage)
    				{
    					list.push(current);
    					current = current.parent;

    					if (current == null) break;
    				}
    			}

    			var i = list.length;
    			while (--i >= 0)
    			{
    				current = list[i];
    				current.__update(true, false);
    			}
    		}

    		return __worldTransform;
    	}
    public function globalToLocal(pos:Point):Point
    	{
    		return __globalToLocal(pos, new Point());
    	}
    @:noCompletion private function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool, hitObject:DisplayObject):Bool
    	{
    		if (__graphics != null)
    		{
    			if (!hitObject.__visible || __isMask) return false;
    			if (mask != null && !mask.__hitTestMask(x, y)) return false;

    			if (__graphics.__hitTest(x, y, shapeFlag, __getRenderTransform()))
    			{
    				if (stack != null && !interactiveOnly)
    				{
    					stack.push(hitObject);
    				}

    				return true;
    			}
    		}

    		return false;
    	}
    @:noCompletion private function __hitTestMask(x:Float, y:Float):Bool
    	{
    		if (__graphics != null)
    		{
    			if (__graphics.__hitTest(x, y, true, __getRenderTransform()))
    			{
    				return true;
    			}
    		}

    		return false;
    	}
    @:noCompletion private function __readGraphicsData(graphicsData:Vector<IGraphicsData>, recurse:Bool):Void
    	{
    		if (__graphics != null)
    		{
    			__graphics.__readGraphicsData(graphicsData);
    		}
    	}
    @:noCompletion private function __setParentRenderDirty():Void
    	{
    		var renderParent = __renderParent != null ? __renderParent : parent;
    		if (renderParent != null && !renderParent.__renderDirty)
    		{
    			renderParent.__renderDirty = true;
    			renderParent.__setParentRenderDirty();
    		}
    	}
    @:noCompletion private inline function __setRenderDirty():Void
    	{
    		if (!__renderDirty)
    		{
    			__renderDirty = true;
    			__setParentRenderDirty();
    		}
    		#if (openfl_enable_experimental_update_queue && !dom)
    		__setUpdateQueueFlag();
    		#end
    	}
    @:noCompletion private function __setStageReference(stage:Stage):Void
    	{
    		this.stage = stage;

    		if (stage != null)
    		{
    			if (Lib.current == this && parent == stage)
    			{
    				__root = this;
    			}
    			else if (parent != null)
    			{
    				__root = parent.__root;
    			}
    			else if (__renderParent != null)
    			{
    				__root = __renderParent.__root;
    			}
    			else
    			{
    				__root = null;
    			}
    		}
    		else
    		{
    			__root = null;
    		}
    	}
    @:noCompletion private function __setTransformDirty():Void
    	{
    		if (!__transformDirty)
    		{
    			__transformDirty = true;

    			__setWorldTransformInvalid();
    			__setParentRenderDirty();
    		}
    		#if (openfl_enable_experimental_update_queue && !dom)
    		__setUpdateQueueFlag();
    		#end
    	}
    @:noCompletion private function __setWorldTransformInvalid():Void
    	{
    		__worldTransformInvalid = true;
    	}
    @:noCompletion private function __stopAllMovieClips():Void {}
    @:noCompletion private function __update(transformOnly:Bool, updateChildren:Bool):Void
    	{
    		var renderParent = __renderParent != null ? __renderParent : parent;
    		if (__isMask && renderParent == null) renderParent = __maskTarget;
    		__renderable = (__visible && __scaleX != 0 && __scaleY != 0 && !__isMask && (renderParent == null || !renderParent.__isMask));
    		__updateTransforms();

    		#if (openfl_enable_experimental_update_queue && !dom)
    		transformOnly = false;
    		#end

    		// if (updateChildren && __transformDirty) {

    		__transformDirty = false;

    		// }

    		__worldTransformInvalid = false;

    		if (!transformOnly)
    		{
    			if (__supportDOM)
    			{
    				__renderTransformChanged = !__renderTransform.equals(__renderTransformCache);

    				if (__renderTransformCache == null)
    				{
    					__renderTransformCache = __renderTransform.clone();
    				}
    				else
    				{
    					__renderTransformCache.copyFrom(__renderTransform);
    				}
    			}

    			if (renderParent != null)
    			{
    				if (__supportDOM)
    				{
    					var worldVisible = (renderParent.__worldVisible && __visible);
    					__worldVisibleChanged = (__worldVisible != worldVisible);
    					__worldVisible = worldVisible;
    				}
    				var worldAlpha = alpha * renderParent.__worldAlpha;
    				__worldAlphaChanged = (__worldAlpha != worldAlpha);
    				__worldAlpha = worldAlpha;

    				if (__objectTransform != null)
    				{
    					__worldColorTransform.__copyFrom(__objectTransform.__colorTransform);
    					__worldColorTransform.__combine(renderParent.__worldColorTransform);
    				}
    				else
    				{
    					__worldColorTransform.__copyFrom(renderParent.__worldColorTransform);
    				}

    				if (__blendMode == null || __blendMode == NORMAL)
    				{
    					// TODO: Handle multiple blend modes better
    					__worldBlendMode = renderParent.__worldBlendMode;
    				}
    				else
    				{
    					__worldBlendMode = __blendMode;
    				}

    				if (__shader == null)
    				{
    					__worldShader = renderParent.__shader;
    				}
    				else
    				{
    					__worldShader = __shader;
    				}

    				if (__scale9Grid == null)
    				{
    					__worldScale9Grid = renderParent.__scale9Grid;
    				}
    				else
    				{
    					__worldScale9Grid = __scale9Grid;
    				}
    			}
    			else
    			{
    				__worldAlpha = alpha;

    				if (__supportDOM)
    				{
    					__worldVisibleChanged = (__worldVisible != __visible);
    					__worldVisible = __visible;
    				}
    				__worldAlphaChanged = (__worldAlpha != alpha);

    				if (__objectTransform != null)
    				{
    					__worldColorTransform.__copyFrom(__objectTransform.__colorTransform);
    				}
    				else
    				{
    					__worldColorTransform.__identity();
    				}

    				__worldBlendMode = __blendMode;
    				__worldShader = __shader;
    				__worldScale9Grid = __scale9Grid;
    			}

    			// if (updateChildren && __renderDirty) {

    			// __renderDirty = false;

    			// }
    		}

    		if (updateChildren && mask != null)
    		{
    			mask.__update(transformOnly, true);
    		}
    	}
    @:noCompletion private function __updateTransforms(overrideTransform:Matrix = null):Void
    	{
    		var overrided = overrideTransform != null;
    		var local = overrided ? overrideTransform : __transform;

    		if (__worldTransform == null)
    		{
    			__worldTransform = new Matrix();
    		}

    		if (__renderTransform == null)
    		{
    			__renderTransform = new Matrix();
    		}

    		var renderParent = __renderParent != null ? __renderParent : parent;

    		if (!overrided && parent != null)
    		{
    			__calculateAbsoluteTransform(local, parent.__worldTransform, __worldTransform);
    		}
    		else
    		{
    			__worldTransform.copyFrom(local);
    		}

    		if (!overrided && renderParent != null)
    		{
    			__calculateAbsoluteTransform(local, renderParent.__renderTransform, __renderTransform);
    		}
    		else
    		{
    			__renderTransform.copyFrom(local);
    		}

    		if (__scrollRect != null)
    		{
    			__renderTransform.__translateTransformed(-__scrollRect.x, -__scrollRect.y);
    		}
    	}
    public function addEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.addEventListener");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.boot");
    }
    public function dispatchEvent(event:Event):Bool
    	{
    		if (event.__dispatching)
    		{
    			// if the event is already dispatching, it may still need to be
    			// passed to more of the original listeners. to redispatch without
    			// affecting the state of the event object that is passed those
    			// remaining original listeners, we need to create a clone that has
    			// its own distinct state.
    			event = event.__cloneToRedispatch();
    		}
    		event.__dispatching = true;

    		if ((event is MouseEvent))
    		{
    			var mouseEvent:MouseEvent = cast event;
    			mouseEvent.stageX = __getRenderTransform().__transformX(mouseEvent.localX, mouseEvent.localY);
    			mouseEvent.stageY = __getRenderTransform().__transformY(mouseEvent.localX, mouseEvent.localY);
    		}
    		else if ((event is TouchEvent))
    		{
    			var touchEvent:TouchEvent = cast event;
    			touchEvent.stageX = __getRenderTransform().__transformX(touchEvent.localX, touchEvent.localY);
    			touchEvent.stageY = __getRenderTransform().__transformY(touchEvent.localX, touchEvent.localY);
    		}

    		event.target = this;

    		var result = __dispatchWithCapture(event);
    		event.__dispatching = false;
    		return result;
    	}
    public function getBounds(targetCoordinateSpace:DisplayObject):Rectangle
    	{
    		var matrix = Matrix.__pool.get();

    		if (targetCoordinateSpace != null && targetCoordinateSpace != this)
    		{
    			matrix.copyFrom(__getWorldTransform());

    			var targetMatrix = Matrix.__pool.get();

    			targetMatrix.copyFrom(targetCoordinateSpace.__getWorldTransform());
    			targetMatrix.invert();

    			matrix.concat(targetMatrix);

    			Matrix.__pool.release(targetMatrix);
    		}
    		else
    		{
    			matrix.identity();
    		}

    		var bounds = new Rectangle();
    		__getBounds(bounds, matrix);

    		Matrix.__pool.release(matrix);

    		return bounds;
    	}
    public function getRect(targetCoordinateSpace:DisplayObject):Rectangle
    	{
    		// should not account for stroke widths, but is that possible?
    		return getBounds(targetCoordinateSpace);
    	}
    private function get_alpha():Float;
    	private function get_blendMode():BlendMode;
    	private function get_cacheAsBitmap():Bool;
    	private function get_filters():Array<BitmapFilter>;
    	private function get_height():Float;
    	private function get_loaderInfo():LoaderInfo;
    	private function get_mask():DisplayObject;
    	private function get_metaData():Dynamic;
    	private function get_mouseX():Float;
    	private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_blendMode():BlendMode;
    	private function get_cacheAsBitmap():Bool;
    	private function get_filters():Array<BitmapFilter>;
    	private function get_height():Float;
    	private function get_loaderInfo():LoaderInfo;
    	private function get_mask():DisplayObject;
    	private function get_metaData():Dynamic;
    	private function get_mouseX():Float;
    	private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_cacheAsBitmap():Bool;
    	private function get_filters():Array<BitmapFilter>;
    	private function get_height():Float;
    	private function get_loaderInfo():LoaderInfo;
    	private function get_mask():DisplayObject;
    	private function get_metaData():Dynamic;
    	private function get_mouseX():Float;
    	private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_filters():Array<BitmapFilter>;
    	private function get_height():Float;
    	private function get_loaderInfo():LoaderInfo;
    	private function get_mask():DisplayObject;
    	private function get_metaData():Dynamic;
    	private function get_mouseX():Float;
    	private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function get_height():Dynamic {
        return height;
    }
    private function get_loaderInfo():LoaderInfo;
    	private function get_mask():DisplayObject;
    	private function get_metaData():Dynamic;
    	private function get_mouseX():Float;
    	private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function get_mask():Dynamic {
        return mask;
    }
    private function get_mouseX():Float;
    	private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_mouseY():Float;
    	private function get_name():String;
    	private function get_opaqueBackground():Null<UInt>;
    	private function get_parent():DisplayObjectContainer;
    	private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function get_name():Dynamic {
        return name;
    }
    private function get_root():DisplayObject;
    	private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_rotation():Float;
    	private function get_rotationX():Float;
    	private function get_rotationY():Float;
    	private function get_rotationZ():Float;
    	private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_scale9Grid():Rectangle;
    	private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_scaleX():Float;
    	private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_scaleY():Float;
    	private function get_scaleZ():Float;
    	private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_scrollRect():Rectangle;
    	private function get_stage():Stage;
    	private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    @:noCompletion private function get_shader():Shader
    	{
    		return __shader;
    	}
    private function get_transform():Transform;
    	private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_visible():Bool;
    	private function get_width():Float;
    	private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function get_width():Dynamic {
        return width;
    }
    private function get_x():Float;
    	private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function get_y():Float;
    	private function get_z():Float;
    	#if air
    	private function get_cacheAsBitmapMatrix():Matrix;
    	#end
    	private function set_accessibilityProperties(value:flash.accessibility.AccessibilityProperties):flash.accessibility.AccessibilityProperties;
    	private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function globalToLocal(pos:Point):Point
    	{
    		return __globalToLocal(pos, new Point());
    	}
    public function hitTestObject(obj:DisplayObject):Bool
    	{
    		if (obj != null && obj.parent != null && parent != null)
    		{
    			var currentBounds = getBounds(this);
    			var targetBounds = obj.getBounds(this);

    			return currentBounds.intersects(targetBounds);
    		}

    		return false;
    	}
    public function hitTestPoint(x:Float, y:Float, shapeFlag:Bool = false):Bool
    	{
    		if (stage != null)
    		{
    			return __hitTest(x, y, shapeFlag, null, false, this);
    		}
    		else
    		{
    			return false;
    		}
    	}
    public function invalidate():Void
    	{
    		__setRenderDirty();
    	}
    public function localToGlobal(point:Point):Point
    	{
    		return __getRenderTransform().transformPoint(point);
    	}
    public function new() {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.new");
    }
    public function removeEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.removeEventListener");
    }
    private function set_alpha(value:Float):Float;
    	private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_blendMode(value:BlendMode):BlendMode;
    	private function set_blendShader(value:Shader):Shader;
    	private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_cacheAsBitmap(value:Bool):Bool;
    	private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_filters(value:Array<BitmapFilter>):Array<BitmapFilter>;
    	private function set_height(value:Float):Float;
    	private function set_mask(value:DisplayObject):DisplayObject;
    	private function set_metaData(value:Dynamic):Dynamic;
    	private function set_name(value:String):String;
    	private function set_opaqueBackground(value:Null<UInt>):Null<UInt>;
    	private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    public function set_mask(v:Dynamic):Dynamic {
        return mask = v;
    }
    public function set_name(v:Dynamic):Dynamic {
        return name = v;
    }
    private function set_rotation(value:Float):Float;
    	private function set_rotationX(value:Float):Float;
    	private function set_rotationY(value:Float):Float;
    	private function set_rotationZ(value:Float):Float;
    	private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_scale9Grid(value:Rectangle):Rectangle;
    	private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_scaleX(value:Float):Float;
    	private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_scaleY(value:Float):Float;
    	private function set_scaleZ(value:Float):Float;
    	private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_scrollRect(value:Rectangle):Rectangle;
    	private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    @:noCompletion private function set_shader(value:Shader):Shader
    	{
    		__shader = value;
    		__setRenderDirty();
    		return value;
    	}
    private function set_transform(value:Transform):Transform;
    	private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_visible(value:Bool):Bool;
    	private function set_width(value:Float):Float;
    	private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
    private function set_x(value:Float):Float;
    	private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
    private function set_y(value:Float):Float;
    	private function set_z(value:Float):Float;
    	#if air
    	private function set_cacheAsBitmapMatrix(value:Matrix):Matrix;
    	#end
    	#end
    }
    #else
    typedef DisplayObject = openfl.display.DisplayObject;
    #end
}
