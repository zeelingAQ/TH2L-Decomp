package flixel.input.gamepad.mappings;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SwitchJoyconRightMapping {

    override function getID(rawID:SwitchJoyconRightID):FlxGamepadInputID
    	{
    		return switch (rawID)
    		{
    			case SwitchJoyconRightID.A: A;
    			case SwitchJoyconRightID.B: X;
    			case SwitchJoyconRightID.X: B;
    			case SwitchJoyconRightID.Y: Y;
    			case SwitchJoyconRightID.HOME: GUIDE;
    			case SwitchJoyconRightID.PLUS: START;
    			case SwitchJoyconRightID.LEFT_STICK_CLICK: LEFT_STICK_CLICK;
    			case SwitchJoyconRightID.SL: LEFT_SHOULDER;
    			case SwitchJoyconRightID.SR: RIGHT_SHOULDER;
    			case SwitchJoyconRightID.ZR: RIGHT_TRIGGER;
    			case SwitchJoyconRightID.R: EXTRA_0;
    			case id if (id == leftStick.rawUp): LEFT_STICK_DIGITAL_UP;
    			case id if (id == leftStick.rawDown): LEFT_STICK_DIGITAL_DOWN;
    			case id if (id == leftStick.rawLeft): LEFT_STICK_DIGITAL_LEFT;
    			case id if (id == leftStick.rawRight): LEFT_STICK_DIGITAL_RIGHT;
    			case _: NONE;
    		}
    	}
    override function getInputLabel(id:FlxGamepadInputID)
    	{
    		return switch (id)
    		{
    			case A: "a";
    			case B: "x";
    			case X: "b";
    			case Y: "y";
    			case GUIDE: "home";
    			case START: "plus";
    			case LEFT_SHOULDER: "sl";
    			case RIGHT_SHOULDER: "sr";
    			case RIGHT_TRIGGER: "zr";
    			case EXTRA_0: "r";
    			case _: super.getInputLabel(id);
    		}
    	}
    override function getRawID(ID:FlxGamepadInputID):SwitchJoyconRightID
    	{
    		return switch (ID)
    		{
    			case A: SwitchJoyconRightID.A;
    			case B: SwitchJoyconRightID.X;
    			case X: SwitchJoyconRightID.B;
    			case Y: SwitchJoyconRightID.Y;
    			case GUIDE: SwitchJoyconRightID.HOME;
    			case START: SwitchJoyconRightID.PLUS;
    			case LEFT_STICK_CLICK: SwitchJoyconRightID.LEFT_STICK_CLICK;
    			case LEFT_SHOULDER: SwitchJoyconRightID.SL;
    			case RIGHT_SHOULDER: SwitchJoyconRightID.SR;
    			case EXTRA_0: SwitchJoyconRightID.R;
    			case RIGHT_TRIGGER: SwitchJoyconRightID.ZR;
    			case LEFT_STICK_DIGITAL_UP: SwitchJoyconRightID.LEFT_ANALOG_STICK.rawUp;
    			case LEFT_STICK_DIGITAL_DOWN: SwitchJoyconRightID.LEFT_ANALOG_STICK.rawDown;
    			case LEFT_STICK_DIGITAL_LEFT: SwitchJoyconRightID.LEFT_ANALOG_STICK.rawLeft;
    			case LEFT_STICK_DIGITAL_RIGHT: SwitchJoyconRightID.LEFT_ANALOG_STICK.rawRight;
    			#if FLX_JOYSTICK_API
    			case LEFT_TRIGGER_FAKE: LEFT_TRIGGER_FAKE;
    			case RIGHT_TRIGGER_FAKE: RIGHT_TRIGGER_FAKE;
    			#end
    			default: super.getRawID(ID);
    		}
    	}
    override function initValues():Void
    	{
    		leftStick = SwitchJoyconRightID.LEFT_ANALOG_STICK;
    		supportsMotion = true;
    		supportsPointer = false;
    		bottomIsAccept = false;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.input.gamepad.mappings.SwitchJoyconRightMapping.new");
    }
}
