package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DisplayObjectContainer {

    public function __cleanup():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__cleanup");
    }
    public function __cleanupRemovedChildren():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__cleanupRemovedChildren");
    }
    public function __dispatchChildren():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__dispatchChildren");
    }
    @:noCompletion private function __enterFrame(deltaTime:Int):Void
    	{
    		for (child in __children)
    		{
    			child.__enterFrame(deltaTime);
    		}
    	}
    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__getBounds");
    }
    public function __getFilterBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__getFilterBounds");
    }
    public function __getRenderBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__getRenderBounds");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__hitTest");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__hitTestMask");
    }
    public function __readGraphicsData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__readGraphicsData");
    }
    public function __setStageReference():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__setStageReference");
    }
    public function __setWorldTransformInvalid():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__setWorldTransformInvalid");
    }
    public function stopAllMovieClips():Void
    	{
    		__stopAllMovieClips();
    	}
    public function __tabTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__tabTest");
    }
    public function __update():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.__update");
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
    public function resolve():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectContainer.resolve");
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
