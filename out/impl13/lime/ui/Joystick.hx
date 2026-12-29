package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Joystick {

    @:noCompletion private static function __connect(id:Int):Void
    	{
    		if (!devices.exists(id))
    		{
    			var joystick = new Joystick(id);
    			devices.set(id, joystick);
    			onConnect.dispatch(joystick);
    		}
    	}
    @:noCompletion private static function __disconnect(id:Int):Void
    	{
    		var joystick = devices.get(id);
    		if (joystick != null) joystick.connected = false;
    		devices.remove(id);
    		if (joystick != null) joystick.onDisconnect.dispatch();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.boot");
    }
    @:noCompletion private inline function get_guid():String
    	{
    		#if (lime_cffi && !macro)
    		#if hl
    		return @:privateAccess String.fromUTF8(NativeCFFI.lime_joystick_get_device_guid(this.id));
    		#else
    		return NativeCFFI.lime_joystick_get_device_guid(this.id);
    		#end
    		#elseif (js && html5)
    		var devices = __getDeviceData();
    		return devices[this.id].id;
    		#else
    		return null;
    		#end
    	}
    @:noCompletion private inline function get_name():String
    	{
    		#if (lime_cffi && !macro)
    		#if hl
    		return @:privateAccess String.fromUTF8(NativeCFFI.lime_joystick_get_device_name(this.id));
    		#else
    		return NativeCFFI.lime_joystick_get_device_name(this.id);
    		#end
    		#elseif (js && html5)
    		var devices = __getDeviceData();
    		return devices[this.id].id;
    		#else
    		return null;
    		#end
    	}
    @:noCompletion private inline function get_numAxes():Int
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_joystick_get_num_axes(this.id);
    		#elseif (js && html5)
    		var devices = __getDeviceData();
    		return devices[this.id].axes.length;
    		#else
    		return 0;
    		#end
    	}
    @:noCompletion private inline function get_numButtons():Int
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_joystick_get_num_buttons(this.id);
    		#elseif (js && html5)
    		var devices = __getDeviceData();
    		return devices[this.id].buttons.length;
    		#else
    		return 0;
    		#end
    	}
    @:noCompletion private inline function get_numHats():Int
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_joystick_get_num_hats(this.id);
    		#else
    		return 0;
    		#end
    	}
    @:noCompletion private inline function get_numTrackballs():Int
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_joystick_get_num_trackballs(this.id);
    		#else
    		return 0;
    		#end
    	}
    public function new(id:Int)
    	{
    		this.id = id;
    		connected = true;
    	}
}
