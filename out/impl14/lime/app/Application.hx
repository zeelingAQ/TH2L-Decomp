package lime.app;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Application {
    // ---- 字段（成员表实证，3 个）----
    public var preloader:Dynamic;
    public var window:Dynamic;
    public var windows:Dynamic;

    @:noCompletion private function __addWindow(window:Window):Void
    	{
    		if (window != null)
    		{
    			__windows.push(window);
    			__windowByID.set(window.id, window);

    			window.onClose.add(__onWindowClose.bind(window), false, -10000);

    			if (__window == null)
    			{
    				__window = window;

    				window.onActivate.add(onWindowActivate);
    				window.onRenderContextLost.add(onRenderContextLost);
    				window.onRenderContextRestored.add(onRenderContextRestored);
    				window.onDeactivate.add(onWindowDeactivate);
    				window.onDropFile.add(onWindowDropFile);
    				window.onEnter.add(onWindowEnter);
    				window.onExpose.add(onWindowExpose);
    				window.onFocusIn.add(onWindowFocusIn);
    				window.onFocusOut.add(onWindowFocusOut);
    				window.onFullscreen.add(onWindowFullscreen);
    				window.onKeyDown.add(onKeyDown);
    				window.onKeyUp.add(onKeyUp);
    				window.onLeave.add(onWindowLeave);
    				window.onMinimize.add(onWindowMinimize);
    				window.onMouseDown.add(onMouseDown);
    				window.onMouseMove.add(onMouseMove);
    				window.onMouseMoveRelative.add(onMouseMoveRelative);
    				window.onMouseUp.add(onMouseUp);
    				window.onMouseWheel.add(onMouseWheel);
    				window.onMove.add(onWindowMove);
    				window.onRender.add(render);
    				window.onResize.add(onWindowResize);
    				window.onRestore.add(onWindowRestore);
    				window.onTextEdit.add(onTextEdit);
    				window.onTextInput.add(onTextInput);

    				onWindowCreate();
    			}

    			onCreateWindow.dispatch(window);
    		}
    	}
    @:noCompletion override private function __checkForAllWindowsClosed():Void
    	{
    		if (__windows.length > 0)
    		{
    			return;
    		}
    		#if ((sys || air) && (!flash_doc_gen || air_doc_gen))
    		if (!NativeApplication.nativeApplication.autoExit)
    		{
    			return;
    		}
    		#end
    		#if (!flash && sys && (!flash_doc_gen || air_doc_gen))
    		#if (openfl_pool_events && !flash)
    		var exitingEvent = Event.__pool.get();
    		exitingEvent.type = Event.EXITING;
    		exitingEvent.cancelable = true;
    		#else
    		var exitingEvent = new Event(Event.EXITING, false, true);
    		#end

    		var result = NativeApplication.nativeApplication.dispatchEvent(exitingEvent);

    		#if (openfl_pool_events && !flash)
    		Event.__pool.release(exitingEvent);
    		#end

    		if (!result)
    		{
    			return;
    		}
    		#end
    		this.__checkForAllWindowsClosed();
    	}
    public function createWindow(attributes:WindowAttributes):Window
    	{
    		var window = __createWindow(attributes);
    		__addWindow(window);
    		return window;
    	}
    @:noCompletion private function __onGamepadConnect(gamepad:Gamepad):Void
    	{
    		onGamepadConnect(gamepad);

    		gamepad.onAxisMove.add(onGamepadAxisMove.bind(gamepad));
    		gamepad.onButtonDown.add(onGamepadButtonDown.bind(gamepad));
    		gamepad.onButtonUp.add(onGamepadButtonUp.bind(gamepad));
    		gamepad.onDisconnect.add(onGamepadDisconnect.bind(gamepad));
    	}
    public function onJoystickConnect(joystick:Joystick):Void {}
    @:noCompletion private function __onModuleExit(code:Int):Void
    	{
    		__backend.exit();
    	}
    @:noCompletion private function __onWindowClose(window:Window):Void
    	{
    		if (this.window == window)
    		{
    			onWindowClose();
    		}

    		__removeWindow(window);
    	}
    @:noCompletion private function __registerLimeModule(application:Application):Void
    	{
    		application.onUpdate.add(update);
    		application.onExit.add(onModuleExit, false, 0);
    		application.onExit.add(__onModuleExit, false, 0);

    		for (gamepad in Gamepad.devices)
    		{
    			__onGamepadConnect(gamepad);
    		}

    		Gamepad.onConnect.add(__onGamepadConnect);

    		for (joystick in Joystick.devices)
    		{
    			__onJoystickConnect(joystick);
    		}

    		Joystick.onConnect.add(__onJoystickConnect);

    		Touch.onCancel.add(onTouchCancel);
    		Touch.onStart.add(onTouchStart);
    		Touch.onMove.add(onTouchMove);
    		Touch.onEnd.add(onTouchEnd);
    	}
    @:noCompletion private function __removeWindow(window:Window):Void
    	{
    		if (window != null && __windowByID.exists(window.id))
    		{
    			if (__window == window)
    			{
    				__window = null;
    			}

    			__windows.remove(window);
    			__windowByID.remove(window.id);
    			window.close();

    			if (__windows.length == 0)
    			{
    				#if !lime_doc_gen
    				System.exit(0);
    				#end
    			}
    		}
    	}
    @:noCompletion private function __unregisterLimeModule(application:Application):Void
    	{
    		application.onUpdate.remove(update);
    		application.onExit.remove(__onModuleExit);
    		application.onExit.remove(onModuleExit);

    		Gamepad.onConnect.remove(__onGamepadConnect);
    		Joystick.onConnect.remove(__onJoystickConnect);
    		Touch.onCancel.remove(onTouchCancel);
    		Touch.onStart.remove(onTouchStart);
    		Touch.onMove.remove(onTouchMove);
    		Touch.onEnd.remove(onTouchEnd);

    		onModuleExit(0);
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
        return preloader;
    }
    public function get_window():Dynamic {
        return window;
    }
    public function get_windows():Dynamic {
        return windows;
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
    public function onGamepadConnect(gamepad:Gamepad):Void {}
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
    public function onMouseMove(x:Float, y:Float):Void {}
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
    public function onTouchCancel(touch:Touch):Void {}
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
    public function onWindowDropFile(file:String):Void {}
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
    public function onWindowMove(x:Float, y:Float):Void {}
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
    public function render(context:RenderContext):Void {}
    public function update():Dynamic {
        throw new haxe.Exception("TODO lime.app.Application.update");
    }
}
