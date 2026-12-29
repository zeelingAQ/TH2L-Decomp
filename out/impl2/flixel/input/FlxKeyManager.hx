package flixel.input;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxKeyManager {
    // ---- 字段（成员表实证，22 个）----
    public var anyPressed:Dynamic;
    public var anyJustPressed:Dynamic;
    public var anyJustReleased:Dynamic;
    public var firstPressed:Dynamic;
    public var firstJustPressed:Dynamic;
    public var firstJustReleased:Dynamic;
    public var checkStatus:Dynamic;
    public var checkStatusUnsafe:Dynamic;
    public var getIsDown:Dynamic;
    public var destroy:Dynamic;
    public var reset:Dynamic;
    public var update:Dynamic;
    public var checkKeyArrayState:Dynamic;
    public var onKeyUp:Dynamic;
    public var onKeyDown:Dynamic;
    public var handlePreventDefaultKeys:Dynamic;
    public var inKeyArray:Dynamic;
    public var resolveKeyCode:Dynamic;
    public var updateKeyStates:Dynamic;
    public var onFocus:Dynamic;
    public var onFocusLost:Dynamic;
    public var getKey:Dynamic;

    public inline function anyJustPressed(KeyArray:Array<Key>):Bool
    	{
    		return checkKeyArrayState(KeyArray, JUST_PRESSED);
    	}
    public inline function anyJustReleased(KeyArray:Array<Key>):Bool
    	{
    		return checkKeyArrayState(KeyArray, JUST_RELEASED);
    	}
    public inline function anyPressed(KeyArray:Array<Key>):Bool
    	{
    		return checkKeyArrayState(KeyArray, PRESSED);
    	}
    function checkKeyArrayState(KeyArray:Array<Key>, State:FlxInputState):Bool
    	{
    		if (KeyArray == null)
    		{
    			return false;
    		}

    		for (code in KeyArray)
    		{
    			if (checkStatus(code, State))
    				return true;
    		}

    		return false;
    	}
    public function checkStatus(KeyCode:Key, Status:FlxInputState):Bool
    	{
    		/*
    		Note: switch(KeyCode) { case ANY: } causes seg faults with
    		hashlink on linux. This should use ifs, until it is fixed.
    		See: https://github.com/HaxeFlixel/flixel/issues/2318
    		*/

    		if (KeyCode == FlxKey.ANY)
    		{
    			return switch (Status)
    			{
    				case PRESSED: pressed.ANY;
    				case JUST_PRESSED: justPressed.ANY;
    				case RELEASED: released.ANY;
    				case JUST_RELEASED: justReleased.ANY;
    			}
    		}

    		if (KeyCode == FlxKey.NONE)
    		{
    			return switch (Status)
    			{
    				case PRESSED: pressed.NONE;
    				case JUST_PRESSED: justPressed.NONE;
    				case RELEASED: released.NONE;
    				case JUST_RELEASED: justReleased.NONE;
    			}
    		}

    		if (_keyListMap.exists(KeyCode))
    		{
    			return checkStatusUnsafe(KeyCode, Status);
    		}

    		#if debug
    		throw 'Invalid key code: $KeyCode.';
    		#end
    		return false;
    	}
    function checkStatusUnsafe(KeyCode:Key, Status:FlxInputState)
    	{
    		return getKey(KeyCode).hasState(Status);
    	}
    public function destroy():Void
    	{
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_DOWN, onKeyDown);
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_UP, onKeyUp);

    		_keyListArray = null;
    		_keyListMap = null;
    	}
    public function firstJustPressed():Int
    	{
    		for (key in _keyListArray)
    		{
    			if (key != null && key.justPressed)
    			{
    				return key.ID;
    			}
    		}
    		return -1;
    	}
    public function firstJustReleased():Int
    	{
    		for (key in _keyListArray)
    		{
    			if (key != null && key.justReleased)
    			{
    				return key.ID;
    			}
    		}
    		return -1;
    	}
    public function firstPressed():Int
    	{
    		for (key in _keyListArray)
    		{
    			if (key != null && key.pressed)
    			{
    				return key.ID;
    			}
    		}
    		return -1;
    	}
    public function getIsDown():Array<FlxInput<Key>>
    	{
    		var keysDown = new Array<FlxInput<Key>>();

    		for (key in _keyListArray)
    		{
    			if (key != null && key.pressed)
    			{
    				keysDown.push(key);
    			}
    		}
    		return keysDown;
    	}
    inline function getKey(KeyCode:Int):FlxInput<Key>
    	{
    		return _keyListMap.get(KeyCode);
    	}
    function handlePreventDefaultKeys(keyCode:Int, event:KeyboardEvent):Void
    	{
    		var key:FlxInput<Key> = getKey(keyCode);
    		if (key != null && preventDefaultKeys != null && preventDefaultKeys.indexOf(key.ID) != -1)
    		{
    			event.stopImmediatePropagation();
    			event.stopPropagation();
    			#if (html5 || android)
    			event.preventDefault();
    			#end
    		}
    	}
    function inKeyArray(KeyArray:Array<Key>, Event:KeyboardEvent):Bool
    	{
    		if (KeyArray == null)
    		{
    			return false;
    		}
    		else
    		{
    			var code = resolveKeyCode(Event);
    			for (key in KeyArray)
    			{
    				if (key == code || key == -2)
    				{
    					return true;
    				}
    			}
    		}
    		return false;
    	}
    function new(createKeyList:FlxInputState->FlxKeyManager<Dynamic, Dynamic>->KeyList)
    	{
    		FlxG.stage.addEventListener(KeyboardEvent.KEY_DOWN, onKeyDown);
    		FlxG.stage.addEventListener(KeyboardEvent.KEY_UP, onKeyUp);

    		pressed = createKeyList(FlxInputState.PRESSED, this);
    		released = createKeyList(FlxInputState.RELEASED, this);
    		justPressed = createKeyList(FlxInputState.JUST_PRESSED, this);
    		justReleased = createKeyList(FlxInputState.JUST_RELEASED, this);
    	}
    public function onFocus():Dynamic {
        throw new haxe.Exception("TODO flixel.input.FlxKeyManager.onFocus");
    }
    public function onFocusLost():Dynamic {
        throw new haxe.Exception("TODO flixel.input.FlxKeyManager.onFocusLost");
    }
    function onKeyDown(event:KeyboardEvent):Void
    	{
    		var c:Int = resolveKeyCode(event);
    		handlePreventDefaultKeys(c, event);

    		if (enabled)
    		{
    			updateKeyStates(c, true);
    		}
    	}
    function onKeyUp(event:KeyboardEvent):Void
    	{
    		var c:Int = resolveKeyCode(event);
    		handlePreventDefaultKeys(c, event);

    		if (enabled)
    		{
    			updateKeyStates(c, false);
    		}
    	}
    public function reset():Void
    	{
    		for (key in _keyListArray)
    		{
    			if (key != null)
    			{
    				key.release();
    			}
    		}
    	}
    function resolveKeyCode(e:KeyboardEvent):Int
    	{
    		return e.keyCode;
    	}
    function update():Void
    	{
    		for (key in _keyListArray)
    		{
    			if (key != null)
    			{
    				key.update();
    			}
    		}
    	}
    inline function updateKeyStates(KeyCode:Int, Down:Bool):Void
    	{
    		var key:FlxInput<Key> = getKey(KeyCode);

    		if (key != null)
    		{
    			if (Down)
    			{
    				key.press();
    			}
    			else
    			{
    				key.release();
    			}
    		}
    	}
}
