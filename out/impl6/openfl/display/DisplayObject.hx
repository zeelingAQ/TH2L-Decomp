package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DisplayObject {
    // ---- 字段（成员表实证，4 个）----
    public var height:Dynamic;
    public var name:Dynamic;
    public var width:Dynamic;
    public var mask:Dynamic;

    public function __calculateAbsoluteTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__calculateAbsoluteTransform");
    }
    public function __cleanup():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__cleanup");
    }
    public function __dispatch():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__dispatch");
    }
    public function __dispatchChildren():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__dispatchChildren");
    }
    public override function dispatchEvent(event:Event):Bool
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
    public function __enterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__enterFrame");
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
    public function __getCursor():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getCursor");
    }
    public function __getFilterBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getFilterBounds");
    }
    public function __getInteractive():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getInteractive");
    }
    public function __getLocalBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getLocalBounds");
    }
    public function __getRenderBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getRenderBounds");
    }
    public function __getRenderTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__getRenderTransform");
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
    public function __readGraphicsData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__readGraphicsData");
    }
    public function __setParentRenderDirty():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setParentRenderDirty");
    }
    public function __setRenderDirty():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setRenderDirty");
    }
    public function __setStageReference():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setStageReference");
    }
    public function __setTransformDirty():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setTransformDirty");
    }
    public function __setWorldTransformInvalid():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__setWorldTransformInvalid");
    }
    public function __stopAllMovieClips():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.__stopAllMovieClips");
    }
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
    public override function dispatchEvent(event:Event):Bool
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
    public function get_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_alpha");
    }
    public function get_blendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_blendMode");
    }
    public function get_cacheAsBitmap():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_cacheAsBitmap");
    }
    public function get_cacheAsBitmapMatrix():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_cacheAsBitmapMatrix");
    }
    public function get_filters():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_filters");
    }
    public function get_height():Dynamic {
        return height;
    }
    public function get_loaderInfo():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_loaderInfo");
    }
    public function get_mask():Dynamic {
        return mask;
    }
    public function get_mouseX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_mouseX");
    }
    public function get_mouseY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_mouseY");
    }
    public function get_name():Dynamic {
        return name;
    }
    public function get_root():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_root");
    }
    public function get_rotation():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_rotation");
    }
    public function get_scale9Grid():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_scale9Grid");
    }
    public function get_scaleX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_scaleX");
    }
    public function get_scaleY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_scaleY");
    }
    public function get_scrollRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_scrollRect");
    }
    public function get_shader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_shader");
    }
    public function get_transform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_transform");
    }
    public function get_visible():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_visible");
    }
    public function get_width():Dynamic {
        return width;
    }
    public function get_x():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_x");
    }
    public function get_y():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.get_y");
    }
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
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.new");
    }
    public function removeEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.removeEventListener");
    }
    public function set_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_alpha");
    }
    public function set_blendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_blendMode");
    }
    public function set_cacheAsBitmap():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_cacheAsBitmap");
    }
    public function set_cacheAsBitmapMatrix():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_cacheAsBitmapMatrix");
    }
    public function set_filters():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_filters");
    }
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    public function set_mask(v:Dynamic):Dynamic {
        return mask = v;
    }
    public function set_name(v:Dynamic):Dynamic {
        return name = v;
    }
    public function set_rotation():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_rotation");
    }
    public function set_scale9Grid():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_scale9Grid");
    }
    public function set_scaleX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_scaleX");
    }
    public function set_scaleY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_scaleY");
    }
    public function set_scrollRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_scrollRect");
    }
    public function set_shader():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_shader");
    }
    public function set_transform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_transform");
    }
    public function set_visible():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_visible");
    }
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
    public function set_x():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_x");
    }
    public function set_y():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObject.set_y");
    }
}
