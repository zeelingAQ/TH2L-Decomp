package flixel.input.mouse;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMouse {
    // ---- 字段（成员表实证，48 个）----
    public var get_justReleased:Dynamic;
    public var get_released:Dynamic;
    public var get_pressed:Dynamic;
    public var get_justPressed:Dynamic;
    public var justMoved:Dynamic;
    public var justReleased:Dynamic;
    public var visible:Dynamic;
    public var useSystemCursor:Dynamic;
    public var load:Dynamic;
    public var unload:Dynamic;
    public var destroy:Dynamic;
    public var reset:Dynamic;
    public var update:Dynamic;
    public var onFocus:Dynamic;
    public var onFocusLost:Dynamic;
    public var onGameStart:Dynamic;
    public var onMouseWheel:Dynamic;
    public var onMouseLeave:Dynamic;
    public var get_justMoved:Dynamic;
    public var get_deltaX:Dynamic;
    public var get_deltaY:Dynamic;
    public var get_deltaScreenX:Dynamic;
    public var get_deltaScreenY:Dynamic;
    public var get_pressed:Dynamic;
    public var get_justPressed:Dynamic;
    public var get_released:Dynamic;
    public var get_justReleased:Dynamic;
    public var get_justPressedTimeInTicks:Dynamic;
    public var get_pressedRight:Dynamic;
    public var get_justPressedRight:Dynamic;
    public var get_releasedRight:Dynamic;
    public var get_justReleasedRight:Dynamic;
    public var get_justPressedTimeInTicksRight:Dynamic;
    public var get_pressedMiddle:Dynamic;
    public var get_justPressedMiddle:Dynamic;
    public var get_releasedMiddle:Dynamic;
    public var get_justReleasedMiddle:Dynamic;
    public var get_justPressedTimeInTicksMiddle:Dynamic;
    public var showSystemCursor:Dynamic;
    public var hideSystemCursor:Dynamic;
    public var set_useSystemCursor:Dynamic;
    public var showCursor:Dynamic;
    public var hideCursor:Dynamic;
    public var set_visible:Dynamic;
    public var record:Dynamic;
    public var playback:Dynamic;
    public var get__cursor:Dynamic;
    public var set__cursor:Dynamic;

    public function destroy():Void
    	{
    		if (_stage != null)
    		{
    			_stage.removeEventListener(MouseEvent.MOUSE_DOWN, _leftButton.onDown);
    			_stage.removeEventListener(MouseEvent.MOUSE_UP, _leftButton.onUp);

    			#if FLX_MOUSE_ADVANCED
    			_stage.removeEventListener(untyped MouseEvent.MIDDLE_MOUSE_DOWN, _middleButton.onDown);
    			_stage.removeEventListener(untyped MouseEvent.MIDDLE_MOUSE_UP, _middleButton.onUp);
    			_stage.removeEventListener(untyped MouseEvent.RIGHT_MOUSE_DOWN, _rightButton.onDown);
    			_stage.removeEventListener(untyped MouseEvent.RIGHT_MOUSE_UP, _rightButton.onUp);

    			_stage.removeEventListener(Event.MOUSE_LEAVE, onMouseLeave);
    			#end

    			_stage.removeEventListener(MouseEvent.MOUSE_WHEEL, onMouseWheel);
    		}

    		cursorContainer = null;
    		cursor = null;

    		#if FLX_NATIVE_CURSOR
    		_matrix = null;
    		#end

    		_leftButton = FlxDestroyUtil.destroy(_leftButton);
    		#if FLX_MOUSE_ADVANCED
    		_middleButton = FlxDestroyUtil.destroy(_middleButton);
    		_rightButton = FlxDestroyUtil.destroy(_rightButton);
    		#end

    		_cursorBitmapData = FlxDestroyUtil.dispose(_cursorBitmapData);
    		FlxG.signals.postGameStart.remove(onGameStart);
    	}
    public function get__cursor():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouse.get__cursor");
    }
    inline function get_deltaScreenX():Int
    		return deltaViewX;

    	inline function get_deltaScreenY():Int
    		return deltaViewY;

    	inline function get_pressed():Bool
    		return _leftButton.pressed;

    	inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_deltaScreenY():Int
    		return deltaViewY;

    	inline function get_pressed():Bool
    		return _leftButton.pressed;

    	inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_deltaX():Int
    		return x - _prevX;

    	inline function get_deltaY():Int
    		return y - _prevY;

    	inline function get_deltaViewX():Int
    		return viewX - _prevViewX;

    	inline function get_deltaViewY():Int
    		return viewY - _prevViewY;

    	inline function get__prevScreenX():Int
    		return _prevViewX;

    	inline function get__prevScreenY():Int
    		return _prevViewY;

    	inline function get_deltaScreenX():Int
    		return deltaViewX;

    	inline function get_deltaScreenY():Int
    		return deltaViewY;

    	inline function get_pressed():Bool
    		return _leftButton.pressed;

    	inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_deltaY():Int
    		return y - _prevY;

    	inline function get_deltaViewX():Int
    		return viewX - _prevViewX;

    	inline function get_deltaViewY():Int
    		return viewY - _prevViewY;

    	inline function get__prevScreenX():Int
    		return _prevViewX;

    	inline function get__prevScreenY():Int
    		return _prevViewY;

    	inline function get_deltaScreenX():Int
    		return deltaViewX;

    	inline function get_deltaScreenY():Int
    		return deltaViewY;

    	inline function get_pressed():Bool
    		return _leftButton.pressed;

    	inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justMoved():Bool
    		return _prevX != x || _prevY != y;

    	inline function get_deltaX():Int
    		return x - _prevX;

    	inline function get_deltaY():Int
    		return y - _prevY;

    	inline function get_deltaViewX():Int
    		return viewX - _prevViewX;

    	inline function get_deltaViewY():Int
    		return viewY - _prevViewY;

    	inline function get__prevScreenX():Int
    		return _prevViewX;

    	inline function get__prevScreenY():Int
    		return _prevViewY;

    	inline function get_deltaScreenX():Int
    		return deltaViewX;

    	inline function get_deltaScreenY():Int
    		return deltaViewY;

    	inline function get_pressed():Bool
    		return _leftButton.pressed;

    	inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_pressed():Bool
    		return _leftButton.pressed;

    	inline function get_justPressed():Bool
    		return _leftButton.justPressed;

    	inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_released():Bool
    		return _leftButton.released;

    	inline function get_justReleased():Bool
    		return _leftButton.justReleased;

    	inline function get_justPressedTimeInTicks():Int
    		return _leftButton.justPressedTimeInTicks;

    	#if FLX_MOUSE_ADVANCED
    	inline function get_pressedRight():Bool
    		return _rightButton.pressed;

    	inline function get_justPressedRight():Bool
    		return _rightButton.justPressed;

    	inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    inline function get_releasedRight():Bool
    		return _rightButton.released;

    	inline function get_justReleasedRight():Bool
    		return _rightButton.justReleased;

    	inline function get_justPressedTimeInTicksRight():Int
    		return _rightButton.justPressedTimeInTicks;

    	inline function get_pressedMiddle():Bool
    		return _middleButton.pressed;

    	inline function get_justPressedMiddle():Bool
    		return _middleButton.justPressed;

    	inline function get_releasedMiddle():Bool
    		return _middleButton.released;

    	inline function get_justReleasedMiddle():Bool
    		return _middleButton.justReleased;

    	inline function get_justPressedTimeInTicksMiddle():Int
    		return _middleButton.justPressedTimeInTicks;
    	#end

    	function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    function hideCursor():Void
    	{
    		cursorContainer.visible = false;
    		Mouse.hide();
    	}
    function hideSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		if (_currentNativeCursor != null)
    		{
    			setNativeCursor(_currentNativeCursor);
    		}
    		#else
    		Mouse.hide();

    		if (visible)
    		{
    			cursorContainer.visible = true;
    		}
    		#end
    	}
    public function load(?Graphic:Dynamic, Scale:Float = 1, XOffset:Int = 0, YOffset:Int = 0):Void
    	{
    		#if !FLX_NATIVE_CURSOR
    		if (cursor != null)
    		{
    			FlxDestroyUtil.removeChild(cursorContainer, cursor);
    		}
    		#end

    		if (Graphic == null)
    		{
    			Graphic = new GraphicCursor(0, 0);
    		}

    		if ((Graphic is Class))
    		{
    			cursor = Type.createInstance(Graphic, []);
    		}
    		else if ((Graphic is BitmapData))
    		{
    			cursor = new Bitmap(cast Graphic);
    		}
    		else if ((Graphic is String))
    		{
    			cursor = new Bitmap(FlxG.assets.getBitmapData(Graphic, false));
    		}
    		else
    		{
    			cursor = new Bitmap(new GraphicCursor(0, 0));
    		}

    		cursor.x = XOffset;
    		cursor.y = YOffset;
    		cursor.scaleX = Scale;
    		cursor.scaleY = Scale;

    		#if FLX_NATIVE_CURSOR
    		if (XOffset < 0 || YOffset < 0)
    		{
    			throw "Negative offsets aren't supported for native cursors.";
    		}

    		if (Scale < 0)
    		{
    			throw "Negative scale isn't supported for native cursors.";
    		}

    		var scaledWidth:Int = Std.int(Scale * cursor.bitmapData.width);
    		var scaledHeight:Int = Std.int(Scale * cursor.bitmapData.height);

    		var bitmapWidth:Int = scaledWidth + XOffset;
    		var bitmapHeight:Int = scaledHeight + YOffset;

    		var cursorBitmap:BitmapData = new BitmapData(bitmapWidth, bitmapHeight, true, 0x0);
    		if (_matrix != null)
    		{
    			_matrix.identity();
    			_matrix.scale(Scale, Scale);
    			_matrix.translate(XOffset, YOffset);
    		}
    		cursorBitmap.draw(cursor.bitmapData, _matrix);
    		setSimpleNativeCursorData(_cursorDefaultName, cursorBitmap);
    		#else
    		cursorContainer.addChild(cursor);
    		#end
    	}
    function new(cursorContainer:Sprite)
    	{
    		super();
    		this.cursorContainer = cursorContainer;
    		this.cursorContainer.mouseChildren = false;
    		this.cursorContainer.mouseEnabled = false;

    		_leftButton = new FlxMouseButton(FlxMouseButtonID.LEFT);

    		_stage = Lib.current.stage;
    		_stage.addEventListener(MouseEvent.MOUSE_DOWN, _leftButton.onDown);
    		_stage.addEventListener(MouseEvent.MOUSE_UP, _leftButton.onUp);

    		#if FLX_MOUSE_ADVANCED
    		_middleButton = new FlxMouseButton(FlxMouseButtonID.MIDDLE);
    		_rightButton = new FlxMouseButton(FlxMouseButtonID.RIGHT);

    		_stage.addEventListener(untyped MouseEvent.MIDDLE_MOUSE_DOWN, _middleButton.onDown);
    		_stage.addEventListener(untyped MouseEvent.MIDDLE_MOUSE_UP, _middleButton.onUp);
    		_stage.addEventListener(untyped MouseEvent.RIGHT_MOUSE_DOWN, _rightButton.onDown);
    		_stage.addEventListener(untyped MouseEvent.RIGHT_MOUSE_UP, _rightButton.onUp);

    		_stage.addEventListener(Event.MOUSE_LEAVE, onMouseLeave);
    		#end

    		_stage.addEventListener(MouseEvent.MOUSE_WHEEL, onMouseWheel);

    		FlxG.signals.postGameStart.add(onGameStart);
    		Mouse.hide();
    	}
    function onFocus():Void
    	{
    		reset();

    		#if !FLX_NATIVE_CURSOR
    		set_useSystemCursor(useSystemCursor);

    		visible = _visibleWhenFocusLost;
    		#end
    	}
    function onFocusLost():Void
    	{
    		#if !FLX_NATIVE_CURSOR
    		_visibleWhenFocusLost = visible;

    		if (visible)
    		{
    			visible = false;
    		}

    		Mouse.show();
    		#end
    	}
    function onGameStart():Void
    	{
    		// Call set_visible with the value visible has been initialized with
    		// (unless set in create() of the initial state)
    		set_visible(visible);

    		_visibleWhenFocusLost = visible;
    	}
    inline function onMouseLeave(_):Void
    	{
    		_rightButton.onUp();
    		_middleButton.onUp();
    	}
    function onMouseWheel(flashEvent:MouseEvent):Void
    	{
    		if (enabled)
    		{
    			_wheelUsed = true;
    			wheel = flashEvent.delta;
    		}
    	}
    function playback(record:MouseRecord):Void
    	{
    		// Manually dispatch a MOUSE_UP event so that, e.g., FlxButtons click correctly on playback.
    		// Note: some clicks are fast enough to not pass through a frame where they are PRESSED
    		// and JUST_RELEASED is swallowed by FlxButton and others, but not third-party code
    		if ((_lastLeftButtonState == PRESSED || _lastLeftButtonState == JUST_PRESSED)
    			&& (record.button == RELEASED || record.button == JUST_RELEASED))
    		{
    			_stage.dispatchEvent(new MouseEvent(MouseEvent.MOUSE_UP, true, false, record.x, record.y));
    		}
    		_lastLeftButtonState = _leftButton.current = record.button;
    		wheel = record.wheel;
    		_rawX = record.x;
    		_rawY = record.y;
    		updatePositions();
    	}
    function record():MouseRecord
    	{
    		if ((_lastX == gameX)
    			&& (_lastY == gameY)
    			&& (_lastLeftButtonState == _leftButton.current)
    			&& (_lastWheel == wheel))
    		{
    			return null;
    		}

    		_lastX = gameX;
    		_lastY = gameY;
    		_lastLeftButtonState = _leftButton.current;
    		_lastWheel = wheel;
    		return new MouseRecord(_lastX, _lastY, _leftButton.current, _lastWheel);
    	}
    public function reset():Void
    	{
    		_leftButton.reset();

    		#if FLX_MOUSE_ADVANCED
    		_middleButton.reset();
    		_rightButton.reset();
    		#end
    	}
    inline function set__cursor(value:Bitmap)
    	{
    		return cursor = value;
    	}
    function set_useSystemCursor(value:Bool):Bool
    	{
    		if (value)
    		{
    			showSystemCursor();
    		}
    		else
    		{
    			hideSystemCursor();
    		}
    		return useSystemCursor = value;
    	}
    function set_visible(value:Bool):Bool
    	{
    		if (value)
    			showCursor();
    		else
    			hideCursor();

    		return visible = value;
    	}
    function showCursor():Void
    	{
    		if (useSystemCursor)
    		{
    			Mouse.show();
    		}
    		else
    		{
    			if (cursor == null)
    				load();

    			#if FLX_NATIVE_CURSOR
    			Mouse.show();
    			#else
    			cursorContainer.visible = true;
    			Mouse.hide();
    			#end
    		}
    	}
    function showSystemCursor():Void
    	{
    		#if FLX_NATIVE_CURSOR
    		Mouse.cursor = MouseCursor.AUTO;
    		#else
    		cursorContainer.visible = false;
    		#end

    		Mouse.show();
    	}
    public function unload():Void
    	{
    		if (cursor != null)
    		{
    			if (cursorContainer.visible)
    			{
    				load();
    			}
    			else
    			{
    				cursor = FlxDestroyUtil.removeChild(cursorContainer, cursor);
    			}
    		}
    	}
    function update():Void
    	{
    		_prevX = x;
    		_prevY = y;
    		_prevViewX = viewX;
    		_prevViewY = viewY;

    		#if FLX_UNIT_TEST // Travis segfaults when game.mouseX / Y is accessed
    		setRawPositionUnsafe(0, 0);
    		#else
    		setRawPositionUnsafe(FlxG.game.mouseX, FlxG.game.mouseY);

    		// actually position the flixel mouse cursor graphic
    		if (visible)
    		{
    			cursorContainer.x = FlxG.game.mouseX;
    			cursorContainer.y = FlxG.game.mouseY;
    		}
    		#end

    		// Update the buttons
    		_leftButton.update();
    		#if FLX_MOUSE_ADVANCED
    		_middleButton.update();
    		_rightButton.update();
    		#end

    		// Update the wheel
    		if (!_wheelUsed)
    		{
    			wheel = 0;
    		}
    		_wheelUsed = false;
    	}
}
