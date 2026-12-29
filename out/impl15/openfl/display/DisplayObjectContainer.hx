package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DisplayObjectContainer {

    @:noCompletion private override function __cleanup():Void
    	{
    		super.__cleanup();

    		for (child in __children)
    		{
    			child.__cleanup();
    		}

    		__cleanupRemovedChildren();
    	}
    @:noCompletion private inline function __cleanupRemovedChildren():Void
    	{
    		for (orphan in __removedChildren)
    		{
    			if (orphan.stage == null)
    			{
    				orphan.__cleanup();
    			}
    		}

    		__removedChildren.length = 0;
    	}
    @:noCompletion private override function __dispatchChildren(event:Event):Void
    	{
    		if (__children != null)
    		{
    			for (child in __children)
    			{
    				event.target = child;

    				if (!child.__dispatchWithCapture(event))
    				{
    					break;
    				}

    				child.__dispatchChildren(event);
    			}
    		}
    	}
    @:noCompletion private function __enterFrame(deltaTime:Int):Void
    	{
    		for (child in __children)
    		{
    			child.__enterFrame(deltaTime);
    		}
    	}
    @:noCompletion private override function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		super.__getBounds(rect, matrix);

    		if (__children.length == 0) return;

    		var childWorldTransform = Matrix.__pool.get();

    		for (child in __children)
    		{
    			// unlike visual bounds, we cannot skip children with zero scale on
    			// just 1 axis. A child with scaleY == 0 may still have width that
    			// we cannot ignore.
    			if (child.__scaleX == 0 && child.__scaleY == 0) continue;

    			DisplayObject.__calculateAbsoluteTransform(child.__transform, matrix, childWorldTransform);

    			child.__getBounds(rect, childWorldTransform);
    		}

    		Matrix.__pool.release(childWorldTransform);
    	}
    @:noCompletion private override function __getFilterBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		super.__getFilterBounds(rect, matrix);
    		if (__scrollRect != null) return;

    		if (__children.length == 0) return;

    		var childWorldTransform = Matrix.__pool.get();

    		for (child in __children)
    		{
    			if (child.__scaleX == 0 || child.__scaleY == 0 || child.__isMask) continue;

    			DisplayObject.__calculateAbsoluteTransform(child.__transform, matrix, childWorldTransform);

    			var childRect = Rectangle.__pool.get();

    			child.__getFilterBounds(childRect, childWorldTransform);
    			rect.__expand(childRect.x, childRect.y, childRect.width, childRect.height);

    			Rectangle.__pool.release(childRect);
    		}

    		Matrix.__pool.release(childWorldTransform);
    	}
    @:noCompletion private override function __getRenderBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		if (__scrollRect != null)
    		{
    			super.__getRenderBounds(rect, matrix);
    			return;
    		}
    		else
    		{
    			super.__getBounds(rect, matrix);
    			if (__graphics != null) __graphics.__getRenderBounds(rect, matrix);
    		}

    		if (__children.length == 0) return;

    		var childWorldTransform = Matrix.__pool.get();

    		for (child in __children)
    		{
    			if (child.__scaleX == 0 || child.__scaleY == 0 || child.__isMask) continue;

    			DisplayObject.__calculateAbsoluteTransform(child.__transform, matrix, childWorldTransform);

    			child.__getRenderBounds(rect, childWorldTransform);
    		}

    		Matrix.__pool.release(childWorldTransform);
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (!hitObject.visible || __isMask || (interactiveOnly && !mouseEnabled && !mouseChildren)) return false;
    		if (mask != null && !mask.__hitTestMask(x, y)) return false;

    		if (__scrollRect != null)
    		{
    			var point = Point.__pool.get();
    			point.setTo(x, y);
    			__getRenderTransform().__transformInversePoint(point);

    			if (!__scrollRect.containsPoint(point))
    			{
    				Point.__pool.release(point);
    				return false;
    			}

    			Point.__pool.release(point);
    		}

    		var i = __children.length;
    		if (interactiveOnly)
    		{
    			if (stack == null || !mouseChildren)
    			{
    				while (--i >= 0)
    				{
    					if (__children[i].__hitTest(x, y, shapeFlag, null, true, cast __children[i]))
    					{
    						if (stack != null)
    						{
    							stack.push(hitObject);
    						}

    						return true;
    					}
    				}
    			}
    			else if (stack != null)
    			{
    				var length = stack.length;

    				var interactive = false;
    				var hitTest = false;

    				while (--i >= 0)
    				{
    					interactive = __children[i].__getInteractive(null);

    					if (interactive || (mouseEnabled && !hitTest))
    					{
    						if (__children[i].__hitTest(x, y, shapeFlag, stack, true, cast __children[i]))
    						{
    							hitTest = true;

    							if (interactive && stack.length > length)
    							{
    								break;
    							}
    						}
    					}
    				}

    				if (hitTest)
    				{
    					// if interactiveOnly, and the container's
    					// mouseEnabled is false, but mouseEnabled is true
    					// on something inside the container that was hit,
    					// then the container should be added to the stack
    					// because the event will bubble up to it.
    					// however, if the stack is empty at this point,
    					// mouseEnabled was false on all of the hit objects.
    					// since the container's mouseEnabled is also false,
    					// don't add it to the stack because nothing will
    					// bubble up to it.
    					if (!interactiveOnly || mouseEnabled || stack.length > 0)
    					{
    						stack.insert(length, hitObject);
    					}
    					return true;
    				}
    			}
    		}
    		else
    		{
    			var hitTest = false;

    			while (--i >= 0)
    			{
    				if (__children[i].__hitTest(x, y, shapeFlag, stack, false, cast __children[i]))
    				{
    					hitTest = true;
    					if (stack == null) break;
    				}
    			}

    			return hitTest;
    		}

    		return false;
    	}
    @:noCompletion private override function __hitTestMask(x:Float, y:Float):Bool
    	{
    		var i = __children.length;

    		while (--i >= 0)
    		{
    			if (__children[i].__hitTestMask(x, y))
    			{
    				return true;
    			}
    		}

    		return false;
    	}
    @:noCompletion private override function __readGraphicsData(graphicsData:Vector<IGraphicsData>, recurse:Bool):Void
    	{
    		super.__readGraphicsData(graphicsData, recurse);

    		if (recurse)
    		{
    			for (child in __children)
    			{
    				child.__readGraphicsData(graphicsData, recurse);
    			}
    		}
    	}
    @:noCompletion private override function __setStageReference(stage:Stage):Void
    	{
    		super.__setStageReference(stage);

    		if (__children != null)
    		{
    			for (child in __children)
    			{
    				child.__setStageReference(stage);
    			}
    		}
    	}
    @:noCompletion private override function __setWorldTransformInvalid():Void
    	{
    		if (!__worldTransformInvalid)
    		{
    			__worldTransformInvalid = true;

    			if (__children != null)
    			{
    				for (child in __children)
    				{
    					child.__setWorldTransformInvalid();
    				}
    			}
    		}
    	}
    public function stopAllMovieClips():Void
    	{
    		__stopAllMovieClips();
    	}
    @:noCompletion private override function __tabTest(stack:Array<InteractiveObject>):Void
    	{
    		super.__tabTest(stack);

    		if (!tabChildren) return;

    		var interactive = false;
    		var interactiveObject:InteractiveObject = null;

    		for (child in __children)
    		{
    			interactive = child.__getInteractive(null);

    			if (interactive)
    			{
    				interactiveObject = cast child;
    				interactiveObject.__tabTest(stack);
    			}
    		}
    	}
    @:noCompletion private override function __update(transformOnly:Bool, updateChildren:Bool):Void
    	{
    		super.__update(transformOnly, updateChildren);

    		if (updateChildren)
    		{
    			for (child in __children)
    			{
    				child.__update(transformOnly, true);
    			}
    		}
    	}
    public function addChild(child:DisplayObject):DisplayObject
    	{
    		return __addChildAt(child, __children.length);
    	}
    public function addChildAt(child:DisplayObject, index:Int):DisplayObject
    	{
    		return __addChildAt(child, index);
    	}
    public function areInaccessibleObjectsUnderPoint(point:Point):Bool
    	{
    		return false;
    	}
    public function contains(child:DisplayObject):Bool
    	{
    		while (child != this && child != null)
    		{
    			child = child.parent;
    		}

    		return child == this;
    	}
    public function getChildAt(index:Int):DisplayObject
    	{
    		if (index >= 0 && index < __children.length)
    		{
    			return __children[index];
    		}

    		return null;
    	}
    public function getChildByName(name:String):DisplayObject
    	{
    		for (child in __children)
    		{
    			if (child.name == name) return child;
    		}

    		return null;
    	}
    public function getChildIndex(child:DisplayObject):Int
    	{
    		for (i in 0...__children.length)
    		{
    			if (__children[i] == child) return i;
    		}

    		return -1;
    	}
    public function getObjectsUnderPoint(point:Point):Array<DisplayObject>
    	{
    		var stack = new Array<DisplayObject>();
    		__hitTest(point.x, point.y, false, stack, false, this);
    		stack.reverse();
    		return stack;
    	}
    private function get_numChildren():Int;
    	private function get_tabChildren():Bool;
    	private function get_textSnapshot():flash.text.TextSnapshot;
    	private function set_mouseChildren(value:Bool):Bool;
    	private function set_tabChildren(value:Bool):Bool;
    	#end
    }
    #else
    typedef DisplayObjectContainer = openfl.display.DisplayObjectContainer;
    #end
    private function get_tabChildren():Bool;
    	private function get_textSnapshot():flash.text.TextSnapshot;
    	private function set_mouseChildren(value:Bool):Bool;
    	private function set_tabChildren(value:Bool):Bool;
    	#end
    }
    #else
    typedef DisplayObjectContainer = openfl.display.DisplayObjectContainer;
    #end
    private function new();
    	public function addChild(child:DisplayObject):DisplayObject;
    	public function addChildAt(child:DisplayObject, index:Int):DisplayObject;
    	public function areInaccessibleObjectsUnderPoint(point:Point):Bool;
    	public function contains(child:DisplayObject):Bool;
    	public function getChildAt(index:Int):DisplayObject;
    	public function getChildByName(name:String):DisplayObject;
    	public function getChildIndex(child:DisplayObject):Int;
    	public function getObjectsUnderPoint(point:Point):Array<DisplayObject>;
    	public function removeChild(child:DisplayObject):DisplayObject;
    	public function removeChildAt(index:Int):DisplayObject;
    	@:require(flash11) public function removeChildren(beginIndex:Int = 0, endIndex:Int = 0x7FFFFFFF):Void;
    	public function setChildIndex(child:DisplayObject, index:Int):Void;
    	@:require(flash11_8) public function stopAllMovieClips():Void;
    	public function swapChildren(child1:DisplayObject, child2:DisplayObject):Void;
    	public function swapChildrenAt(index1:Int, index2:Int):Void;
    public function removeChild(child:DisplayObject):DisplayObject
    	{
    		return __removeChild(child);
    	}
    public function removeChildAt(index:Int):DisplayObject
    	{
    		return __removeChildAt(index);
    	}
    public function removeChildren(beginIndex:Int = 0, endIndex:Int = 0x7FFFFFFF):Void
    	{
    		if (endIndex == 0x7FFFFFFF)
    		{
    			endIndex = __children.length - 1;

    			if (endIndex < 0)
    			{
    				return;
    			}
    		}

    		if (beginIndex > __children.length - 1)
    		{
    			return;
    		}
    		else if (endIndex < beginIndex || beginIndex < 0 || endIndex > __children.length)
    		{
    			throw new RangeError("The supplied index is out of bounds.");
    		}

    		var numRemovals = endIndex - beginIndex;
    		while (numRemovals >= 0)
    		{
    			__removeChildAt(beginIndex);
    			numRemovals--;
    		}
    	}
    @:noCompletion private function resolve(fieldName:String):DisplayObject
    	{
    		if (__children == null) return null;

    		for (child in __children)
    		{
    			if (child.name == fieldName)
    			{
    				return child;
    			}
    		}

    		return null;
    	}
    public function setChildIndex(child:DisplayObject, index:Int):Void
    	{
    		if (index >= 0 && index <= __children.length && child.parent == this)
    		{
    			__children.remove(child);
    			__children.insert(index, child);
    		}
    	}
    private function set_tabChildren(value:Bool):Bool;
    	#end
    }
    #else
    typedef DisplayObjectContainer = openfl.display.DisplayObjectContainer;
    #end
    public function stopAllMovieClips():Void
    	{
    		__stopAllMovieClips();
    	}
    public function swapChildren(child1:DisplayObject, child2:DisplayObject):Void
    	{
    		if (child1.parent == this && child2.parent == this)
    		{
    			var index1 = __children.indexOf(child1);
    			var index2 = __children.indexOf(child2);

    			__children[index1] = child2;
    			__children[index2] = child1;

    			__setRenderDirty();
    		}
    	}
    public function swapChildrenAt(index1:Int, index2:Int):Void
    	{
    		var swap:DisplayObject = __children[index1];
    		__children[index1] = __children[index2];
    		__children[index2] = swap;
    		swap = null;
    		__setRenderDirty();
    	}
}
