package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GameInput {

    @:noCompletion private static function __getDevice(gamepad:Gamepad):GameInputDevice
    	{
    		if (gamepad == null) return null;

    		if (!__devices.exists(gamepad))
    		{
    			var device = new GameInputDevice(gamepad.guid, gamepad.name);
    			__deviceList.push(device);
    			__devices.set(gamepad, device);
    			numDevices = __deviceList.length;
    		}

    		return __devices.get(gamepad);
    	}
    @:noCompletion private static function __onGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void
    	{
    		var device = __getDevice(gamepad);
    		if (device == null) return;

    		if (device.enabled)
    		{
    			if (!device.__axis.exists(axis))
    			{
    				var control = new GameInputControl(device, "AXIS_" + axis, -1, 1);
    				device.__axis.set(axis, control);
    				device.__controls.push(control);
    			}

    			var control = device.__axis.get(axis);
    			control.value = value;

    			#if openfl_pool_events
    			var changeEvent = Event.__pool.get();
    			changeEvent.type = Event.CHANGE;
    			#else
    			var changeEvent = new Event(Event.CHANGE);
    			#end

    			control.dispatchEvent(changeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(changeEvent);
    			#end
    		}
    	}
    @:noCompletion private static function __onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void
    	{
    		var device = __getDevice(gamepad);
    		if (device == null) return;

    		if (device.enabled)
    		{
    			if (!device.__button.exists(button))
    			{
    				var control = new GameInputControl(device, "BUTTON_" + button, 0, 1);
    				device.__button.set(button, control);
    				device.__controls.push(control);
    			}

    			var control = device.__button.get(button);
    			control.value = 1;

    			#if openfl_pool_events
    			var changeEvent = Event.__pool.get();
    			changeEvent.type = Event.CHANGE;
    			#else
    			var changeEvent = new Event(Event.CHANGE);
    			#end

    			control.dispatchEvent(changeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(changeEvent);
    			#end
    		}
    	}
    @:noCompletion private static function __onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void
    	{
    		var device = __getDevice(gamepad);
    		if (device == null) return;

    		if (device.enabled)
    		{
    			if (!device.__button.exists(button))
    			{
    				var control = new GameInputControl(device, "BUTTON_" + button, 0, 1);
    				device.__button.set(button, control);
    				device.__controls.push(control);
    			}

    			var control = device.__button.get(button);
    			control.value = 0;

    			#if openfl_pool_events
    			var changeEvent = Event.__pool.get();
    			changeEvent.type = Event.CHANGE;
    			#else
    			var changeEvent = new Event(Event.CHANGE);
    			#end

    			control.dispatchEvent(changeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(changeEvent);
    			#end
    		}
    	}
    @:noCompletion private static function __onGamepadConnect(gamepad:Gamepad):Void
    	{
    		var device = __getDevice(gamepad);
    		if (device == null) return;

    		for (instance in __instances)
    		{
    			instance.dispatchEvent(new GameInputEvent(GameInputEvent.DEVICE_ADDED, true, false, device));
    		}
    	}
    @:noCompletion private static function __onGamepadDisconnect(gamepad:Gamepad):Void
    	{
    		var device = __devices.get(gamepad);

    		if (device != null)
    		{
    			if (__devices.exists(gamepad))
    			{
    				__deviceList.remove(__devices.get(gamepad));
    				__devices.remove(gamepad);
    			}

    			numDevices = __deviceList.length;

    			for (instance in __instances)
    			{
    				instance.dispatchEvent(new GameInputEvent(GameInputEvent.DEVICE_REMOVED, true, false, device));
    			}
    		}
    	}
    public function addEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.addEventListener");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.boot");
    }
    public static function getDeviceAt(index:Int):GameInputDevice
    	{
    		if (index >= 0 && index < __deviceList.length)
    		{
    			return __deviceList[index];
    		}

    		return null;
    	}
    public function new()
    	{
    		super();

    		__instances.push(this);
    	}
}
