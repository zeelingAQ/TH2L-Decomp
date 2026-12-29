package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Controls {
    // ---- 字段（成员表实证，34 个）----
    public var get_UI_UP_P:Dynamic;
    public var get_UI_DOWN_P:Dynamic;
    public var get_UI_LEFT_P:Dynamic;
    public var get_UI_RIGHT_P:Dynamic;
    public var get_NOTE_UP_P:Dynamic;
    public var get_NOTE_DOWN_P:Dynamic;
    public var get_NOTE_LEFT_P:Dynamic;
    public var get_NOTE_RIGHT_P:Dynamic;
    public var get_UI_UP:Dynamic;
    public var get_UI_DOWN:Dynamic;
    public var get_UI_LEFT:Dynamic;
    public var get_UI_RIGHT:Dynamic;
    public var get_NOTE_UP:Dynamic;
    public var get_NOTE_DOWN:Dynamic;
    public var get_NOTE_LEFT:Dynamic;
    public var get_NOTE_RIGHT:Dynamic;
    public var get_UI_UP_R:Dynamic;
    public var get_UI_DOWN_R:Dynamic;
    public var get_UI_LEFT_R:Dynamic;
    public var get_UI_RIGHT_R:Dynamic;
    public var get_NOTE_UP_R:Dynamic;
    public var get_NOTE_DOWN_R:Dynamic;
    public var get_NOTE_LEFT_R:Dynamic;
    public var get_NOTE_RIGHT_R:Dynamic;
    public var get_ACCEPT:Dynamic;
    public var get_BACK:Dynamic;
    public var get_PAUSE:Dynamic;
    public var get_RESET:Dynamic;
    public var justPressed:Dynamic;
    public var pressed:Dynamic;
    public var justReleased:Dynamic;
    public var _myGamepadJustPressed:Dynamic;
    public var _myGamepadPressed:Dynamic;
    public var _myGamepadJustReleased:Dynamic;

    private function _myGamepadJustPressed(keys:Array<FlxGamepadInputID>):Bool
    	{
    		if(keys != null)
    		{
    			for (key in keys)
    			{
    				if (FlxG.gamepads.anyJustPressed(key) == true)
    				{
    					controllerMode = true;
    					return true;
    				}
    			}
    		}
    		return false;
    	}
    private function _myGamepadJustReleased(keys:Array<FlxGamepadInputID>):Bool
    	{
    		if(keys != null)
    		{
    			for (key in keys)
    			{
    				if (FlxG.gamepads.anyJustReleased(key) == true)
    				{
    					controllerMode = true;
    					return true;
    				}
    			}
    		}
    		return false;
    	}
    private function _myGamepadPressed(keys:Array<FlxGamepadInputID>):Bool
    	{
    		if(keys != null)
    		{
    			for (key in keys)
    			{
    				if (FlxG.gamepads.anyPressed(key) == true)
    				{
    					controllerMode = true;
    					return true;
    				}
    			}
    		}
    		return false;
    	}
    private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_DOWN_P() return justPressed('note_down');
    	private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_UP_P() return justPressed('note_up');
    	private function get_NOTE_DOWN_P() return justPressed('note_down');
    	private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_DOWN_P() return justPressed('ui_down');
    	private function get_UI_LEFT_P() return justPressed('ui_left');
    	private function get_UI_RIGHT_P() return justPressed('ui_right');
    	private function get_NOTE_UP_P() return justPressed('note_up');
    	private function get_NOTE_DOWN_P() return justPressed('note_down');
    	private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_LEFT_P() return justPressed('ui_left');
    	private function get_UI_RIGHT_P() return justPressed('ui_right');
    	private function get_NOTE_UP_P() return justPressed('note_up');
    	private function get_NOTE_DOWN_P() return justPressed('note_down');
    	private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_RIGHT_P() return justPressed('ui_right');
    	private function get_NOTE_UP_P() return justPressed('note_up');
    	private function get_NOTE_DOWN_P() return justPressed('note_down');
    	private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_UP_P() return justPressed('ui_up');
    	private function get_UI_DOWN_P() return justPressed('ui_down');
    	private function get_UI_LEFT_P() return justPressed('ui_left');
    	private function get_UI_RIGHT_P() return justPressed('ui_right');
    	private function get_NOTE_UP_P() return justPressed('note_up');
    	private function get_NOTE_DOWN_P() return justPressed('note_down');
    	private function get_NOTE_LEFT_P() return justPressed('note_left');
    	private function get_NOTE_RIGHT_P() return justPressed('note_right');

    	// Held buttons (directions)
    	public var UI_UP(get, never):Bool;
    	public var UI_DOWN(get, never):Bool;
    	public var UI_LEFT(get, never):Bool;
    	public var UI_RIGHT(get, never):Bool;
    	public var NOTE_UP(get, never):Bool;
    	public var NOTE_DOWN(get, never):Bool;
    	public var NOTE_LEFT(get, never):Bool;
    	public var NOTE_RIGHT(get, never):Bool;
    	private function get_UI_UP() return pressed('ui_up');
    	private function get_UI_DOWN() return pressed('ui_down');
    	private function get_UI_LEFT() return pressed('ui_left');
    	private function get_UI_RIGHT() return pressed('ui_right');
    	private function get_NOTE_UP() return pressed('note_up');
    	private function get_NOTE_DOWN() return pressed('note_down');
    	private function get_NOTE_LEFT() return pressed('note_left');
    	private function get_NOTE_RIGHT() return pressed('note_right');

    	// Released buttons (directions)
    	public var UI_UP_R(get, never):Bool;
    	public var UI_DOWN_R(get, never):Bool;
    	public var UI_LEFT_R(get, never):Bool;
    	public var UI_RIGHT_R(get, never):Bool;
    	public var NOTE_UP_R(get, never):Bool;
    	public var NOTE_DOWN_R(get, never):Bool;
    	public var NOTE_LEFT_R(get, never):Bool;
    	public var NOTE_RIGHT_R(get, never):Bool;
    	private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    private function get_UI_UP_R() return justReleased('ui_up');
    	private function get_UI_DOWN_R() return justReleased('ui_down');
    	private function get_UI_LEFT_R() return justReleased('ui_left');
    	private function get_UI_RIGHT_R() return justReleased('ui_right');
    	private function get_NOTE_UP_R() return justReleased('note_up');
    	private function get_NOTE_DOWN_R() return justReleased('note_down');
    	private function get_NOTE_LEFT_R() return justReleased('note_left');
    	private function get_NOTE_RIGHT_R() return justReleased('note_right');


    	// Pressed buttons (others)
    	public var ACCEPT(get, never):Bool;
    	public var BACK(get, never):Bool;
    	public var PAUSE(get, never):Bool;
    	public var RESET(get, never):Bool;
    	private function get_ACCEPT() return justPressed('accept');
    	private function get_BACK() return justPressed('back');
    	private function get_PAUSE() return justPressed('pause');
    	private function get_RESET() return justPressed('reset');

    	//Gamepad & Keyboard stuff
    	public var keyboardBinds:Map<String, Array<FlxKey>>;
    	public var gamepadBinds:Map<String, Array<FlxGamepadInputID>>;
    	public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    public function justPressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustPressed(gamepadBinds[key]) == true;
    	}
    public function justReleased(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyJustReleased(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadJustReleased(gamepadBinds[key]) == true;
    	}
    public function new()
    	{
    		keyboardBinds = ClientPrefs.keyBinds;
    		gamepadBinds = ClientPrefs.gamepadBinds;
    	}
    public function pressed(key:String)
    	{
    		var result:Bool = (FlxG.keys.anyPressed(keyboardBinds[key]) == true);
    		if(result) controllerMode = false;

    		return result || _myGamepadPressed(gamepadBinds[key]) == true;
    	}
}
