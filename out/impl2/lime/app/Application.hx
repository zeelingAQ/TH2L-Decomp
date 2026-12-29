package lime.app;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Application {
    // ---- 字段（成员表实证，74 个）----
    public var preloader:Dynamic;
    public var window:Dynamic;
    public var windows:Dynamic;
    public var addModule:Dynamic;
    public var createWindow:Dynamic;
    public var exec:Dynamic;
    public var onGamepadAxisMove:Dynamic;
    public var onGamepadButtonDown:Dynamic;
    public var onGamepadButtonUp:Dynamic;
    public var onGamepadConnect:Dynamic;
    public var onGamepadDisconnect:Dynamic;
    public var onJoystickAxisMove:Dynamic;
    public var onJoystickButtonDown:Dynamic;
    public var onJoystickButtonUp:Dynamic;
    public var onJoystickConnect:Dynamic;
    public var onJoystickDisconnect:Dynamic;
    public var onJoystickHatMove:Dynamic;
    public var onJoystickTrackballMove:Dynamic;
    public var onKeyDown:Dynamic;
    public var onKeyUp:Dynamic;
    public var onModuleExit:Dynamic;
    public var onMouseDown:Dynamic;
    public var onMouseMove:Dynamic;
    public var onMouseMoveRelative:Dynamic;
    public var onMouseUp:Dynamic;
    public var onMouseWheel:Dynamic;
    public var onPreloadComplete:Dynamic;
    public var onPreloadProgress:Dynamic;
    public var onRenderContextLost:Dynamic;
    public var onRenderContextRestored:Dynamic;
    public var onTextEdit:Dynamic;
    public var onTextInput:Dynamic;
    public var onTouchCancel:Dynamic;
    public var onTouchEnd:Dynamic;
    public var onTouchMove:Dynamic;
    public var onTouchStart:Dynamic;
    public var onWindowActivate:Dynamic;
    public var onWindowClose:Dynamic;
    public var onWindowCreate:Dynamic;
    public var onWindowDeactivate:Dynamic;
    public var onWindowDropFile:Dynamic;
    public var onWindowEnter:Dynamic;
    public var onWindowExpose:Dynamic;
    public var onWindowFocusIn:Dynamic;
    public var onWindowFocusOut:Dynamic;
    public var onWindowFullscreen:Dynamic;
    public var onWindowLeave:Dynamic;
    public var onWindowMove:Dynamic;
    public var onWindowMinimize:Dynamic;
    public var onWindowResize:Dynamic;
    public var onWindowRestore:Dynamic;
    public var removeModule:Dynamic;
    public var render:Dynamic;
    public var update:Dynamic;
    public var __addWindow:Dynamic;
    public var __createWindow:Dynamic;
    public var __registerLimeModule:Dynamic;
    public var __removeWindow:Dynamic;
    public var __checkForAllWindowsClosed:Dynamic;
    public var __onGamepadConnect:Dynamic;
    public var __onJoystickConnect:Dynamic;
    public var __onModuleExit:Dynamic;
    public var __onWindowClose:Dynamic;
    public var __unregisterLimeModule:Dynamic;
    public var get_preloader:Dynamic;
    public var get_window:Dynamic;
    public var get_windows:Dynamic;
    public var get_deviceOrientation:Dynamic;
    public var __registerLimeModule:Dynamic;
    public var __unregisterLimeModule:Dynamic;
    public var createWindow:Dynamic;
    public var exec:Dynamic;
    public var __checkForAllWindowsClosed:Dynamic;
    public var __onModuleExit:Dynamic;

    public function __addWindow():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__addWindow");
    }
    public function __checkForAllWindowsClosed():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__checkForAllWindowsClosed");
    }
    public function __createWindow():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__createWindow");
    }
    public function __onGamepadConnect():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__onGamepadConnect");
    }
    public function __onJoystickConnect():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__onJoystickConnect");
    }
    public function __onModuleExit():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__onModuleExit");
    }
    public function __onWindowClose():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__onWindowClose");
    }
    public function __registerLimeModule():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__registerLimeModule");
    }
    public function __removeWindow():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__removeWindow");
    }
    public function __unregisterLimeModule():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.__unregisterLimeModule");
    }
    public function addModule(module:IModule):Void
    	{
    		module.__registerLimeModule(this);
    		modules.push(module);
    	}
    public function createWindow(attributes:WindowAttributes):Window
    	{
    		var window = __createWindow(attributes);
    		__addWindow(window);
    		return window;
    	}
    public function exec():Int
    	{
    		Application.current = this;

    		return __backend.exec();
    	}
    public function get_deviceOrientation():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.get_deviceOrientation");
    }
    public function get_preloader():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.get_preloader");
    }
    public function get_window():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.get_window");
    }
    public function get_windows():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.get_windows");
    }
    public function new()
    	{
    		super();

    		if (Application.current == null)
    		{
    			Application.current = this;
    		}

    		meta = new Map();
    		modules = new Array();
    		__windowByID = new Map();
    		__windows = new Array();

    		__backend = new ApplicationBackend(this);

    		__registerLimeModule(this);

    		__preloader = new Preloader();
    		__preloader.onProgress.add(onPreloadProgress);
    		__preloader.onComplete.add(onPreloadComplete);
    	}
    public function onGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void {}
    public function onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void {}
    public function onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void {}
    public function onGamepadConnect():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onGamepadConnect");
    }
    public function onGamepadDisconnect(gamepad:Gamepad):Void {}
    public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void {}
    public function onJoystickButtonDown(joystick:Joystick, button:Int):Void {}
    public function onJoystickButtonUp(joystick:Joystick, button:Int):Void {}
    public function onJoystickConnect(joystick:Joystick):Void {}
    public function onJoystickDisconnect(joystick:Joystick):Void {}
    public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void {}
    public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, x:Float, y:Float):Void {}
    public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void {}
    public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void {}
    public function onModuleExit():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onModuleExit");
    }
    public function onMouseDown(x:Float, y:Float, button:MouseButton):Void {}
    public function onMouseMove():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onMouseMove");
    }
    public function onMouseMoveRelative(x:Float, y:Float):Void {}
    public function onMouseUp(x:Float, y:Float, button:MouseButton):Void {}
    public function onMouseWheel(deltaX:Float, deltaY:Float, deltaMode:MouseWheelMode):Void {}
    public function onPreloadComplete():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onPreloadComplete");
    }
    public function onPreloadProgress(loaded:Int, total:Int):Void {}
    public function onRenderContextLost():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onRenderContextLost");
    }
    public function onRenderContextRestored(context:RenderContext):Void {}
    public function onTextEdit(text:String, start:Int, length:Int):Void {}
    public function onTextInput():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onTextInput");
    }
    public function onTouchCancel():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onTouchCancel");
    }
    public function onTouchEnd():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onTouchEnd");
    }
    public function onTouchMove():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onTouchMove");
    }
    public function onTouchStart():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onTouchStart");
    }
    public function onWindowActivate():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowActivate");
    }
    public function onWindowClose():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowClose");
    }
    public function onWindowCreate():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowCreate");
    }
    public function onWindowDeactivate():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowDeactivate");
    }
    public function onWindowDropFile():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowDropFile");
    }
    public function onWindowEnter():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowEnter");
    }
    public function onWindowExpose():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowExpose");
    }
    public function onWindowFocusIn():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowFocusIn");
    }
    public function onWindowFocusOut():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowFocusOut");
    }
    public function onWindowFullscreen():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowFullscreen");
    }
    public function onWindowLeave():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowLeave");
    }
    public function onWindowMinimize():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowMinimize");
    }
    public function onWindowMove():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowMove");
    }
    public function onWindowResize(width:Int, height:Int):Void {}
    public function onWindowRestore():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.onWindowRestore");
    }
    public function removeModule(module:IModule):Void
    	{
    		if (module != null)
    		{
    			module.__unregisterLimeModule(this);
    			modules.remove(module);
    		}
    	}
    public function render():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.render");
    }
    public function update():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.update");
    }
}
