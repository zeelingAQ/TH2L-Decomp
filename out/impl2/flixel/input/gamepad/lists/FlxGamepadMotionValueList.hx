package flixel.input.gamepad.lists;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepadMotionValueList {
    // ---- 字段（成员表实证，4 个）----
    public var get_TILT_PITCH:Dynamic;
    public var get_TILT_ROLL:Dynamic;
    public var getAxis:Dynamic;
    public var get_isSupported:Dynamic;

    inline function getAxis(id:FlxGamepadInputID):Float
    	{
    		if (!isSupported)
    			return 0;
    		return gamepad.getAxis(id);
    	}
    inline function get_TILT_PITCH()
    		return getAxis(FlxGamepadInputID.TILT_PITCH);

    	/**
    	 * analog value (-1.0 to +1.0) tilting side-to-side (think "twisting", or "do a barrel roll!")
    	 */
    	public var TILT_ROLL(get, never):Float;

    	inline function get_TILT_ROLL()
    		return getAxis(FlxGamepadInputID.TILT_ROLL);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_TILT_ROLL()
    		return getAxis(FlxGamepadInputID.TILT_ROLL);

    	public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
    inline function get_isSupported():Bool
    	{
    		return gamepad.mapping.supportsMotion;
    	}
    public function new(gamepad:FlxGamepad)
    	{
    		this.gamepad = gamepad;
    	}
}
