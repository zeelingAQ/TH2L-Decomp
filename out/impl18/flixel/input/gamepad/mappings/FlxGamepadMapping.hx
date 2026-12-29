package flixel.input.gamepad.mappings;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepadMapping {
    // ---- 字段（成员表实证，1 个）----
    public var attachment:Dynamic;

    public function getAnalogStick(ID:FlxGamepadInputID):FlxGamepadAnalogStick
    	{
    		return switch (ID)
    		{
    			case FlxGamepadInputID.LEFT_ANALOG_STICK:
    				leftStick;
    			case FlxGamepadInputID.RIGHT_ANALOG_STICK:
    				rightStick;
    			case _:
    				null;
    		}
    	}
    public function getID(rawID:Int):FlxGamepadInputID
    	{
    		return FlxGamepadInputID.NONE;
    	}
    public function getInputLabel(id:FlxGamepadInputID):Null<String>
    	{
    		if (getRawID(id) == -1)
    			return null;// return empty string, "unknown" or enum maybe?

    		return switch (id)
    		{
    			case A: "a";
    			case B: "b";
    			case X: "x";
    			case Y: "y";
    			case BACK: "back";
    			case GUIDE: "guide";
    			case START: "start";
    			case LEFT_STICK_CLICK: "ls-click";
    			case RIGHT_STICK_CLICK: "rs-click";
    			case LEFT_SHOULDER: "lb";
    			case RIGHT_SHOULDER: "rb";
    			case LEFT_TRIGGER: "lt";
    			case RIGHT_TRIGGER: "rt";
    			case LEFT_TRIGGER_BUTTON: "l2-click";
    			case RIGHT_TRIGGER_BUTTON: "r2-click";
    			case DPAD: "dpad";
    			case DPAD_UP: "up";
    			case DPAD_DOWN: "down";
    			case DPAD_LEFT: "left";
    			case DPAD_RIGHT: "right";
    			case LEFT_ANALOG_STICK: "ls";
    			case RIGHT_ANALOG_STICK: "rs";
    			case LEFT_STICK_DIGITAL_UP: "ls-up";
    			case LEFT_STICK_DIGITAL_DOWN: "ls-down";
    			case LEFT_STICK_DIGITAL_LEFT: "ls-left";
    			case LEFT_STICK_DIGITAL_RIGHT: "ls-right";
    			case RIGHT_STICK_DIGITAL_UP: "rs-up";
    			case RIGHT_STICK_DIGITAL_DOWN: "rs-down";
    			case RIGHT_STICK_DIGITAL_LEFT: "rs-left";
    			case RIGHT_STICK_DIGITAL_RIGHT: "rs-right";
    			#if FLX_JOYSTICK_API
    			case LEFT_TRIGGER_FAKE: "l2";
    			case RIGHT_TRIGGER_FAKE: "r2";
    			#end
    			default: null;
    		}
    	}
    public function getRawID(ID:FlxGamepadInputID):Int
    	{
    		return -1;
    	}
    public function initValues():Dynamic {
        throw new haxe.Exception("TODO flixel.input.gamepad.mappings.FlxGamepadMapping.initValues");
    }
    public function isAxisFlipped(axisID:Int):Bool
    	{
    		return false;
    	}
    public function isAxisForMotion(ID:FlxGamepadInputID):Bool
    	{
    		return false;
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.input.gamepad.mappings.FlxGamepadMapping.new");
    }
    public function set_attachment(v:Dynamic):Dynamic {
        return attachment = v;
    }
}
