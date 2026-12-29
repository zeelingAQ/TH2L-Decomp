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
    public function __cleanup():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__cleanup");
    }
    public function __dispatch():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__dispatch");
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
    public function __dispatchWithCapture():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__dispatchWithCapture");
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
    public function __getFilterBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getFilterBounds");
    }
    @:noCompletion private function __getInteractive(stack:Array<DisplayObject>):Bool
    	{
    		return false;
    	}
    public function __getLocalBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getLocalBounds");
    }
    public function __getRenderBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getRenderBounds");
    }
    @:noCompletion private function __getRenderTransform():Matrix
    	{
    		__getWorldTransform();
    		return __renderTransform;
    	}
    public function __getWorldTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getWorldTransform");
    }
    public function globalToLocal(pos:Point):Point
    	{
    		return __globalToLocal(pos, new Point());
    	}
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__hitTest");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__hitTestMask");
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
    public function __setStageReference():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setStageReference");
    }
    public function __setTransformDirty():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setTransformDirty");
    }
    @:noCompletion private function __setWorldTransformInvalid():Void
    	{
    		__worldTransformInvalid = true;
    	}
    @:noCompletion private function __stopAllMovieClips():Void {}
    public function __update():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__update");
    }
    public function __updateTransforms():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__updateTransforms");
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
