package flixel.input.gamepad;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepadAnalogStick {

    public function new() {
        throw new haxe.Exception("TODO flixel.input.gamepad.FlxGamepadAnalogStick.new");
    }
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("x", x),
    			LabelValuePair.weak("y", y),
    			LabelValuePair.weak("rawUp", rawUp),
    			LabelValuePair.weak("rawDown", rawDown),
    			LabelValuePair.weak("rawLeft", rawLeft),
    			LabelValuePair.weak("rawRight", rawRight),
    			LabelValuePair.weak("digitalThreshold", digitalThreshold),
    			LabelValuePair.weak("mode", mode)
    		]);
    	}
}
