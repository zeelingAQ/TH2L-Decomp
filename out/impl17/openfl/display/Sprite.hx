package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Sprite {

    @:noCompletion private function __bind(library:AssetLibrary, className:String):Void
    	{
    		if (__worldTransform == null) // super() has not been called
    		{
    			__pendingBindLibrary = library;
    			__pendingBindClassName = className;
    		}
    		else if (library == null || className == null || !library.bind(className, this))
    		{
    			Log.error("Cannot bind class name \"" + className + "\"");
    		}
    	}
    @:noCompletion private function __getCursor():MouseCursor
    	{
    		return (__buttonMode && useHandCursor) ? BUTTON : null;
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (interactiveOnly && !mouseEnabled && !mouseChildren) return false;
    		if (!hitObject.visible || __isMask) return __hitTestHitArea(x, y, shapeFlag, stack, interactiveOnly, hitObject);
    		if (mask != null && !mask.__hitTestMask(x, y)) return __hitTestHitArea(x, y, shapeFlag, stack, interactiveOnly, hitObject);

    		if (__scrollRect != null)
    		{
    			var point = Point.__pool.get();
    			point.setTo(x, y);
    			__getRenderTransform().__transformInversePoint(point);

    			if (!__scrollRect.containsPoint(point))
    			{
    				Point.__pool.release(point);
    				return __hitTestHitArea(x, y, shapeFlag, stack, true, hitObject);
    			}

    			Point.__pool.release(point);
    		}

    		if (super.__hitTest(x, y, shapeFlag, stack, interactiveOnly, hitObject))
    		{
    			return (stack == null || interactiveOnly);
    		}
    		else if (hitArea == null && __graphics != null && __graphics.__hitTest(x, y, shapeFlag, __getRenderTransform()))
    		{
    			if (stack != null && (!interactiveOnly || mouseEnabled))
    			{
    				stack.push(hitObject);
    			}

    			return true;
    		}

    		return __hitTestHitArea(x, y, shapeFlag, stack, interactiveOnly, hitObject);
    	}
    @:noCompletion private function __hitTestHitArea(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (hitArea != null)
    		{
    			if (!hitArea.mouseEnabled)
    			{
    				hitArea.mouseEnabled = true;
    				var hitTest = hitArea.__hitTest(x, y, shapeFlag, null, true, hitObject);
    				hitArea.mouseEnabled = false;

    				if (stack != null && hitTest)
    				{
    					stack[stack.length] = hitObject;
    				}

    				return hitTest;
    			}
    		}

    		return false;
    	}
    @:noCompletion private override function __hitTestMask(x:Float, y:Float):Bool
    	{
    		if (super.__hitTestMask(x, y))
    		{
    			return true;
    		}
    		else if (__graphics != null && __graphics.__hitTest(x, y, true, __getRenderTransform()))
    		{
    			return true;
    		}

    		return false;
    	}
    public static function fromTimeline(timeline:Timeline):Sprite
    	{
    		var sprite = new Sprite();
    		timeline.initializeSprite(sprite);
    		return sprite;
    	}
    private function get_buttonMode():Bool;
    	private function get_dropTarget():DisplayObject;
    	private function get_graphics():Graphics;
    	private function get_hitArea():Sprite;
    	private function get_soundTransform():SoundTransform;
    	private function get_useHandCursor():Bool;
    	private function set_buttonMode(value:Bool):Bool;
    	private function set_hitArea(value:Sprite):Sprite;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }
    #else
    typedef Sprite = openfl.display.Sprite;
    #end
    private function get_graphics():Graphics;
    	private function get_hitArea():Sprite;
    	private function get_soundTransform():SoundTransform;
    	private function get_useHandCursor():Bool;
    	private function set_buttonMode(value:Bool):Bool;
    	private function set_hitArea(value:Sprite):Sprite;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }
    #else
    typedef Sprite = openfl.display.Sprite;
    #end
    @:noCompletion private function get_tabEnabled():Bool
    	{
    		return (__tabEnabled == null ? __buttonMode : __tabEnabled);
    	}
    public function new()
    	{
    		super();

    		__drawableType = SPRITE;
    		__buttonMode = false;
    		useHandCursor = true;

    		if (__pendingBindLibrary != null)
    		{
    			var library = __pendingBindLibrary;
    			var className = __pendingBindClassName;
    			__pendingBindLibrary = null;
    			__pendingBindClassName = null;
    			library.bind(className, this);
    		}
    		else if (__constructor != null)
    		{
    			var method = __constructor;
    			__constructor = null;
    			method(this);
    		}
    	}
    private function set_buttonMode(value:Bool):Bool;
    	private function set_hitArea(value:Sprite):Sprite;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }
    #else
    typedef Sprite = openfl.display.Sprite;
    #end
    public function startDrag(lockCenter:Bool = false, bounds:Rectangle = null):Void
    	{
    		if (stage != null)
    		{
    			stage.__startDrag(this, lockCenter, bounds);
    		}
    	}
    public function stopDrag():Void
    	{
    		if (stage != null)
    		{
    			stage.__stopDrag(this);
    		}
    	}
}
