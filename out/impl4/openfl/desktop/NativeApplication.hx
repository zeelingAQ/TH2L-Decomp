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
    public function get_activeWindow():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_activeWindow");
    }
    public function get_applicationID():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_applicationID");
    }
    public function get_isCompiledAOT():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_isCompiledAOT");
    }
    public function get_nativeApplication():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_nativeApplication");
    }
    public function get_openedWindows():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_openedWindows");
    }
    public function get_supportsDefaultApplication():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_supportsDefaultApplication");
    }
    public function get_supportsDockIcon():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_supportsDockIcon");
    }
    public function get_supportsMenu():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_supportsMenu");
    }
    public function get_supportsStartAtLogin():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_supportsStartAtLogin");
    }
    public function get_supportsSystemTrayIcon():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.get_supportsSystemTrayIcon");
    }
    public function isSetAsDefaultApplication():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.isSetAsDefaultApplication");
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
    public function removeAsDefaultApplication():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.removeAsDefaultApplication");
    }
    public function setAsDefaultApplication():Dynamic {
        throw new haxe.Exception("TODO openfl.desktop.NativeApplication.setAsDefaultApplication");
    }
}
