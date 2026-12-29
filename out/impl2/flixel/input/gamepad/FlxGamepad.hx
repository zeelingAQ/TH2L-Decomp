package flixel.input.gamepad;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGamepad {
    // ---- 字段（成员表实证，50 个）----
    public var model:Dynamic;
    public var attachment:Dynamic;
    public var getButton:Dynamic;
    public var applyAxisFlip:Dynamic;
    public var update:Dynamic;
    public var reset:Dynamic;
    public var destroy:Dynamic;
    public var checkStatus:Dynamic;
    public var checkStatusRaw:Dynamic;
    public var checkButtonArrayState:Dynamic;
    public var checkButtonArrayStateRaw:Dynamic;
    public var anyPressed:Dynamic;
    public var anyPressedRaw:Dynamic;
    public var anyJustPressed:Dynamic;
    public var anyJustPressedRaw:Dynamic;
    public var anyJustReleased:Dynamic;
    public var anyJustReleasedRaw:Dynamic;
    public var firstPressedID:Dynamic;
    public var firstPressedRawID:Dynamic;
    public var firstJustPressedID:Dynamic;
    public var firstJustPressedRawID:Dynamic;
    public var firstJustReleasedID:Dynamic;
    public var firstJustReleasedRawID:Dynamic;
    public var getAxis:Dynamic;
    public var getAxisRaw:Dynamic;
    public var isAxisForAnalogStick:Dynamic;
    public var getAnalogStickByAxis:Dynamic;
    public var getXAxis:Dynamic;
    public var getXAxisRaw:Dynamic;
    public var getYAxis:Dynamic;
    public var getYAxisRaw:Dynamic;
    public var getAnalogAxes:Dynamic;
    public var anyButton:Dynamic;
    public var anyInput:Dynamic;
    public var getAxisValue:Dynamic;
    public var getAnalogXAxisValue:Dynamic;
    public var getAnalogYAxisValue:Dynamic;
    public var getAnalogAxisValueCircular:Dynamic;
    public var getAnalogAxisValueIndependent:Dynamic;
    public var handleAxisMove:Dynamic;
    public var handleAxisMoveSub:Dynamic;
    public var createMappingForModel:Dynamic;
    public var get_name:Dynamic;
    public var set_model:Dynamic;
    public var set_attachment:Dynamic;
    public var get_deadZone:Dynamic;
    public var set_deadZone:Dynamic;
    public var getInputLabel:Dynamic;
    public var toString:Dynamic;
    public var rumble:Dynamic;

    public function anyButton(state:FlxInputState = PRESSED):Bool
    	{
    		for (button in buttons)
    		{
    			if (button != null && button.hasState(state))
    			{
    				return true;
    			}
    		}
    		return false;
    	}
    public function anyInput():Bool
    	{
    		if (anyButton())
    			return true;

    		var numAxis:Int = axis.length;

    		for (i in 0...numAxis)
    		{
    			if (axis[0] != 0)
    			{
    				return true;
    			}
    		}

    		#if FLX_JOYSTICK_API
    		if (ball.x != 0 || ball.y != 0)
    		{
    			return true;
    		}

    		if (hat.x != 0 || hat.y != 0)
    		{
    			return true;
    		}
    		#end

    		return false;
    	}
    public inline function anyJustPressed(IDArray:Array<FlxGamepadInputID>):Bool
    	{
    		return checkButtonArrayState(IDArray, JUST_PRESSED);
    	}
    public inline function anyJustPressedRaw(RawIDArray:Array<Int>):Bool
    	{
    		return checkButtonArrayStateRaw(RawIDArray, JUST_PRESSED);
    	}
    public inline function anyJustReleased(IDArray:Array<FlxGamepadInputID>):Bool
    	{
    		return checkButtonArrayState(IDArray, JUST_RELEASED);
    	}
    public inline function anyJustReleasedRaw(RawIDArray:Array<Int>):Bool
    	{
    		return checkButtonArrayStateRaw(RawIDArray, JUST_RELEASED);
    	}
    public inline function anyPressed(IDArray:Array<FlxGamepadInputID>):Bool
    	{
    		return checkButtonArrayState(IDArray, PRESSED);
    	}
    public inline function anyPressedRaw(RawIDArray:Array<Int>):Bool
    	{
    		return checkButtonArrayStateRaw(RawIDArray, PRESSED);
    	}
    inline function applyAxisFlip(axisValue:Float, axisID:Int):Float
    	{
    		if (mapping.isAxisFlipped(axisID))
    			axisValue *= -1;
    		return axisValue;
    	}
    function checkButtonArrayState(IDArray:Array<FlxGamepadInputID>, Status:FlxInputState):Bool
    	{
    		if (IDArray == null)
    		{
    			return false;
    		}

    		for (code in IDArray)
    		{
    			if (checkStatus(code, Status))
    				return true;
    		}

    		return false;
    	}
    function checkButtonArrayStateRaw(IDArray:Array<Int>, Status:FlxInputState):Bool
    	{
    		if (IDArray == null)
    		{
    			return false;
    		}

    		for (code in IDArray)
    		{
    			if (checkStatusRaw(code, Status))
    				return true;
    		}

    		return false;
    	}
    public inline function checkStatus(ID:FlxGamepadInputID, Status:FlxInputState):Bool
    	{
    		return switch (ID)
    		{
    			case FlxGamepadInputID.ANY: anyButton(Status);
    			case FlxGamepadInputID.NONE: !anyButton(Status);
    			default: checkStatusRaw(mapping.getRawID(ID), Status);
    		}
    	}
    public inline function checkStatusRaw(RawID:Int, Status:FlxInputState):Bool
    	{
    		var button = buttons[RawID];
    		return button != null && button.hasState(Status);
    	}
    function createMappingForModel(model:FlxGamepadModel):FlxGamepadMapping
    	{
    		return switch (model)
    		{
    			case LOGITECH: new LogitechMapping(attachment);
    			case OUYA: new OUYAMapping(attachment);
    			case PS4 | PS5: new PS4Mapping(attachment);
    			case PSVITA: new PSVitaMapping(attachment);
    			case XINPUT: new XInputMapping(attachment);
    			case MAYFLASH_WII_REMOTE: new MayflashWiiRemoteMapping(attachment);
    			case WII_REMOTE: new WiiRemoteMapping(attachment);
    			case MFI: new MFiMapping(attachment);
    			case SWITCH_PRO: new SwitchProMapping(attachment);
    			case SWITCH_JOYCON_LEFT: new SwitchJoyconLeftMapping(attachment);
    			case SWITCH_JOYCON_RIGHT: new SwitchJoyconRightMapping(attachment);
    			// default to XInput if we don't have a mapping for this
    			case _: new XInputMapping(attachment);
    		}
    	}
    public function destroy():Void
    	{
    		connected = false;

    		buttons = null;
    		axis = null;
    		manager = null;

    		#if FLX_JOYSTICK_API
    		hat = FlxDestroyUtil.put(hat);
    		ball = FlxDestroyUtil.put(ball);

    		hat = null;
    		ball = null;
    		#end
    	}
    public inline function firstJustPressedID():FlxGamepadInputID
    	{
    		var id = firstJustPressedRawID();
    		if (id < 0)
    			return id;

    		return mapping.getID(id);
    	}
    public function firstJustPressedRawID():Int
    	{
    		for (button in buttons)
    		{
    			if (button != null && button.justPressed)
    			{
    				return button.ID;
    			}
    		}
    		return -1;
    	}
    public inline function firstJustReleasedID():FlxGamepadInputID
    	{
    		var id = firstJustReleasedRawID();
    		if (id < 0)
    			return id;

    		return mapping.getID(id);
    	}
    public function firstJustReleasedRawID():Int
    	{
    		for (button in buttons)
    		{
    			if (button != null && button.justReleased)
    			{
    				return button.ID;
    			}
    		}
    		return -1;
    	}
    public inline function firstPressedID():FlxGamepadInputID
    	{
    		var id = firstPressedRawID();
    		if (id < 0)
    			return id;

    		return mapping.getID(id);
    	}
    public function firstPressedRawID():Int
    	{
    		for (button in buttons)
    		{
    			if (button != null && button.pressed)
    			{
    				return button.ID;
    			}
    		}
    		return -1;
    	}
    public function getAnalogAxes(AxesButtonID:FlxGamepadInputID):FlxPoint
    	{
    		return FlxPoint.get(getXAxis(AxesButtonID), getYAxis(AxesButtonID));
    	}
    function getAnalogAxisValueCircular(stick:FlxGamepadAnalogStick, axisID:Int):Float
    	{
    		if (stick == null)
    			return 0;
    		var xAxis = getAxisValue(stick.x);
    		var yAxis = getAxisValue(stick.y);

    		var vector = FlxPoint.get(xAxis, yAxis);
    		var length = vector.length;
    		vector.put();

    		if (length > deadZone)
    		{
    			return getAxisValue(axisID);
    		}
    		return 0;
    	}
    function getAnalogAxisValueIndependent(axisID:Int):Float
    	{
    		var axisValue = getAxisValue(axisID);
    		if (Math.abs(axisValue) > deadZone)
    			return axisValue;
    		return 0;
    	}
    inline function getAnalogStickByAxis(AxisIndex:Int):FlxGamepadAnalogStick
    	{
    		var leftStick = mapping.leftStick;
    		var rightStick = mapping.rightStick;

    		if (leftStick != null && AxisIndex == leftStick.x || AxisIndex == leftStick.y)
    			return leftStick;
    		if (rightStick != null && AxisIndex == rightStick.x || AxisIndex == rightStick.y)
    			return rightStick;
    		return null;
    	}
    function getAnalogXAxisValue(stick:FlxGamepadAnalogStick):Float
    	{
    		if (stick == null)
    			return 0;
    		return if (deadZoneMode == CIRCULAR)
    			getAnalogAxisValueCircular(stick, stick.x);
    		else
    			getAnalogAxisValueIndependent(stick.x);
    	}
    function getAnalogYAxisValue(stick:FlxGamepadAnalogStick):Float
    	{
    		if (stick == null)
    			return 0;
    		return if (deadZoneMode == CIRCULAR)
    			getAnalogAxisValueCircular(stick, stick.y);
    		else
    			getAnalogAxisValueIndependent(stick.y);
    	}
    public function getAxis(AxisButtonID:FlxGamepadInputID):Float
    	{
    		#if !FLX_JOYSTICK_API
    		return getAxisRaw(mapping.getRawID(AxisButtonID));
    		#else
    		var fakeAxisRawID:Int = mapping.checkForFakeAxis(AxisButtonID);
    		if (fakeAxisRawID == -1)
    		{
    			// return the regular axis value
    			var rawID = mapping.getRawID(AxisButtonID);
    			return applyAxisFlip(getAxisRaw(rawID), AxisButtonID);
    		}
    		else
    		{
    			// if analog isn't supported for this input, return the correct digital button input instead
    			var btn = getButton(fakeAxisRawID);
    			if (btn == null)
    				return 0;
    			if (btn.pressed)
    				return 1;
    		}
    		return 0;
    		#end
    	}
    public inline function getAxisRaw(RawAxisID:Int):Float
    	{
    		var axisValue = getAxisValue(RawAxisID);
    		if (Math.abs(axisValue) > deadZone)
    		{
    			return axisValue;
    		}
    		return 0;
    	}
    function getAxisValue(AxisID:Int):Float
    	{
    		var axisValue:Float = 0;

    		#if FLX_GAMEINPUT_API
    		if (AxisID == -1)
    		{
    			return 0;
    		}
    		if (_device != null && _device.enabled && FlxMath.inBounds(AxisID, 0, _device.numControls - 1))
    		{
    			axisValue = _device.getControlAt(AxisID).value;
    		}
    		#else
    		if (AxisID < 0 || AxisID >= axis.length)
    		{
    			return 0;
    		}

    		axisValue = axis[AxisID];
    		#end

    		if (isAxisForAnalogStick(AxisID))
    		{
    			axisValue = applyAxisFlip(axisValue, AxisID);
    		}

    		return axisValue;
    	}
    function getButton(RawID:Int):FlxGamepadButton
    	{
    		if (RawID == -1)
    			return null;
    		var gamepadButton:FlxGamepadButton = buttons[RawID];

    		if (gamepadButton == null)
    		{
    			gamepadButton = new FlxGamepadButton(RawID);
    			buttons[RawID] = gamepadButton;
    		}

    		return gamepadButton;
    	}
    public inline function getInputLabel(id:FlxGamepadInputID)
    	{
    		return mapping.getInputLabel(id);
    	}
    public inline function getXAxis(AxesButtonID:FlxGamepadInputID):Float
    	{
    		return getAnalogXAxisValue(mapping.getAnalogStick(AxesButtonID));
    	}
    public inline function getXAxisRaw(Stick:FlxGamepadAnalogStick):Float
    	{
    		return getAnalogXAxisValue(Stick);
    	}
    public inline function getYAxis(AxesButtonID:FlxGamepadInputID):Float
    	{
    		return getYAxisRaw(mapping.getAnalogStick(AxesButtonID));
    	}
    public function getYAxisRaw(Stick:FlxGamepadAnalogStick):Float
    	{
    		return getAnalogYAxisValue(Stick);
    	}
    function get_deadZone():Float
    	{
    		return (manager == null || manager.globalDeadZone == null) ? _deadZone : manager.globalDeadZone;
    	}
    function get_name():String
    	{
    		if (_device == null)
    			return null;
    		return _device.name;
    	}
    function handleAxisMove(axis:Int, newValue:Float, oldValue:Float)
    	{
    		newValue = applyAxisFlip(newValue, axis);
    		oldValue = applyAxisFlip(oldValue, axis);

    		// check to see if we should send digital inputs as well as analog
    		var stick:FlxGamepadAnalogStick = getAnalogStickByAxis(axis);
    		if (stick.mode == ONLY_DIGITAL || stick.mode == BOTH)
    		{
    			handleAxisMoveSub(stick, axis, newValue, oldValue, 1.0);
    			handleAxisMoveSub(stick, axis, newValue, oldValue, -1.0);

    			if (stick.mode == ONLY_DIGITAL)
    			{
    				// still haven't figured out how to suppress the analog inputs properly. Oh well.
    			}
    		}
    	}
    function handleAxisMoveSub(stick:FlxGamepadAnalogStick, axis:Int, value:Float, oldValue:Float, sign:Float = 1.0)
    	{
    		var digitalButton = -1;

    		if (axis == stick.x)
    		{
    			digitalButton = (sign < 0) ? stick.rawLeft : stick.rawRight;
    		}
    		else if (axis == stick.y)
    		{
    			digitalButton = (sign < 0) ? stick.rawUp : stick.rawDown;
    		}

    		var threshold = stick.digitalThreshold;
    		var valueSign = value * sign;
    		var oldValueSign = oldValue * sign;

    		if (valueSign > threshold && oldValueSign <= threshold)
    		{
    			var btn = getButton(digitalButton);
    			if (btn != null)
    				btn.press();
    		}
    		else if (valueSign <= threshold && oldValueSign > threshold)
    		{
    			var btn = getButton(digitalButton);
    			if (btn != null)
    				btn.release();
    		}
    	}
    function isAxisForAnalogStick(AxisIndex:Int):Bool
    	{
    		var leftStick = mapping.leftStick;
    		var rightStick = mapping.rightStick;

    		if (leftStick != null)
    		{
    			if (AxisIndex == leftStick.x || AxisIndex == leftStick.y)
    				return true;
    		}
    		if (rightStick != null)
    		{
    			if (AxisIndex == rightStick.x || AxisIndex == rightStick.y)
    				return true;
    		}
    		return false;
    	}
    public function new(ID:Int, Manager:FlxGamepadManager, ?Model:FlxGamepadModel, ?Attachment:FlxGamepadAttachment)
    	{
    		id = ID;

    		manager = Manager;

    		pressed = new FlxGamepadButtonList(FlxInputState.PRESSED, this);
    		released = new FlxGamepadButtonList(FlxInputState.RELEASED, this);
    		justPressed = new FlxGamepadButtonList(FlxInputState.JUST_PRESSED, this);
    		justReleased = new FlxGamepadButtonList(FlxInputState.JUST_RELEASED, this);
    		analog = new FlxGamepadAnalogList(this);
    		motion = new FlxGamepadMotionValueList(this);
    		pointer = new FlxGamepadPointerValueList(this);

    		if (Model == null)
    		{
    			#if vita
    			Model = PSVITA;
    			#elseif ps4
    			Model = PS4;
    			#elseif xbox1
    			Model = XINPUT;
    			#else
    			Model = XINPUT;
    			#end
    		}

    		if (Attachment == null)
    			Attachment = NONE;

    		model = Model;
    		detectedModel = Model;
    	}
    public function reset():Void
    	{
    		for (button in buttons)
    		{
    			if (button != null)
    			{
    				button.reset();
    			}
    		}

    		var numAxis:Int = axis.length;

    		for (i in 0...numAxis)
    		{
    			axis[i] = 0;
    		}

    		#if FLX_JOYSTICK_API
    		hat.set();
    		ball.set();
    		#end
    	}
    public function rumble():Dynamic {
        throw new haxe.Exception("TODO flixel.input.gamepad.FlxGamepad.rumble");
    }
    function set_attachment(Attachment:FlxGamepadAttachment):FlxGamepadAttachment
    	{
    		attachment = Attachment;
    		mapping.attachment = Attachment;
    		return attachment;
    	}
    inline function set_deadZone(deadZone:Float):Float
    	{
    		return _deadZone = deadZone;
    	}
    function set_model(Model:FlxGamepadModel):FlxGamepadModel
    	{
    		model = Model;
    		mapping = createMappingForModel(model);

    		return model;
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("id", id),
    			LabelValuePair.weak("model", model),
    			LabelValuePair.weak("deadZone", deadZone)
    		]);
    	}
    public function update():Void
    	{
    		#if FLX_GAMEINPUT_API
    		var control:GameInputControl;
    		var button:FlxGamepadButton;

    		if (_device == null)
    			return;

    		for (i in 0..._device.numControls)
    		{
    			control = _device.getControlAt(i);

    			// quick absolute value for analog sticks
    			button = getButton(i);

    			if (isAxisForAnalogStick(i))
    			{
    				handleAxisMove(i, control.value, button.value);
    			}

    			button.value = control.value;

    			var value = Math.abs(control.value);

    			if (value < deadZone)
    			{
    				button.release();
    			}
    			else if (value > deadZone)
    			{
    				button.press();
    			}
    		}
    		#elseif FLX_JOYSTICK_API
    		for (i in 0...axis.length)
    		{
    			// do a reverse axis lookup to get a "fake" RawID and generate a button state object
    			var button = getButton(mapping.axisIndexToRawID(i));
    			if (button != null)
    			{
    				// TODO: account for circular deadzone if an analog stick input is detected?
    				var value = applyAxisFlip(Math.abs(axis[i]), i);
    				if (value > deadZone)
    				{
    					button.press();
    				}
    				else if (value < deadZone)
    				{
    					button.release();
    				}
    			}

    			axisActive = false;
    		}
    		#end

    		for (button in buttons)
    		{
    			if (button != null)
    			{
    				button.update();
    			}
    		}
    	}
}
