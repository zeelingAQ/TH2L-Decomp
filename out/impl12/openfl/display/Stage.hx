package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Stage {
    // ---- 字段（成员表实证，5 个）----
    public var frameRate:Dynamic;
    public var height:Dynamic;
    public var width:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;

    public function __broadcastEvent():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__broadcastEvent");
    }
    public function __createRenderer():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__createRenderer");
    }
    @:noCompletion private function __dispatchEvent(event:Event):Bool
    	{
    		var result:Bool;
    		if (__uncaughtErrorEvents.__enabled)
    		{
    			try
    			{
    				result = this.__dispatchEvent(event);
    			}
    			catch (e:Dynamic)
    			{
    				__handleError(e);
    				result = false;
    			}
    		}
    		else
    		{
    			result = this.__dispatchEvent(event);
    		}
    		return result;
    	}
    @:noCompletion private function __dispatchPendingMouseEvent():Void
    	{
    		if (__pendingMouseEvent)
    		{
    			__onMouse(MouseEvent.MOUSE_MOVE, __pendingMouseX, __pendingMouseY, 0);
    			__pendingMouseEvent = false;
    		}
    		else if (__mouseOverTarget != null)
    		{
    			// to perfectly match flash's behavior, we should probably do a
    			// full __hitTest() here instead. however, this is still
    			// significantly better than what we had before, and we should
    			// probably test the performance of a full __hitTest() before
    			// switching to it.
    			if (__mouseOverTarget.__transformDirty || __mouseOverTarget.stage == null || !__mouseOverTarget.visible || !__mouseOverTarget.mouseEnabled)
    			{
    				__onMouse(null, __untransformedMouseX, __untransformedMouseY, 0);
    			}
    			else
    			{
    				var current:DisplayObjectContainer = __mouseOverTarget.parent;
    				while (current != null)
    				{
    					// parents get mostly similar checks to __mouseOverTarget,
    					// but switch to mouseChildren instead of mouseEnabled.
    					if (current.__transformDirty || current.stage == null || !current.visible || !current.mouseChildren)
    					{
    						__onMouse(null, __untransformedMouseX, __untransformedMouseY, 0);
    						break;
    					}
    					current = current.parent;
    				}
    			}
    		}
    	}
    public function __dispatchStack():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__dispatchStack");
    }
    @:noCompletion private function __dispatchTarget(target:EventDispatcher, event:Event):Bool
    	{
    		if (__uncaughtErrorEvents.__enabled)
    		{
    			try
    			{
    				return target.__dispatchEvent(event);
    			}
    			catch (e:Dynamic)
    			{
    				__handleError(e);
    				return false;
    			}
    		}
    		else
    		{
    			return target.__dispatchEvent(event);
    		}
    	}
    public function __drag():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__drag");
    }
    public function __getInteractive():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__getInteractive");
    }
    public function __globalToLocal():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__globalToLocal");
    }
    public function __handleError():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__handleError");
    }
    public function __onKey():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onKey");
    }
    public function __onLimeCreateWindow():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeCreateWindow");
    }
    @:noCompletion private function __onLimeGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void
    	{
    		if (__uncaughtErrorEvents.__enabled)
    		{
    			try
    			{
    				GameInput.__onGamepadAxisMove(gamepad, axis, value);
    			}
    			catch (e:Dynamic)
    			{
    				__handleError(e);
    			}
    		}
    		else
    		{
    			GameInput.__onGamepadAxisMove(gamepad, axis, value);
    		}
    	}
    public function onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadConnect(gamepad:Gamepad):Void;
    	public function onGamepadDisconnect(gamepad:Gamepad):Void;
    	public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void;
    	public function onJoystickButtonDown(joystick:Joystick, button:Int):Void;
    	public function onJoystickButtonUp(joystick:Joystick, button:Int):Void;
    	public function onJoystickConnect(joystick:Joystick):Void;
    	public function onJoystickDisconnect(joystick:Joystick):Void;
    	public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void;
    	public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, value:Float):Void;
    	public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onModuleExit(code:Int):Void;
    	public function onMouseDown(x:Float, y:Float, button:Int):Void;
    	public function onMouseMove(x:Float, y:Float):Void;
    	public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    @:noCompletion private function __onLimeGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void
    	{
    		if (__uncaughtErrorEvents.__enabled)
    		{
    			try
    			{
    				GameInput.__onGamepadButtonUp(gamepad, button);
    			}
    			catch (e:Dynamic)
    			{
    				__handleError(e);
    			}
    		}
    		else
    		{
    			GameInput.__onGamepadButtonUp(gamepad, button);
    		}
    	}
    public function __onLimeGamepadConnect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeGamepadConnect");
    }
    public function onGamepadDisconnect(gamepad:Gamepad):Void;
    	public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void;
    	public function onJoystickButtonDown(joystick:Joystick, button:Int):Void;
    	public function onJoystickButtonUp(joystick:Joystick, button:Int):Void;
    	public function onJoystickConnect(joystick:Joystick):Void;
    	public function onJoystickDisconnect(joystick:Joystick):Void;
    	public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void;
    	public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, value:Float):Void;
    	public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onModuleExit(code:Int):Void;
    	public function onMouseDown(x:Float, y:Float, button:Int):Void;
    	public function onMouseMove(x:Float, y:Float):Void;
    	public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function __onLimeKeyDown():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeKeyDown");
    }
    public function __onLimeKeyUp():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeKeyUp");
    }
    public function __onLimeModuleExit():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeModuleExit");
    }
    public function __onLimeMouseDown():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeMouseDown");
    }
    public function __onLimeMouseMove():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeMouseMove");
    }
    public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function __onLimeMouseUp():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeMouseUp");
    }
    public function __onLimeMouseWheel():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeMouseWheel");
    }
    public function __onLimeRender():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeRender");
    }
    public function onRenderContextLost():Void;
    	public function onRenderContextRestored(context:RenderContext):Void;
    	public function render(context:RenderContext):Void;
    	public function onGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void;
    	public function onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadConnect(gamepad:Gamepad):Void;
    	public function onGamepadDisconnect(gamepad:Gamepad):Void;
    	public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void;
    	public function onJoystickButtonDown(joystick:Joystick, button:Int):Void;
    	public function onJoystickButtonUp(joystick:Joystick, button:Int):Void;
    	public function onJoystickConnect(joystick:Joystick):Void;
    	public function onJoystickDisconnect(joystick:Joystick):Void;
    	public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void;
    	public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, value:Float):Void;
    	public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onModuleExit(code:Int):Void;
    	public function onMouseDown(x:Float, y:Float, button:Int):Void;
    	public function onMouseMove(x:Float, y:Float):Void;
    	public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function onRenderContextRestored(context:RenderContext):Void;
    	public function render(context:RenderContext):Void;
    	public function onGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void;
    	public function onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadConnect(gamepad:Gamepad):Void;
    	public function onGamepadDisconnect(gamepad:Gamepad):Void;
    	public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void;
    	public function onJoystickButtonDown(joystick:Joystick, button:Int):Void;
    	public function onJoystickButtonUp(joystick:Joystick, button:Int):Void;
    	public function onJoystickConnect(joystick:Joystick):Void;
    	public function onJoystickDisconnect(joystick:Joystick):Void;
    	public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void;
    	public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, value:Float):Void;
    	public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onModuleExit(code:Int):Void;
    	public function onMouseDown(x:Float, y:Float, button:Int):Void;
    	public function onMouseMove(x:Float, y:Float):Void;
    	public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    @:noCompletion private function __onLimeTextEdit(window:Window, text:String, start:Int, length:Int):Void
    	{
    		// if (this.window == null || this.window != window) return;
    	}
    public function __onLimeTextInput():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeTextInput");
    }
    public function __onLimeTouchCancel():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeTouchCancel");
    }
    public function __onLimeTouchEnd():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeTouchEnd");
    }
    @:noCompletion private function __onLimeTouchMove(touch:Touch):Void
    	{
    		__onTouch(TouchEvent.TOUCH_MOVE, touch, __primaryTouch == touch);
    	}
    public function __onLimeTouchStart():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeTouchStart");
    }
    public function __onLimeUpdate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeUpdate");
    }
    public function __onLimeWindowActivate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowActivate");
    }
    public function __onLimeWindowClose():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowClose");
    }
    public function __onLimeWindowCreate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowCreate");
    }
    public function __onLimeWindowDeactivate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowDeactivate");
    }
    @:noCompletion private function __onLimeWindowDropFile(window:Window, file:String):Void {}
    @:noCompletion private function __onLimeWindowEnter(window:Window):Void
    	{
    		// if (this.window == null || this.window != window) return;
    	}
    public function __onLimeWindowExpose():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowExpose");
    }
    public function __onLimeWindowFocusIn():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowFocusIn");
    }
    public function __onLimeWindowFocusOut():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowFocusOut");
    }
    public function __onLimeWindowFullscreen():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowFullscreen");
    }
    public function __onLimeWindowLeave():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowLeave");
    }
    public function __onLimeWindowMinimize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowMinimize");
    }
    @:noCompletion private function __onLimeWindowMove(window:Window, x:Float, y:Float):Void
    	{
    		// if (this.window == null || this.window != window) return;
    	}
    public function __onLimeWindowResize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowResize");
    }
    public function __onLimeWindowRestore():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onLimeWindowRestore");
    }
    public function __onMouse():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onMouse");
    }
    public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function __onTouch():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__onTouch");
    }
    private function __registerLimeModule(application:LimeApplication):Void;
    	private function __unregisterLimeModule(application:LimeApplication):Void;
    	public function onRenderContextLost():Void;
    	public function onRenderContextRestored(context:RenderContext):Void;
    	public function render(context:RenderContext):Void;
    	public function onGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void;
    	public function onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadConnect(gamepad:Gamepad):Void;
    	public function onGamepadDisconnect(gamepad:Gamepad):Void;
    	public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void;
    	public function onJoystickButtonDown(joystick:Joystick, button:Int):Void;
    	public function onJoystickButtonUp(joystick:Joystick, button:Int):Void;
    	public function onJoystickConnect(joystick:Joystick):Void;
    	public function onJoystickDisconnect(joystick:Joystick):Void;
    	public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void;
    	public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, value:Float):Void;
    	public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onModuleExit(code:Int):Void;
    	public function onMouseDown(x:Float, y:Float, button:Int):Void;
    	public function onMouseMove(x:Float, y:Float):Void;
    	public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function __render():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__render");
    }
    @:noCompletion private function __renderAfterEvent():Void
    	{
    		var contextStage = __contextStage;
    		#if (cpp || hl || neko)
    		// TODO: should Lime have a public API to force rendering?
    		window.__backend.render();
    		#end
    		__contextStage = context3D != null ? this : null;
    		var cancelled = __render(window.context);
    		#if (cpp || hl || neko)
    		if (!cancelled)
    		{
    			window.__backend.contextFlip();
    		}
    		#end
    		__endContext(contextStage);
    	}
    public function __resize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__resize");
    }
    public function __setLogicalSize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__setLogicalSize");
    }
    public function __startDrag():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__startDrag");
    }
    @:noCompletion private function __stopDrag(sprite:Sprite):Void
    	{
    		__dragBounds = null;
    		__dragObject = null;
    	}
    private function __unregisterLimeModule(application:LimeApplication):Void;
    	public function onRenderContextLost():Void;
    	public function onRenderContextRestored(context:RenderContext):Void;
    	public function render(context:RenderContext):Void;
    	public function onGamepadAxisMove(gamepad:Gamepad, axis:GamepadAxis, value:Float):Void;
    	public function onGamepadButtonDown(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadButtonUp(gamepad:Gamepad, button:GamepadButton):Void;
    	public function onGamepadConnect(gamepad:Gamepad):Void;
    	public function onGamepadDisconnect(gamepad:Gamepad):Void;
    	public function onJoystickAxisMove(joystick:Joystick, axis:Int, value:Float):Void;
    	public function onJoystickButtonDown(joystick:Joystick, button:Int):Void;
    	public function onJoystickButtonUp(joystick:Joystick, button:Int):Void;
    	public function onJoystickConnect(joystick:Joystick):Void;
    	public function onJoystickDisconnect(joystick:Joystick):Void;
    	public function onJoystickHatMove(joystick:Joystick, hat:Int, position:JoystickHatPosition):Void;
    	public function onJoystickTrackballMove(joystick:Joystick, trackball:Int, value:Float):Void;
    	public function onKeyDown(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onKeyUp(keyCode:KeyCode, modifier:KeyModifier):Void;
    	public function onModuleExit(code:Int):Void;
    	public function onMouseDown(x:Float, y:Float, button:Int):Void;
    	public function onMouseMove(x:Float, y:Float):Void;
    	public function onMouseMoveRelative(x:Float, y:Float):Void;
    	public function onMouseUp(x:Float, y:Float, button:Int):Void;
    	public function onMouseWheel(deltaX:Float, deltaY:Float):Void;
    	public function onPreloadComplete():Void;
    	public function onPreloadProgress(loaded:Int, total:Int):Void;
    	public function onTextEdit(text:String, start:Int, length:Int):Void;
    	public function onTextInput(text:String):Void;
    	public function onTouchMove(touch:Touch):Void;
    	public function onTouchEnd(touch:Touch):Void;
    	public function onTouchStart(touch:Touch):Void;
    	public function onWindowActivate():Void;
    	public function onWindowClose():Void;
    	public function onWindowCreate():Void;
    	public function onWindowDeactivate():Void;
    	public function onWindowDropFile(file:String):Void;
    	public function onWindowEnter():Void;
    	public function onWindowFocusIn():Void;
    	public function onWindowFocusOut():Void;
    	public function onWindowFullscreen():Void;
    	public function onWindowLeave():Void;
    	public function onWindowMinimize():Void;
    	public function onWindowMove(x:Float, y:Float):Void;
    	public function onWindowResize(width:Int, height:Int):Void;
    	public function onWindowRestore():Void;
    	public function update(deltaTime:Int):Void;

    	#if (haxe_ver >= 4.3)
    	private function get_align():StageAlign;
    	private function get_allowsFullScreen():Bool;
    	private function get_allowsFullScreenInteractive():Bool;
    	private function get_browserZoomFactor():Float;
    	private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function __update():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.__update");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Stage.boot");
    }
    private function get_color():UInt;
    	private function get_colorCorrection():ColorCorrection;
    	private function get_colorCorrectionSupport():ColorCorrectionSupport;
    	private function get_constructor():Dynamic;
    	private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function get_contentsScaleFactor():Float;
    	private function get_displayContextInfo():String;
    	private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function get_displayState():StageDisplayState;
    	private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function get_focus():InteractiveObject;
    	private function get_frameRate():Float;
    	private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function get_frameRate():Dynamic {
        return frameRate;
    }
    private function get_fullScreenHeight():UInt;
    	private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function get_fullScreenSourceRect():Rectangle;
    	private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function get_fullScreenWidth():UInt;
    	private function get_mouseLock():Bool;
    	private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    @:noCompletion private function get_mouseX():Float
    	{
    		return __mouseX;
    	}
    @:noCompletion private function get_mouseY():Float
    	{
    		return __mouseY;
    	}
    private function get_quality():StageQuality;
    	private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function get_scaleMode():StageScaleMode;
    	private function get_showDefaultContextMenu():Bool;
    	private function get_softKeyboardRect():Rectangle;
    	private function get_stage3Ds():Vector<Stage3D>;
    	private function get_stageFocusRect():Bool;
    	private function get_stageHeight():Int;
    	private function get_stageVideos():Vector<flash.media.StageVideo>;
    	private function get_stageWidth():Int;
    	private function get_wmodeGPU():Bool;
    	private function set_align(value:StageAlign):StageAlign;
    	private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    @:noCompletion private function get_tabEnabled():Bool
    	{
    		return false;
    	}
    @:noCompletion private function get_tabIndex():Int
    	{
    		return -1;
    	}
    public function invalidate():Void
    	{
    		__invalidated = true;

    		// TODO: Should this not mark as dirty?
    		__renderDirty = true;
    	}
    public function localToGlobal(pos:Point):Point
    	{
    		return pos.clone();
    	}
    public function new(#if commonjs width:Dynamic = 0, height:Dynamic = 0, color:Null<Int> = null, documentClass:Class<Dynamic> = null,
    		windowAttributes:Dynamic = null #else window:Window, color:Null<Int> = null #end)
    	{
    		#if hxtelemetry
    		Telemetry.__initialize();
    		#end

    		super();

    		__drawableType = STAGE;
    		this.name = null;

    		__color = 0xFFFFFFFF;
    		__colorSplit = [0xFF, 0xFF, 0xFF];
    		__colorString = "#FFFFFF";
    		__contentsScaleFactor = 1;
    		__currentTabOrderIndex = 0;
    		__deltaTime = 0;
    		__displayState = NORMAL;
    		__mouseX = 0;
    		__mouseY = 0;
    		__untransformedMouseX = 0;
    		__untransformedMouseY = 0;
    		__lastClickTime = 0;
    		__logicalWidth = 0;
    		__logicalHeight = 0;
    		__displayMatrix = new Matrix();
    		__displayRect = new Rectangle();
    		__renderDirty = true;

    		stage3Ds = new Vector();
    		for (i in 0...#if mobile 2 #else 4 #end)
    		{
    			stage3Ds.push(new Stage3D(this));
    		}

    		this.stage = this;
    		__root = this;

    		align = StageAlign.TOP_LEFT;
    		allowsFullScreen = true;
    		allowsFullScreenInteractive = true;
    		__quality = StageQuality.HIGH;
    		__scaleMode = StageScaleMode.NO_SCALE;
    		showDefaultContextMenu = true;
    		softKeyboardRect = new Rectangle();
    		stageFocusRect = true;

    		#if (mac || ios || tvos)
    		__macKeyboard = true;
    		#elseif (js && html5)
    		__macKeyboard = untyped #if haxe4 js.Syntax.code #else __js__ #end ("/AppleWebKit/.test (navigator.userAgent) && /Mobile\\/\\w+/.test (navigator.userAgent) || /Mac/.test (navigator.platform)");
    		#end

    		__clearBeforeRender = true;
    		__forceRender = false;
    		__stack = [];
    		__rollOutStack = [];
    		__mouseOutStack = [];
    		__touchData = new Map<Int, TouchData>();

    		if (Lib.current.__loaderInfo == null)
    		{
    			Lib.current.__loaderInfo = LoaderInfo.create(null);
    			Lib.current.__loaderInfo.content = Lib.current;
    		}

    		// TODO: Do not rely on Lib.current
    		__uncaughtErrorEvents = Lib.current.__loaderInfo.uncaughtErrorEvents;

    		#if commonjs
    		if (windowAttributes == null) windowAttributes = {};
    		var app:OpenFLApplication = null;

    		if (!Math.isNaN(width))
    		{
    			var resizable = (width == 0 && width == 0);

    			#if (js && html5)
    			if (windowAttributes.element != null)
    			{
    				element = windowAttributes.element;
    			}
    			else
    			{
    				element = Browser.document.createElement("div");
    			}

    			if (resizable)
    			{
    				element.style.width = "100%";
    				element.style.height = "100%";
    			}
    			#else
    			element = null;
    			#end

    			windowAttributes.width = width;
    			windowAttributes.height = height;
    			windowAttributes.element = element;
    			windowAttributes.resizable = resizable;

    			windowAttributes.stage = this;

    			if (!Reflect.hasField(windowAttributes, "context")) windowAttributes.context = {};
    			var contextAttributes = windowAttributes.context;
    			if (Reflect.hasField(windowAttributes, "renderer"))
    			{
    				var type = Std.string(windowAttributes.renderer);
    				if (type == "webgl1")
    				{
    					contextAttributes.type = RenderContextType.WEBGL;
    					contextAttributes.version = "1";
    				}
    				else if (type == "webgl2")
    				{
    					contextAttributes.type = RenderContextType.WEBGL;
    					contextAttributes.version = "2";
    				}
    				else
    				{
    					Reflect.setField(contextAttributes, "type", windowAttributes.renderer);
    				}
    			}
    			if (!Reflect.hasField(contextAttributes, "stencil")) contextAttributes.stencil = true;
    			if (!Reflect.hasField(contextAttributes, "depth")) contextAttributes.depth = true;
    			if (!Reflect.hasField(contextAttributes, "background")) contextAttributes.background = null;

    			app = new OpenFLApplication();
    			window = app.createWindow(windowAttributes);

    			this.color = color;
    		}
    		else
    		{
    			this.window = cast width;
    			this.color = height;
    		}
    		#else
    		this.application = window.application;
    		this.window = window;
    		this.color = color;
    		#end

    		__contentsScaleFactor = window.scale;
    		__wasFullscreen = window.fullscreen;

    		__resize();

    		if (Lib.current.stage == null)
    		{
    			stage.__addChild(Lib.current);
    		}

    		#if commonjs
    		if (documentClass != null)
    		{
    			DisplayObject.__initStage = this;
    			var sprite:Sprite = cast Type.createInstance(documentClass, []);
    			// __addChild (sprite); // done by init stage
    			sprite.dispatchEvent(new Event(Event.ADDED_TO_STAGE, false, false));
    		}

    		if (app != null)
    		{
    			app.addModule(this);
    			app.exec();
    		}

    		Lib.current.__loaderInfo.dispatchEvent(new openfl.events.Event(openfl.events.Event.INIT));
    		Lib.current.__loaderInfo.dispatchEvent(new openfl.events.Event(openfl.events.Event.COMPLETE));
    		#end
    	}
    private function set_color(value:UInt):UInt;
    	private function set_colorCorrection(value:ColorCorrection):ColorCorrection;
    	private function set_constructor(value:Dynamic):Dynamic;
    	private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function set_displayState(value:StageDisplayState):StageDisplayState;
    	private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    private function set_focus(value:InteractiveObject):InteractiveObject;
    	private function set_frameRate(value:Float):Float;
    	private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function set_frameRate(v:Dynamic):Dynamic {
        return frameRate = v;
    }
    private function set_fullScreenSourceRect(value:Rectangle):Rectangle;
    	private function set_mouseLock(value:Bool):Bool;
    	private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    private function set_quality(value:StageQuality):StageQuality;
    	private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    @:noCompletion private function set_rotation(value:Float):Float
    	{
    		return 0;
    	}
    private function set_scaleMode(value:StageScaleMode):StageScaleMode;
    	private function set_showDefaultContextMenu(value:Bool):Bool;
    	private function set_stageFocusRect(value:Bool):Bool;
    	private function set_stageHeight(value:Int):Int;
    	private function set_stageWidth(value:Int):Int;
    	#if air
    	private static function get_supportsOrientationChange():Bool;
    	private function get_autoOrients():Bool;
    	private function get_deviceOrientation():StageOrientation;
    	private function get_nativeWindow():NativeWindow;
    	private function get_orientation():StageOrientation;
    	private function get_supportedOrientations():Vector<StageOrientation>;
    	private function get_vsyncEnabled():Bool;
    	private function set_autoOrients(value:Bool):Bool;
    	private function set_vsyncEnabled(value:Bool):Bool;
    	#end
    	#end
    	#if (mute || mute_sound)
    	private static function __init__():Void
    	{
    		flash.media.SoundMixer.soundTransform = new flash.media.SoundTransform(0);
    	}
    @:noCompletion private function set_scaleX(value:Float):Float
    	{
    		return 0;
    	}
    @:noCompletion private function set_scaleY(value:Float):Float
    	{
    		return 0;
    	}
    @:noCompletion private function set_tabEnabled(value:Bool):Bool
    	{
    		throw new IllegalOperationError("Error: The Stage class does not implement this property or method.");
    	}
    @:noCompletion private function set_tabIndex(value:Int):Int
    	{
    		throw new IllegalOperationError("Error: The Stage class does not implement this property or method.");
    	}
    @:noCompletion private function set_transform(value:Transform):Transform
    	{
    		return this.transform;
    	}
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
    public function set_x(v:Dynamic):Dynamic {
        return x = v;
    }
    public function set_y(v:Dynamic):Dynamic {
        return y = v;
    }
}
