package flixel.input.gamepad.lists;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepadAnalogList {

    public function new(gamepad:FlxGamepad)
    	{
    		value = new FlxGamepadAnalogValueList(gamepad);
    		justMoved = new FlxGamepadAnalogStateList(JUST_PRESSED, gamepad);
    		justReleased = new FlxGamepadAnalogStateList(JUST_RELEASED, gamepad);
    	}
}
