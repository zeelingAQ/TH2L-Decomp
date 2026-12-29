package flixel.input.gamepad.lists;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepadPointerValueList {
    // ---- 字段（成员表实证，4 个）----
    public var get_X:Dynamic;
    public var get_Y:Dynamic;
    public var getAxis:Dynamic;
    public var get_isSupported:Dynamic;

    inline function getAxis(id:FlxGamepadInputID):Float
    	{
    		if (!isSupported)
    			return 0;
    		return gamepad.getAxis(id);
    	}
    inline function get_X()
    		return getAxis(FlxGamepadInputID.POINTER_X);

    	/**
    	 * vertical position (0.0-1.0) on the touch-surface or pointer-space
    	 */
    	public var Y(get, never):Float;

    	inline function get_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_Y()
    		return getAxis(FlxGamepadInputID.POINTER_Y);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_isSupported():Bool
    	{
    		return gamepad.mapping.supportsPointer;
    	}
    public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
}
