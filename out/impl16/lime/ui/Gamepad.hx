package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Gamepad {

    @:noCompletion private static function __connect(id:Int):Void
    	{
    		if (!devices.exists(id))
    		{
    			var gamepad = new Gamepad(id);
    			devices.set(id, gamepad);
    			onConnect.dispatch(gamepad);
    		}
    	}
    @:noCompletion private static function __disconnect(id:Int):Void
    	{
    		var gamepad = devices.get(id);
    		if (gamepad != null) gamepad.connected = false;
    		devices.remove(id);
    		if (gamepad != null) gamepad.onDisconnect.dispatch();
    	}
    public static function addMappings(mappings:Array<String>):Void
    	{
    		#if (lime_cffi && !macro)
    		#if hl
    		var _mappings = new hl.NativeArray<String>(mappings.length);
    		for (i in 0...mappings.length)
    			_mappings[i] = mappings[i];
    		var mappings = _mappings;
    		#end
    		NativeCFFI.lime_gamepad_add_mappings(mappings);
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Gamepad.boot");
    }
    @:noCompletion private inline function get_guid():String
    	{
    		#if (lime_cffi && !macro)
    		#if hl
    		return @:privateAccess String.fromUTF8(NativeCFFI.lime_gamepad_get_device_guid(this.id));
    		#else
    		return NativeCFFI.lime_gamepad_get_device_guid(this.id);
    		#end
    		#elseif (js && html5)
    		var devices = Joystick.__getDeviceData();
    		return devices[this.id].id;
    		#else
    		return null;
    		#end
    	}
    @:noCompletion private inline function get_name():String
    	{
    		#if (lime_cffi && !macro)
    		return CFFI.stringValue(NativeCFFI.lime_gamepad_get_device_name(this.id));
    		#elseif (js && html5)
    		return __jsGamepad.id;
    		#else
    		return null;
    		#end
    	}
    public function new(id:Int)
    	{
    		this.id = id;
    		connected = true;
    	}
    public inline function rumble(lowFrequencyRumble:Float, highFrequencyRumble:Float, duration:Int):Void
    	{
    		#if (lime_cffi && !macro)
    		NativeCFFI.lime_gamepad_rumble(this.id, lowFrequencyRumble, highFrequencyRumble, duration);
    		#elseif (js && html5)
    		var actuator:Dynamic = (untyped __jsGamepad.vibrationActuator) ? untyped __jsGamepad.vibrationActuator
    			: (untyped __jsGamepad.hapticActuators) ? untyped __jsGamepad.hapticActuators[0]
    			: null;
    		if (actuator == null) return;

    		if (untyped actuator.playEffect)
    		{
    			untyped actuator.playEffect("dual-rumble", {
    				duration: duration,
    				strongMagnitude: lowFrequencyRumble,
    				weakMagnitude: highFrequencyRumble
    			});
    		}
    		else if (untyped actuator.pulse)
    		{
    			untyped actuator.pulse(lowFrequencyRumble, duration);
    		}
    		#else
    		return;
    		#end
    	}
}
