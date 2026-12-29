package flixel.input.gamepad.mappings;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PS4Mapping {

    override function getID(rawID:PS4ID):FlxGamepadInputID
    	{
    		return switch (rawID)
    		{
    			case PS4ID.X: A;
    			case PS4ID.CIRCLE: B;
    			case PS4ID.SQUARE: X;
    			case PS4ID.TRIANGLE: Y;
    			#if ps4
    			case PS4ID.TOUCHPAD_CLICK: BACK;
    			#else
    			case PS4ID.SHARE: BACK;
    			#end
    			case PS4ID.PS: GUIDE;
    			case PS4ID.OPTIONS: START;
    			case PS4ID.LEFT_STICK_CLICK: LEFT_STICK_CLICK;
    			case PS4ID.RIGHT_STICK_CLICK: RIGHT_STICK_CLICK;
    			case PS4ID.L1: LEFT_SHOULDER;
    			case PS4ID.R1: RIGHT_SHOULDER;
    			case PS4ID.DPAD_DOWN: DPAD_DOWN;
    			case PS4ID.DPAD_UP: DPAD_UP;
    			case PS4ID.DPAD_LEFT: DPAD_LEFT;
    			case PS4ID.DPAD_RIGHT: DPAD_RIGHT;
    			case id if (id == leftStick.rawUp): LEFT_STICK_DIGITAL_UP;
    			case id if (id == leftStick.rawDown): LEFT_STICK_DIGITAL_DOWN;
    			case id if (id == leftStick.rawLeft): LEFT_STICK_DIGITAL_LEFT;
    			case id if (id == leftStick.rawRight): LEFT_STICK_DIGITAL_RIGHT;
    			case id if (id == rightStick.rawUp): RIGHT_STICK_DIGITAL_UP;
    			case id if (id == rightStick.rawDown): RIGHT_STICK_DIGITAL_DOWN;
    			case id if (id == rightStick.rawLeft): RIGHT_STICK_DIGITAL_LEFT;
    			case id if (id == rightStick.rawRight): RIGHT_STICK_DIGITAL_RIGHT;
    			case _: NONE;
    		}
    	}
    override function getInputLabel(id:FlxGamepadInputID)
    	{
    		return switch (id)
    		{
    			case A: "x";
    			case B: "circle";
    			case X: "square";
    			case Y: "triangle";
    			case BACK: "share";
    			case GUIDE: "ps";
    			case START: "options";
    			case LEFT_SHOULDER: "l1";
    			case RIGHT_SHOULDER: "r1";
    			case LEFT_TRIGGER: "l2";
    			case RIGHT_TRIGGER: "r2";
    			case _: super.getInputLabel(id);
    		}
    	}
    override function getRawID(ID:FlxGamepadInputID):PS4ID
    	{
    		return switch (ID)
    		{
    			case A: PS4ID.X;
    			case B: PS4ID.CIRCLE;
    			case X: PS4ID.SQUARE;
    			case Y: PS4ID.TRIANGLE;
    			#if ps4
    			case BACK: PS4ID.TOUCHPAD_CLICK;
    			#else
    			case BACK: PS4ID.SHARE;
    			#end
    			case GUIDE: PS4ID.PS;
    			case START: PS4ID.OPTIONS;
    			case LEFT_STICK_CLICK: PS4ID.LEFT_STICK_CLICK;
    			case RIGHT_STICK_CLICK: PS4ID.RIGHT_STICK_CLICK;
    			case LEFT_SHOULDER: PS4ID.L1;
    			case RIGHT_SHOULDER: PS4ID.R1;
    			case DPAD_UP: PS4ID.DPAD_UP;
    			case DPAD_DOWN: PS4ID.DPAD_DOWN;
    			case DPAD_LEFT: PS4ID.DPAD_LEFT;
    			case DPAD_RIGHT: PS4ID.DPAD_RIGHT;
    			case LEFT_TRIGGER: PS4ID.L2;
    			case RIGHT_TRIGGER: PS4ID.R2;
    			case LEFT_STICK_DIGITAL_UP: PS4ID.LEFT_ANALOG_STICK.rawUp;
    			case LEFT_STICK_DIGITAL_DOWN: PS4ID.LEFT_ANALOG_STICK.rawDown;
    			case LEFT_STICK_DIGITAL_LEFT: PS4ID.LEFT_ANALOG_STICK.rawLeft;
    			case LEFT_STICK_DIGITAL_RIGHT: PS4ID.LEFT_ANALOG_STICK.rawRight;
    			case RIGHT_STICK_DIGITAL_UP: PS4ID.RIGHT_ANALOG_STICK.rawUp;
    			case RIGHT_STICK_DIGITAL_DOWN: PS4ID.RIGHT_ANALOG_STICK.rawDown;
    			case RIGHT_STICK_DIGITAL_LEFT: PS4ID.RIGHT_ANALOG_STICK.rawLeft;
    			case RIGHT_STICK_DIGITAL_RIGHT: PS4ID.RIGHT_ANALOG_STICK.rawRight;
    			#if FLX_JOYSTICK_API
    			case LEFT_TRIGGER_FAKE: LEFT_TRIGGER_FAKE;
    			case RIGHT_TRIGGER_FAKE: RIGHT_TRIGGER_FAKE;
    			#end
    			default: super.getRawID(ID);
    		}
    	}
    override function initValues():Void
    	{
    		leftStick = PS4ID.LEFT_ANALOG_STICK;
    		rightStick = PS4ID.RIGHT_ANALOG_STICK;
    		supportsMotion = true;
    		supportsPointer = true;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.input.gamepad.mappings.PS4Mapping.new");
    }
}
