package flixel.system.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSystemButton {
    // ---- 字段（成员表实证，13 个）----
    public var toggled:Dynamic;
    public var changeIcon:Dynamic;
    public var destroy:Dynamic;
    public var onMouseUp:Dynamic;
    public var onMouseDown:Dynamic;
    public var onMouseOver:Dynamic;
    public var onMouseOut:Dynamic;
    public var set_toggled:Dynamic;
    public var onMouseDown:Dynamic;
    public var onMouseUp:Dynamic;
    public var onMouseOver:Dynamic;
    public var onMouseOut:Dynamic;
    public var destroy:Dynamic;

    public function changeIcon(Icon:BitmapData):Void
    	{
    		if (_icon != null)
    			removeChild(_icon);

    		DebuggerUtil.fixSize(Icon);
    		_icon = new Bitmap(Icon);
    		addChild(_icon);
    	}
    public function destroy():Void
    	{
    		removeEventListener(MouseEvent.MOUSE_UP, onMouseUp);
    		removeEventListener(MouseEvent.MOUSE_DOWN, onMouseDown);
    		removeEventListener(MouseEvent.MOUSE_OUT, onMouseOut);
    		removeEventListener(MouseEvent.MOUSE_OVER, onMouseOver);
    		_icon = null;
    		upHandler = null;
    	}
    public function new(Icon:BitmapData, ?UpHandler:Void->Void, ToggleMode:Bool = false)
    	{
    		super();

    		if (Icon != null)
    			changeIcon(Icon);

    		#if flash
    		tabEnabled = false;
    		#end

    		upHandler = UpHandler;
    		toggleMode = ToggleMode;

    		addEventListener(MouseEvent.MOUSE_UP, onMouseUp);
    		addEventListener(MouseEvent.MOUSE_DOWN, onMouseDown);
    		addEventListener(MouseEvent.MOUSE_OUT, onMouseOut);
    		addEventListener(MouseEvent.MOUSE_OVER, onMouseOver);
    	}
    public function onMouseDown():Dynamic {
        throw new haxe.Exception("TODO flixel.system.ui.FlxSystemButton.onMouseDown");
    }
    inline function onMouseOut(_):Void
    	{
    		if (enabled)
    			alpha += 0.2;
    	}
    inline function onMouseOver(_):Void
    	{
    		if (enabled)
    			alpha -= 0.2;
    	}
    function onMouseUp(_):Void
    	{
    		if (enabled && _mouseDown)
    		{
    			toggled = !toggled;
    			_mouseDown = false;

    			if (upHandler != null)
    				upHandler();
    		}
    	}
    function set_toggled(Value:Bool):Bool
    	{
    		if (toggleMode)
    			alpha = Value ? 0.3 : 1;
    		return toggled = Value;
    	}
}
