package flixel.input.gamepad.lists;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepadAnalogValueList {
    // ---- 字段（成员表实证，11 个）----
    public var get_LEFT_STICK_X:Dynamic;
    public var get_LEFT_STICK_Y:Dynamic;
    public var get_RIGHT_STICK_X:Dynamic;
    public var get_RIGHT_STICK_Y:Dynamic;
    public var get_LEFT_TRIGGER:Dynamic;
    public var get_RIGHT_TRIGGER:Dynamic;
    public var get_POINTER_X:Dynamic;
    public var get_POINTER_Y:Dynamic;
    public var getAxis:Dynamic;
    public var getXAxis:Dynamic;
    public var getYAxis:Dynamic;

    inline function getAxis(id:FlxGamepadInputID):Float
    	{
    		return gamepad.getAxis(id);
    	}
    inline function getXAxis(id:FlxGamepadInputID):Float
    	{
    		return gamepad.getXAxis(id);
    	}
    inline function getYAxis(id:FlxGamepadInputID):Float
    	{
    		return gamepad.getYAxis(id);
    	}
    inline function get_LEFT_STICK_X()
    		return getXAxis(FlxGamepadInputID.LEFT_ANALOG_STICK);

    	public var LEFT_STICK_Y(get, never):Float;

    	inline function get_LEFT_STICK_Y()
    		return getYAxis(FlxGamepadInputID.LEFT_ANALOG_STICK);

    	public var RIGHT_STICK_X(get, never):Float;

    	inline function get_RIGHT_STICK_X()
    		return getXAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var RIGHT_STICK_Y(get, never):Float;

    	inline function get_RIGHT_STICK_Y()
    		return getYAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var LEFT_TRIGGER(get, never):Float;

    	inline function get_LEFT_TRIGGER()
    		return getAxis(FlxGamepadInputID.LEFT_TRIGGER);

    	public var RIGHT_TRIGGER(get, never):Float;

    	inline function get_RIGHT_TRIGGER()
    		return getAxis(FlxGamepadInputID.RIGHT_TRIGGER);

    	public var POINTER_X(get, never):Float;

    	inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_LEFT_STICK_Y()
    		return getYAxis(FlxGamepadInputID.LEFT_ANALOG_STICK);

    	public var RIGHT_STICK_X(get, never):Float;

    	inline function get_RIGHT_STICK_X()
    		return getXAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var RIGHT_STICK_Y(get, never):Float;

    	inline function get_RIGHT_STICK_Y()
    		return getYAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var LEFT_TRIGGER(get, never):Float;

    	inline function get_LEFT_TRIGGER()
    		return getAxis(FlxGamepadInputID.LEFT_TRIGGER);

    	public var RIGHT_TRIGGER(get, never):Float;

    	inline function get_RIGHT_TRIGGER()
    		return getAxis(FlxGamepadInputID.RIGHT_TRIGGER);

    	public var POINTER_X(get, never):Float;

    	inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_LEFT_TRIGGER()
    		return getAxis(FlxGamepadInputID.LEFT_TRIGGER);

    	public var RIGHT_TRIGGER(get, never):Float;

    	inline function get_RIGHT_TRIGGER()
    		return getAxis(FlxGamepadInputID.RIGHT_TRIGGER);

    	public var POINTER_X(get, never):Float;

    	inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_RIGHT_STICK_X()
    		return getXAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var RIGHT_STICK_Y(get, never):Float;

    	inline function get_RIGHT_STICK_Y()
    		return getYAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var LEFT_TRIGGER(get, never):Float;

    	inline function get_LEFT_TRIGGER()
    		return getAxis(FlxGamepadInputID.LEFT_TRIGGER);

    	public var RIGHT_TRIGGER(get, never):Float;

    	inline function get_RIGHT_TRIGGER()
    		return getAxis(FlxGamepadInputID.RIGHT_TRIGGER);

    	public var POINTER_X(get, never):Float;

    	inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_RIGHT_STICK_Y()
    		return getYAxis(FlxGamepadInputID.RIGHT_ANALOG_STICK);

    	public var LEFT_TRIGGER(get, never):Float;

    	inline function get_LEFT_TRIGGER()
    		return getAxis(FlxGamepadInputID.LEFT_TRIGGER);

    	public var RIGHT_TRIGGER(get, never):Float;

    	inline function get_RIGHT_TRIGGER()
    		return getAxis(FlxGamepadInputID.RIGHT_TRIGGER);

    	public var POINTER_X(get, never):Float;

    	inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_RIGHT_TRIGGER()
    		return getAxis(FlxGamepadInputID.RIGHT_TRIGGER);

    	public var POINTER_X(get, never):Float;

    	inline function get_POINTER_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	public var POINTER_Y(get, never):Float;

    	inline function get_POINTER_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
}
