package openfl.desktop;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeApplication {

    public function exit():Void
    	{
    		AudioManager.shutdown();

    		#if (!macro && lime_cffi)
    		NativeCFFI.lime_application_quit(handle);
    		#end
    	}
    @:noCompletion private function get_activeWindow():NativeWindow
    	{
    		return __activeWindow;
    	}
    @:noCompletion private function get_applicationID():String
    	{
    		return Lib.application.meta.get("packageName");
    	}
    @:noCompletion private function get_isCompiledAOT():Bool
    	{
    		return false;
    	}
    @:noCompletion private static function get_nativeApplication():NativeApplication
    	{
    		if (__nativeApplication == null)
    		{
    			__nativeApplication = new NativeApplication();
    		}

    		return __nativeApplication;
    	}
    @:noCompletion private function get_openedWindows():Array<NativeWindow>
    	{
    		// don't allow the original value to be edited externally
    		return __openedWindows.copy();
    	}
    @:noCompletion private static function get_supportsDefaultApplication():Bool
    	{
    		return false;
    	}
    @:noCompletion private static function get_supportsDockIcon():Bool
    	{
    		return false;
    	}
    @:noCompletion private static function get_supportsMenu():Bool
    	{
    		return false;
    	}
    @:noCompletion private static function get_supportsStartAtLogin():Bool
    	{
    		return false;
    	}
    @:noCompletion private static function get_supportsSystemTrayIcon():Bool
    	{
    		return false;
    	}
    public function isSetAsDefaultApplication(extension:String):Bool
    	{
    		return false;
    	}
    public function new(parent:Application):Void
    	{
    		this.parent = parent;
    		pauseTimer = -1;
    		toggleFullscreen = true;

    		AudioManager.init();

    		#if (ios || android || tvos)
    		Sensor.registerSensor(SensorType.ACCELEROMETER, 0);
    		#end

    		#if (!macro && lime_cffi)
    		handle = NativeCFFI.lime_application_create();
    		#end
    	}
    public function removeAsDefaultApplication(extension:String):Void {}
    public function setAsDefaultApplication(extension:String):Void {}
}
