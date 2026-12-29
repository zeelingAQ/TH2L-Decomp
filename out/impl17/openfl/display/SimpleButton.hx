package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SimpleButton {

    @:noCompletion private override function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		super.__getBounds(rect, matrix);

    		var childWorldTransform = Matrix.__pool.get();

    		DisplayObject.__calculateAbsoluteTransform(__currentState.__transform, matrix, childWorldTransform);

    		__currentState.__getBounds(rect, childWorldTransform);

    		Matrix.__pool.release(childWorldTransform);
    	}
    @:noCompletion private function __getCursor():MouseCursor
    	{
    		return (useHandCursor && !__ignoreEvent && enabled) ? BUTTON : null;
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
    		}

    		var childWorldTransform = Matrix.__pool.get();

    		DisplayObject.__calculateAbsoluteTransform(__currentState.__transform, matrix, childWorldTransform);

    		__currentState.__getRenderBounds(rect, childWorldTransform);

    		Matrix.__pool.release(childWorldTransform);
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		var hitTest = false;

    		if (hitTestState != null)
    		{
    			if (hitTestState.__hitTest(x, y, shapeFlag, stack, interactiveOnly, hitObject))
    			{
    				if (stack != null)
    				{
    					if (stack.length == 0)
    					{
    						stack[0] = hitObject;
    					}
    					else
    					{
    						stack[stack.length - 1] = hitObject;
    					}
    				}

    				hitTest = (!interactiveOnly || mouseEnabled);
    			}
    		}
    		else if (__currentState != null)
    		{
    			if (!hitObject.visible || __isMask || (interactiveOnly && !mouseEnabled) || (mask != null && !mask.__hitTestMask(x, y)))
    			{
    				hitTest = false;
    			}
    			else if (__currentState.__hitTest(x, y, shapeFlag, stack, interactiveOnly, hitObject))
    			{
    				hitTest = interactiveOnly;
    			}
    		}

    		// TODO: Better fix?
    		// (this is caused by the "hitObject" logic in hit testing)

    		if (stack != null)
    		{
    			while (stack.length > 1 && stack[stack.length - 1] == stack[stack.length - 2])
    			{
    				stack.pop();
    			}
    		}

    		return hitTest;
    	}
    @:noCompletion private override function __hitTestMask(x:Float, y:Float):Bool
    	{
    		var hitTest = false;

    		if (__currentState.__hitTestMask(x, y))
    		{
    			hitTest = true;
    		}

    		return hitTest;
    	}
    @:noCompletion private override function __setStageReference(stage:Stage):Void
    	{
    		super.__setStageReference(stage);

    		if (__currentState != null)
    		{
    			__currentState.__setStageReference(stage);
    		}

    		if (hitTestState != null && hitTestState != __currentState)
    		{
    			hitTestState.__setStageReference(stage);
    		}
    	}
    @:noCompletion private override function __setTransformDirty():Void
    	{
    		super.__setTransformDirty();

    		if (__currentState != null)
    		{
    			__currentState.__setTransformDirty();
    		}

    		if (hitTestState != null && hitTestState != __currentState)
    		{
    			hitTestState.__setTransformDirty();
    		}
    	}
    @:noCompletion private function __this_onMouseDown(event:MouseEvent):Void
    	{
    		if (enabled)
    		{
    			__currentState = downState;
    		}
    	}
    @:noCompletion private function __this_onMouseOut(event:MouseEvent):Void
    	{
    		__ignoreEvent = false;

    		if (upState != __currentState)
    		{
    			__currentState = upState;
    		}
    	}
    @:noCompletion private function __this_onMouseOver(event:MouseEvent):Void
    	{
    		if (event.buttonDown)
    		{
    			__ignoreEvent = true;
    		}

    		if (overState != __currentState && overState != null && !__ignoreEvent && enabled)
    		{
    			__currentState = overState;
    		}
    	}
    @:noCompletion private function __this_onMouseUp(event:MouseEvent):Void
    	{
    		__ignoreEvent = false;

    		if (enabled && overState != null)
    		{
    			__currentState = overState;
    		}
    		else
    		{
    			__currentState = upState;
    		}
    	}
    @:noCompletion private override function __update(transformOnly:Bool, updateChildren:Bool):Void
    	{
    		super.__update(transformOnly, updateChildren);

    		if (updateChildren)
    		{
    			if (__currentState != null)
    			{
    				__currentState.__update(transformOnly, true);
    			}

    			if (hitTestState != null && hitTestState != __currentState)
    			{
    				hitTestState.__update(transformOnly, true);
    			}
    		}
    	}
    @:noCompletion private override function __updateTransforms(overrideTransform:Matrix = null):Void
    	{
    		super.__updateTransforms(overrideTransform);

    		if (__currentState != null)
    		{
    			__currentState.__updateTransforms();
    		}

    		if (hitTestState != null && hitTestState != __currentState)
    		{
    			hitTestState.__updateTransforms();
    		}
    	}
    private function get_downState():DisplayObject;
    	private function get_enabled():Bool;
    	private function get_hitTestState():DisplayObject;
    	private function get_overState():DisplayObject;
    	private function get_soundTransform():SoundTransform;
    	private function get_trackAsMenu():Bool;
    	private function get_upState():DisplayObject;
    	private function get_useHandCursor():Bool;
    	private function set_downState(value:DisplayObject):DisplayObject;
    	private function set_enabled(value:Bool):Bool;
    	private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function get_hitTestState():DisplayObject;
    	private function get_overState():DisplayObject;
    	private function get_soundTransform():SoundTransform;
    	private function get_trackAsMenu():Bool;
    	private function get_upState():DisplayObject;
    	private function get_useHandCursor():Bool;
    	private function set_downState(value:DisplayObject):DisplayObject;
    	private function set_enabled(value:Bool):Bool;
    	private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function get_overState():DisplayObject;
    	private function get_soundTransform():SoundTransform;
    	private function get_trackAsMenu():Bool;
    	private function get_upState():DisplayObject;
    	private function get_useHandCursor():Bool;
    	private function set_downState(value:DisplayObject):DisplayObject;
    	private function set_enabled(value:Bool):Bool;
    	private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function get_soundTransform():SoundTransform;
    	private function get_trackAsMenu():Bool;
    	private function get_upState():DisplayObject;
    	private function get_useHandCursor():Bool;
    	private function set_downState(value:DisplayObject):DisplayObject;
    	private function set_enabled(value:Bool):Bool;
    	private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function get_upState():DisplayObject;
    	private function get_useHandCursor():Bool;
    	private function set_downState(value:DisplayObject):DisplayObject;
    	private function set_enabled(value:Bool):Bool;
    	private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    public function new(upState:DisplayObject = null, overState:DisplayObject = null, downState:DisplayObject = null, hitTestState:DisplayObject = null)
    	{
    		super();

    		__drawableType = SIMPLE_BUTTON;
    		enabled = true;
    		trackAsMenu = false;
    		useHandCursor = true;

    		__upState = (upState != null) ? upState : new DisplayObject();
    		__overState = overState;
    		__downState = downState;
    		this.hitTestState = (hitTestState != null) ? hitTestState : new DisplayObject();

    		addEventListener(MouseEvent.MOUSE_DOWN, __this_onMouseDown);
    		addEventListener(MouseEvent.MOUSE_OUT, __this_onMouseOut);
    		addEventListener(MouseEvent.MOUSE_OVER, __this_onMouseOver);
    		addEventListener(MouseEvent.MOUSE_UP, __this_onMouseUp);

    		__tabEnabled = true;
    		__currentState = __upState;

    		if (__constructor != null)
    		{
    			var method = __constructor;
    			__constructor = null;

    			method(this);
    		}
    	}
    @:noCompletion private function set___currentState(value:DisplayObject):DisplayObject
    	{
    		if (__currentState != null && __currentState != hitTestState)
    		{
    			__currentState.__renderParent = null;
    		}

    		if (value != null && value.parent != null)
    		{
    			value.parent.removeChild(value);
    		}

    		// #if (js && html5 && dom)
    		#if (js && html5)
    		if (DisplayObject.__supportDOM && __previousStates == null)
    		{
    			__previousStates = new Vector<DisplayObject>();
    		}
    		#end

    		if (value != __currentState)
    		{
    			// #if (js && html5 && dom)
    			#if (js && html5)
    			if (DisplayObject.__supportDOM)
    			{
    				if (__currentState != null)
    				{
    					__currentState.__setStageReference(null);
    					__previousStates.push(__currentState);
    				}

    				var index = __previousStates.indexOf(value);

    				if (index > -1)
    				{
    					__previousStates.splice(index, 1);
    				}
    			}
    			#end

    			if (value != null)
    			{
    				value.__renderParent = this;
    				value.__setRenderDirty();
    			}

    			__setRenderDirty();
    		}

    		__currentState = value;

    		return value;
    	}
    private function set_downState(value:DisplayObject):DisplayObject;
    	private function set_enabled(value:Bool):Bool;
    	private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function set_hitTestState(value:DisplayObject):DisplayObject;
    	private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function set_overState(value:DisplayObject):DisplayObject;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_trackAsMenu(value:Bool):Bool;
    	private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
    private function set_upState(value:DisplayObject):DisplayObject;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }

    @:noCompletion class SimpleButton2 extends SimpleButton
    {
    	public function new()
    	{
    		super();

    		if (SimpleButton.__constructor != null)
    		{
    			var method = SimpleButton.__constructor;
    			SimpleButton.__constructor = null;

    			method(this);
    		}
    	}
    }
}
