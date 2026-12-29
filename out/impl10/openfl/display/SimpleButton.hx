package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SimpleButton {

    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__getBounds");
    }
    @:noCompletion private function __getCursor():MouseCursor
    	{
    		return (useHandCursor && !__ignoreEvent && enabled) ? BUTTON : null;
    	}
    public function __getRenderBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__getRenderBounds");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__hitTest");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__hitTestMask");
    }
    public function __setStageReference():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__setStageReference");
    }
    public function __setTransformDirty():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__setTransformDirty");
    }
    @:noCompletion private function __this_onMouseDown(event:MouseEvent):Void
    	{
    		if (enabled)
    		{
    			__currentState = downState;
    		}
    	}
    public function __this_onMouseOut():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__this_onMouseOut");
    }
    public function __this_onMouseOver():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__this_onMouseOver");
    }
    public function __this_onMouseUp():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__this_onMouseUp");
    }
    public function __update():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__update");
    }
    public function __updateTransforms():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.__updateTransforms");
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
    public function set___currentState():Dynamic {
        throw new haxe.Exception("TODO openfl.display.SimpleButton.set___currentState");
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
