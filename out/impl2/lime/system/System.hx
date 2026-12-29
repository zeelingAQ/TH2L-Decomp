package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class System {
    // ---- 字段（成员表实证，30 个）----
    public var exit:Dynamic;
    public var getDisplayOrientation:Dynamic;
    public var getDisplay:Dynamic;
    public var getTimer:Dynamic;
    public var getPerformanceCounter:Dynamic;
    public var getPerformanceFrequency:Dynamic;
    public var load:Dynamic;
    public var openFile:Dynamic;
    public var openURL:Dynamic;
    public var __copyMissingFields:Dynamic;
    public var __getDirectory:Dynamic;
    public var __parseArguments:Dynamic;
    public var __parseBool:Dynamic;
    public var __registerEntryPoint:Dynamic;
    public var __runProcess:Dynamic;
    public var get_allowScreenTimeout:Dynamic;
    public var set_allowScreenTimeout:Dynamic;
    public var get_applicationDirectory:Dynamic;
    public var get_applicationStorageDirectory:Dynamic;
    public var get_deviceModel:Dynamic;
    public var get_deviceVendor:Dynamic;
    public var get_desktopDirectory:Dynamic;
    public var get_documentsDirectory:Dynamic;
    public var get_endianness:Dynamic;
    public var get_fontsDirectory:Dynamic;
    public var get_numDisplays:Dynamic;
    public var get_platformLabel:Dynamic;
    public var get_platformName:Dynamic;
    public var get_platformVersion:Dynamic;
    public var get_userDirectory:Dynamic;

    public function __copyMissingFields():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.__copyMissingFields");
    }
    public function __getDirectory():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.__getDirectory");
    }
    private static function __parseArguments(attributes:WindowAttributes):Void
    	{
    		// TODO: Handle default arguments, like --window-fps=60

    		var arguments = Sys.args();
    		var stripQuotes = ~/^['"](.*)['"]$/;
    		var equals, argValue, parameters = null;
    		var windowParamPrefix = "--window-";

    		if (arguments != null)
    		{
    			for (argument in arguments)
    			{
    				equals = argument.indexOf("=");

    				if (equals > 0)
    				{
    					argValue = argument.substr(equals + 1);

    					if (stripQuotes.match(argValue))
    					{
    						argValue = stripQuotes.matched(1);
    					}

    					if (parameters == null) parameters = new Map<String, String>();
    					parameters.set(argument.substr(0, equals), argValue);
    				}
    			}
    		}

    		if (parameters != null)
    		{
    			if (attributes.parameters == null) attributes.parameters = {};
    			if (attributes.context == null) attributes.context = {};

    			for (parameter in parameters.keys())
    			{
    				argValue = parameters.get(parameter);

    				if (#if lime_disable_window_override false && #end StringTools.startsWith(parameter, windowParamPrefix))
    				{
    					switch (parameter.substr(windowParamPrefix.length))
    					{
    						case "allow-high-dpi":
    							attributes.allowHighDPI = __parseBool(argValue);
    						case "always-on-top":
    							attributes.alwaysOnTop = __parseBool(argValue);
    						case "antialiasing":
    							attributes.context.antialiasing = Std.parseInt(argValue);
    						case "background":
    							attributes.context.background = (argValue == "" || argValue == "null") ? null : Std.parseInt(argValue);
    						case "borderless":
    							attributes.borderless = __parseBool(argValue);
    						case "colorDepth":
    							attributes.context.colorDepth = Std.parseInt(argValue);
    						case "depth", "depth-buffer":
    							attributes.context.depth = __parseBool(argValue);
    						// case "display": windowConfig.display = Std.parseInt (argValue);
    						case "fullscreen":
    							attributes.fullscreen = __parseBool(argValue);
    						case "hardware":
    							attributes.context.hardware = __parseBool(argValue);
    						case "height":
    							attributes.height = Std.parseInt(argValue);
    						case "hidden":
    							attributes.hidden = __parseBool(argValue);
    						case "maximized":
    							attributes.maximized = __parseBool(argValue);
    						case "minimized":
    							attributes.minimized = __parseBool(argValue);
    						case "render-type", "renderer":
    							attributes.context.type = argValue;
    						case "render-version", "renderer-version":
    							attributes.context.version = argValue;
    						case "resizable":
    							attributes.resizable = __parseBool(argValue);
    						case "stencil", "stencil-buffer":
    							attributes.context.stencil = __parseBool(argValue);
    						// case "title": windowConfig.title = argValue;
    						case "vsync":
    							attributes.context.vsync = __parseBool(argValue);
    						case "width":
    							attributes.width = Std.parseInt(argValue);
    						case "x":
    							attributes.x = Std.parseInt(argValue);
    						case "y":
    							attributes.y = Std.parseInt(argValue);
    						default:
    					}
    				}
    				else if (!Reflect.hasField(attributes.parameters, parameter))
    				{
    					Reflect.setField(attributes.parameters, parameter, argValue);
    				}
    			}
    		}
    	}
    public function __parseBool():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.__parseBool");
    }
    public function __registerEntryPoint():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.__registerEntryPoint");
    }
    public function __runProcess():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.__runProcess");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.boot");
    }
    public static function exit(code:Int):Void
    	{
    		#if ((sys || air) && !macro)
    		if (Application.current != null)
    		{
    			Application.current.onExit.dispatch(code);

    			if (Application.current.onExit.canceled)
    			{
    				return;
    			}
    		}
    		#end

    		#if sys
    		Sys.exit(code);
    		#elseif air
    		NativeApplication.nativeApplication.exit(code);
    		#end
    	}
    public static function getDisplay(id:Int):Display
    	{
    		#if (lime_cffi && !macro)
    		var displayInfo:Dynamic = NativeCFFI.lime_system_get_display(id);

    		if (displayInfo != null)
    		{
    			var display = new Display();
    			display.id = id;
    			#if hl
    			display.name = @:privateAccess String.fromUTF8(displayInfo.name);
    			#else
    			display.name = displayInfo.name;
    			#end
    			display.bounds = new Rectangle(displayInfo.bounds.x, displayInfo.bounds.y, displayInfo.bounds.width, displayInfo.bounds.height);

    			#if ios
    			var tablet = NativeCFFI.lime_system_get_ios_tablet();
    			var scale = Application.current.window.scale;
    			if (!tablet && scale > 2.46)
    			{
    				display.dpi = 401; // workaround for iPhone Plus
    			}
    			else
    			{
    				display.dpi = (tablet ? 132 : 163) * scale;
    			}
    			#elseif android
    			var getDisplayDPI = JNI.createStaticMethod("org/haxe/lime/GameActivity", "getDisplayXDPI", "()D");
    			display.dpi = Math.round(getDisplayDPI());
    			#else
    			display.dpi = displayInfo.dpi;
    			#end

    			display.supportedModes = [];

    			var displayMode;

    			#if hl
    			var supportedModes:hl.NativeArray<Dynamic> = displayInfo.supportedModes;
    			#else
    			var supportedModes:Array<Dynamic> = displayInfo.supportedModes;
    			#end
    			for (mode in supportedModes)
    			{
    				displayMode = new DisplayMode(mode.width, mode.height, mode.refreshRate, mode.pixelFormat);
    				display.supportedModes.push(displayMode);
    			}

    			var mode = displayInfo.currentMode;
    			var currentMode = new DisplayMode(mode.width, mode.height, mode.refreshRate, mode.pixelFormat);

    			for (mode in display.supportedModes)
    			{
    				if (currentMode.pixelFormat == mode.pixelFormat
    					&& currentMode.width == mode.width
    					&& currentMode.height == mode.height
    					&& currentMode.refreshRate == mode.refreshRate)
    				{
    					currentMode = mode;
    					break;
    				}
    			}

    			display.currentMode = currentMode;

    			return display;
    		}
    		#elseif (flash || html5)
    		if (id == 0)
    		{
    			var display = new Display();
    			display.id = 0;
    			display.name = "Generic Display";

    			#if flash
    			display.dpi = Capabilities.screenDPI;
    			display.currentMode = new DisplayMode(Std.int(Capabilities.screenResolutionX), Std.int(Capabilities.screenResolutionY), 60, ARGB32);
    			#elseif (js && html5)
    			// var div = Browser.document.createElement ("div");
    			// div.style.width = "1in";
    			// Browser.document.body.appendChild (div);
    			// var ppi = Browser.document.defaultView.getComputedStyle (div, null).getPropertyValue ("width");
    			// Browser.document.body.removeChild (div);
    			// display.dpi = Std.parseFloat (ppi);
    			display.dpi = 96 * Browser.window.devicePixelRatio;
    			display.currentMode = new DisplayMode(Browser.window.screen.width, Browser.window.screen.height, 60, ARGB32);
    			#end

    			display.supportedModes = [display.currentMode];
    			display.bounds = new Rectangle(0, 0, display.currentMode.width, display.currentMode.height);
    			return display;
    		}
    		#end

    		return null;
    	}
    public function getDisplayOrientation():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.getDisplayOrientation");
    }
    public function getPerformanceCounter():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.getPerformanceCounter");
    }
    public function getPerformanceFrequency():Dynamic {
        throw new haxe.Exception("TODO lime.system.System.getPerformanceFrequency");
    }
    public static function getTimer():Int
    	{
    		#if (kha && !macro)
    		return Std.int(kha.System.time * 1000);
    		#elseif flash
    		return flash.Lib.getTimer();
    		#elseif ((js && !nodejs) || electron)
    		return Std.int(Browser.window.performance.now());
    		#elseif (lime_cffi && !macro)
    		return cast NativeCFFI.lime_system_get_timer();
    		#elseif cpp
    		return Std.int(untyped __global__.__time_stamp() * 1000);
    		#elseif sys
    		return Std.int(Sys.time() * 1000);
    		#else
    		return 0;
    		#end
    	}
    private static function get_allowScreenTimeout():Bool
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_system_get_allow_screen_timeout();
    		#else
    		return true;
    		#end
    	}
    private static function get_applicationDirectory():String
    	{
    		if (__applicationDirectory == null)
    		{
    			__applicationDirectory = __getDirectory(APPLICATION);
    		}

    		return __applicationDirectory;
    	}
    private static function get_applicationStorageDirectory():String
    	{
    		if (__applicationStorageDirectory == null)
    		{
    			__applicationStorageDirectory = __getDirectory(APPLICATION_STORAGE);
    		}

    		return __applicationStorageDirectory;
    	}
    private static function get_desktopDirectory():String
    	{
    		if (__desktopDirectory == null)
    		{
    			__desktopDirectory = __getDirectory(DESKTOP);
    		}

    		return __desktopDirectory;
    	}
    private static function get_deviceModel():String
    	{
    		if (__deviceModel == null)
    		{
    			#if (lime_cffi && !macro && (windows || ios || tvos))
    			#if hl
    			__deviceModel = @:privateAccess String.fromUTF8(NativeCFFI.lime_system_get_device_model());
    			#else
    			__deviceModel = NativeCFFI.lime_system_get_device_model();
    			#end
    			#elseif android
    			var manufacturer:String = JNI.createStaticField("android/os/Build", "MANUFACTURER", "Ljava/lang/String;").get();
    			var model:String = JNI.createStaticField("android/os/Build", "MODEL", "Ljava/lang/String;").get();
    			if (manufacturer != null && model != null)
    			{
    				if (StringTools.startsWith(model.toLowerCase(), manufacturer.toLowerCase()))
    				{
    					model = StringTools.trim(model.substr(manufacturer.length));
    					while (StringTools.startsWith(model, "-"))
    					{
    						model = StringTools.trim(model.substr(1));
    					}
    				}
    				__deviceModel = model;
    			}
    			#elseif mac
    			__deviceModel = __runProcess("sysctl", ["-n", "hw.model"]);
    			#elseif linux
    			__deviceModel = __runProcess("cat", ["/sys/devices/virtual/dmi/id/sys_vendor"]);
    			#end
    		}

    		return __deviceModel;
    	}
    private static function get_deviceVendor():String
    	{
    		if (__deviceVendor == null)
    		{
    			#if (lime_cffi && !macro && windows && !html5)
    			#if hl
    			__deviceVendor = @:privateAccess String.fromUTF8(NativeCFFI.lime_system_get_device_vendor());
    			#else
    			__deviceVendor = NativeCFFI.lime_system_get_device_vendor();
    			#end
    			#elseif android
    			var vendor:String = JNI.createStaticField("android/os/Build", "MANUFACTURER", "Ljava/lang/String;").get();
    			if (vendor != null)
    			{
    				__deviceVendor = vendor.charAt(0).toUpperCase() + vendor.substr(1);
    			}
    			#elseif (ios || mac || tvos)
    			__deviceVendor = "Apple";
    			#elseif linux
    			__deviceVendor = __runProcess("cat", ["/sys/devices/virtual/dmi/id/product_name"]);
    			#end
    		}

    		return __deviceVendor;
    	}
    private static function get_documentsDirectory():String
    	{
    		if (__documentsDirectory == null)
    		{
    			__documentsDirectory = __getDirectory(DOCUMENTS);
    		}

    		return __documentsDirectory;
    	}
    private static function get_endianness():Endian
    	{
    		if (__endianness == null)
    		{
    			#if (ps3 || wiiu || flash)
    			__endianness = BIG_ENDIAN;
    			#else
    			var arrayBuffer = new ArrayBuffer(2);
    			var uint8Array = new UInt8Array(arrayBuffer);
    			var uint16array = new UInt16Array(arrayBuffer);
    			uint8Array[0] = 0xAA;
    			uint8Array[1] = 0xBB;
    			if (uint16array[0] == 0xAABB) __endianness = BIG_ENDIAN;
    			else
    				__endianness = LITTLE_ENDIAN;
    			#end
    		}

    		return __endianness;
    	}
    private static function get_fontsDirectory():String
    	{
    		if (__fontsDirectory == null)
    		{
    			__fontsDirectory = __getDirectory(FONTS);
    		}

    		return __fontsDirectory;
    	}
    private static function get_numDisplays():Int
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_system_get_num_displays();
    		#else
    		return 1;
    		#end
    	}
    private static function get_platformLabel():String
    	{
    		if (__platformLabel == null)
    		{
    			#if (lime_cffi && !macro && windows && !html5)
    			#if hl
    			var label:String = @:privateAccess String.fromUTF8(NativeCFFI.lime_system_get_platform_label());
    			#else
    			var label:String = NativeCFFI.lime_system_get_platform_label();
    			#end
    			if (label != null) __platformLabel = StringTools.trim(label);
    			#elseif linux
    			__platformLabel = __runProcess("lsb_release", ["-ds"]);
    			#else
    			var name = System.platformName;
    			var version = System.platformVersion;
    			if (name != null && version != null) __platformLabel = name + " " + version;
    			else if (name != null) __platformLabel = name;
    			#end
    		}

    		return __platformLabel;
    	}
    private static function get_platformName():String
    	{
    		if (__platformName == null)
    		{
    			#if windows
    			__platformName = "Windows";
    			#elseif mac
    			__platformName = "macOS";
    			#elseif linux
    			__platformName = __runProcess("lsb_release", ["-is"]);
    			#elseif ios
    			__platformName = "iOS";
    			#elseif android
    			__platformName = "Android";
    			#elseif air
    			__platformName = "AIR";
    			#elseif flash
    			__platformName = "Flash Player";
    			#elseif tvos
    			__platformName = "tvOS";
    			#elseif tizen
    			__platformName = "Tizen";
    			#elseif blackberry
    			__platformName = "BlackBerry";
    			#elseif firefox
    			__platformName = "Firefox";
    			#elseif webos
    			__platformName = "webOS";
    			#elseif nodejs
    			__platformName = "Node.js";
    			#elseif js
    			__platformName = "HTML5";
    			#end
    		}

    		return __platformName;
    	}
    private static function get_platformVersion():String
    	{
    		if (__platformVersion == null)
    		{
    			#if (lime_cffi && !macro && windows && !html5)
    			#if hl
    			__platformVersion = @:privateAccess String.fromUTF8(NativeCFFI.lime_system_get_platform_version());
    			#else
    			__platformVersion = NativeCFFI.lime_system_get_platform_version();
    			#end
    			#elseif android
    			var release = JNI.createStaticField("android/os/Build$VERSION", "RELEASE", "Ljava/lang/String;").get();
    			var api = JNI.createStaticField("android/os/Build$VERSION", "SDK_INT", "I").get();
    			if (release != null && api != null) __platformVersion = release + " (API " + api + ")";
    			#elseif (lime_cffi && !macro && (ios || tvos))
    			__platformVersion = NativeCFFI.lime_system_get_platform_version();
    			#elseif mac
    			__platformVersion = __runProcess("sw_vers", ["-productVersion"]);
    			#elseif linux
    			__platformVersion = __runProcess("lsb_release", ["-rs"]);
    			#elseif flash
    			__platformVersion = Capabilities.version;
    			#end
    		}

    		return __platformVersion;
    	}
    private static function get_userDirectory():String
    	{
    		if (__userDirectory == null)
    		{
    			__userDirectory = __getDirectory(USER);
    		}

    		return __userDirectory;
    	}
    public static inline function load(library:String, method:String, args:Int = 0, lazy:Bool = false):Dynamic
    	{
    		#if !macro
    		return CFFI.load(library, method, args, lazy);
    		#else
    		return null;
    		#end
    	}
    public static function openFile(path:String):Void
    	{
    		if (path != null)
    		{
    			#if (sys && windows)
    			Sys.command("start", ["", path]);
    			#elseif mac
    			Sys.command("/usr/bin/open", [path]);
    			#elseif linux
    			Sys.command("/usr/bin/xdg-open", [path]);
    			#elseif (js && html5)
    			Browser.window.open(path, "_blank");
    			#elseif flash
    			Lib.getURL(new URLRequest(path), "_blank");
    			#elseif android
    			var openFile = JNI.createStaticMethod("org/haxe/lime/GameActivity", "openFile", "(Ljava/lang/String;)V");
    			openFile(path);
    			#elseif (lime_cffi && !macro)
    			NativeCFFI.lime_system_open_file(path);
    			#end
    		}
    	}
    public static function openURL(url:String, target:String = "_blank"):Void
    	{
    		if (url != null)
    		{
    			#if desktop
    			openFile(url);
    			#elseif (js && html5)
    			Browser.window.open(url, target);
    			#elseif flash
    			Lib.getURL(new URLRequest(url), target);
    			#elseif android
    			var openURL = JNI.createStaticMethod("org/haxe/lime/GameActivity", "openURL", "(Ljava/lang/String;Ljava/lang/String;)V");
    			openURL(url, target);
    			#elseif (lime_cffi && !macro)
    			NativeCFFI.lime_system_open_url(url, target);
    			#end
    		}
    	}
    private static function set_allowScreenTimeout(value:Bool):Bool
    	{
    		#if (lime_cffi && !macro)
    		return NativeCFFI.lime_system_set_allow_screen_timeout(value);
    		#else
    		return true;
    		#end
    	}
}
