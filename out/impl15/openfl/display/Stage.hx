package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Stage {
    // ---- 字段（成员表实证，5 个）----
    public var frameRate:Dynamic;
    public var height:Dynamic;
    public var width:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;

    @:noCompletion private function __broadcastEvent(event:Event):Void
    	{
    		if (DisplayObject.__broadcastEvents.exists(event.type))
    		{
    			var dispatchers = DisplayObject.__broadcastEvents.get(event.type);

    			for (dispatcher in dispatchers)
    			{
    				// An object on no stage gets the event once, from the first stage
    				if (dispatcher.stage == this || (dispatcher.stage == null && __broadcastsOffStage()))
    				{
    					if (__uncaughtErrorEvents.__enabled)
    					{
    						try
    						{
    							dispatcher.__dispatch(event);
    						}
    						catch (e:Dynamic)
    						{
    							__handleError(e);
    						}
    					}
    					else
    					{
    						dispatcher.__dispatch(event);
    					}
    				}
    			}
    		}
    	}
    @:noCompletion private function __createRenderer():Void
    	{
    		#if lime
    		var windowWidth = Std.int(window.width * window.scale);
    		var windowHeight = Std.int(window.height * window.scale);

    		switch (window.context.type)
    		{
    			case OPENGL, OPENGLES, WEBGL:
    				#if (!disable_cffi && (!html5 || !canvas))
    				context3D = new Context3D(this);
    				#if openfl_dpi_aware
    				context3D.configureBackBuffer(windowWidth, windowHeight, 0, true, true, true);
    				#else
    				var unscaledWindowWidth = Std.int(window.width);
    				var unscaledWindowHeight = Std.int(window.height);
    				context3D.configureBackBuffer(unscaledWindowWidth, unscaledWindowHeight, 0, true, true, true);
    				#end
    				context3D.present();
    				__renderer = new OpenGLRenderer(context3D);
    				#end

    			case CANVAS:
    				#if (js && html5)
    				__renderer = new CanvasRenderer(window.context.canvas2D);
    				#end

    			case DOM:
    				#if (js && html5)
    				__renderer = new DOMRenderer(window.context.dom);
    				#end

    			case CAIRO:
    				#if lime_cairo
    				__renderer = new CairoRenderer(window.context.cairo);
    				#end

    			default:
    		}

    		if (__renderer != null)
    		{
    			__renderer.__allowSmoothing = (quality != LOW);
    			#if (js && html5 && dom && !openfl_disable_hdpi)
    			__renderer.__pixelRatio = Browser.window.devicePixelRatio;
    			#else
    			__renderer.__pixelRatio = #if openfl_disable_hdpi 1 #else window.scale #end;
    			#end
    			__renderer.__worldTransform = __displayMatrix;
    			__renderer.__stage = this;

    			__renderer.__resize(windowWidth, windowHeight);
    		}
    		#end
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
    @:noCompletion private function __dispatchStack(event:Event, stack:Array<DisplayObject>):Void
    	{
    		// TODO: Prevent repetition
    		if (__uncaughtErrorEvents.__enabled)
    		{
    			try
    			{
    				var target:DisplayObject;
    				var length = stack.length;

    				if (length == 0)
    				{
    					event.eventPhase = EventPhase.AT_TARGET;
    					target = cast event.target;
    					target.__dispatch(event);
    				}
    				else
    				{
    					event.eventPhase = EventPhase.CAPTURING_PHASE;
    					event.target = stack[stack.length - 1];

    					if (event.target == this)
    					{
    						// special case: even when the stage is the target, it
    						// dispatches for both CAPTURING_PHASE and AT_TARGET.
    						target = cast event.target;
    						target.__dispatch(event);
    					}
    					else
    					{
    						for (i in 0...length - 1)
    						{
    							stack[i].__dispatch(event);

    							if (event.__isCanceled)
    							{
    								return;
    							}
    						}
    					}

    					event.eventPhase = EventPhase.AT_TARGET;
    					target = cast event.target;
    					target.__dispatch(event);

    					if (event.__isCanceled)
    					{
    						return;
    					}

    					if (event.bubbles)
    					{
    						event.eventPhase = EventPhase.BUBBLING_PHASE;
    						var i = length - 2;

    						while (i >= 0)
    						{
    							stack[i].__dispatch(event);

    							if (event.__isCanceled)
    							{
    								return;
    							}

    							i--;
    						}
    					}
    				}
    			}
    			catch (e:Dynamic)
    			{
    				__handleError(e);
    			}
    		}
    		else
    		{
    			var target:DisplayObject;
    			var length = stack.length;

    			if (length == 0)
    			{
    				event.eventPhase = EventPhase.AT_TARGET;
    				target = cast event.target;
    				target.__dispatch(event);
    			}
    			else
    			{
    				event.eventPhase = EventPhase.CAPTURING_PHASE;
    				event.target = stack[stack.length - 1];

    				for (i in 0...length - 1)
    				{
    					stack[i].__dispatch(event);

    					if (event.__isCanceled)
    					{
    						return;
    					}
    				}

    				event.eventPhase = EventPhase.AT_TARGET;
    				target = cast event.target;
    				target.__dispatch(event);

    				if (event.__isCanceled)
    				{
    					return;
    				}

    				if (event.bubbles)
    				{
    					event.eventPhase = EventPhase.BUBBLING_PHASE;
    					var i = length - 2;

    					while (i >= 0)
    					{
    						stack[i].__dispatch(event);

    						if (event.__isCanceled)
    						{
    							return;
    						}

    						i--;
    					}
    				}
    			}
    		}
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
    @:noCompletion private function __drag(mouse:Point):Void
    	{
    		var parent = __dragObject.parent;
    		if (parent != null)
    		{
    			parent.__getWorldTransform().__transformInversePoint(mouse);
    		}

    		var x = mouse.x + __dragOffsetX;
    		var y = mouse.y + __dragOffsetY;

    		if (__dragBounds != null)
    		{
    			if (x < __dragBounds.x)
    			{
    				x = __dragBounds.x;
    			}
    			else if (x > __dragBounds.right)
    			{
    				x = __dragBounds.right;
    			}

    			if (y < __dragBounds.y)
    			{
    				y = __dragBounds.y;
    			}
    			else if (y > __dragBounds.bottom)
    			{
    				y = __dragBounds.bottom;
    			}
    		}

    		__dragObject.x = x;
    		__dragObject.y = y;
    	}
    @:noCompletion private override function __getInteractive(stack:Array<DisplayObject>):Bool
    	{
    		if (stack != null)
    		{
    			stack.push(this);
    		}

    		return true;
    	}
    @:noCompletion private override function __globalToLocal(global:Point, local:Point):Point
    	{
    		if (global != local)
    		{
    			local.copyFrom(global);
    		}

    		return local;
    	}
    @:noCompletion private function __handleError(e:Dynamic):Void
    	{
    		var event = new UncaughtErrorEvent(UncaughtErrorEvent.UNCAUGHT_ERROR, true, true, e);

    		Lib.current.__loaderInfo.uncaughtErrorEvents.dispatchEvent(event);

    		if (!event.__preventDefault)
    		{
    			Log.println(CallStack.toString(CallStack.exceptionStack()));
    			Log.println(Std.string(e));

    			#if (cpp && !cppia)
    			untyped __cpp__("throw e");
    			#elseif neko
    			neko.Lib.rethrow(e);
    			#elseif js
    			try
    			{
    				#if (haxe >= "4.1.0")
    				var exc = e;
    				#else
    				var exc = @:privateAccess haxe.CallStack.lastException;
    				#end
    				if (exc != null && Reflect.hasField(exc, "stack") && exc.stack != null && exc.stack != "")
    				{
    					untyped #if haxe4 js.Syntax.code #else __js__ #end ("console.log")(exc.stack);
    					e.stack = exc.stack;
    				}
    				else
    				{
    					var msg = CallStack.toString(CallStack.callStack());
    					untyped #if haxe4 js.Syntax.code #else __js__ #end ("console.log")(msg);
    				}
    			}
    			catch (e2:Dynamic) {}
    			untyped #if haxe4 js.Syntax.code #else __js__ #end ("throw e");
    			#elseif cs
    			throw e;
    			// cs.Lib.rethrow (e);
    			#elseif hl
    			hl.Api.rethrow(e);
    			#else
    			throw e;
    			#end
    		}
    	}
    @:noCompletion private function __onKey(type:String, keyCode:KeyCode, modifier:KeyModifier):Void
    	{
    		__dispatchPendingMouseEvent();

    		MouseEvent.__altKey = modifier.altKey;
    		MouseEvent.__commandKey = modifier.metaKey;
    		MouseEvent.__controlKey = modifier.ctrlKey;
    		MouseEvent.__ctrlKey = __macKeyboard ? (modifier.ctrlKey || modifier.metaKey) : modifier.ctrlKey;
    		MouseEvent.__shiftKey = modifier.shiftKey;

    		var stack = new Array<DisplayObject>();

    		if (__focus == null)
    		{
    			__getInteractive(stack);
    		}
    		else
    		{
    			__focus.__getInteractive(stack);
    		}

    		if (stack.length > 0)
    		{
    			var keyLocation = Keyboard.__getKeyLocation(keyCode);
    			var keyCode = Keyboard.__convertKeyCode(keyCode);
    			var charCode = Keyboard.__getCharCode(keyCode, modifier.shiftKey, modifier.capsLock);

    			if (type == KeyboardEvent.KEY_UP && (keyCode == Keyboard.SPACE || keyCode == Keyboard.ENTER) && (__focus is Sprite))
    			{
    				var sprite = cast(__focus, Sprite);
    				if (sprite.buttonMode && sprite.focusRect == true)
    				{
    					var localPoint = Point.__pool.get();
    					var targetPoint = Point.__pool.get();
    					targetPoint.x = __mouseX;
    					targetPoint.y = __mouseY;

    					#if openfl_pool_events
    					var clickEvent = MouseEvent.__pool.get();
    					clickEvent.type = MouseEvent.CLICK;
    					clickEvent.stageX = __mouseX;
    					clickEvent.stageY = __mouseY;
    					var local = sprite.__globalToLocal(targetPoint, localPoint);
    					clickEvent.localX = local.x;
    					clickEvent.localY = local.y;
    					clickEvent.target = sprite;
    					#else
    					var clickEvent = MouseEvent.__create(MouseEvent.CLICK, 0, 0, __mouseX, __mouseY, sprite.__globalToLocal(targetPoint, localPoint), sprite);
    					#end

    					__dispatchStack(clickEvent, stack);

    					if (clickEvent.__updateAfterEventFlag)
    					{
    						__renderAfterEvent();
    					}

    					#if openfl_pool_events
    					MouseEvent.__pool.release(clickEvent);
    					#end

    					Point.__pool.release(targetPoint);
    					Point.__pool.release(localPoint);
    				}
    			}

    			// Flash Player events are not cancelable, should we make only some events (like APP_CONTROL_BACK) cancelable?

    			var event = new KeyboardEvent(type, true, true, charCode, keyCode, keyLocation,
    				__macKeyboard ? (modifier.ctrlKey || modifier.metaKey) : modifier.ctrlKey, modifier.altKey, modifier.shiftKey, modifier.ctrlKey,
    				modifier.metaKey);

    			stack.reverse();
    			__dispatchStack(event, stack);

    			if (event.__preventDefault)
    			{
    				if (type == KeyboardEvent.KEY_DOWN)
    				{
    					window.onKeyDown.cancel();
    				}
    				else
    				{
    					window.onKeyUp.cancel();
    				}
    			}
    			else
    			{
    				if (type == KeyboardEvent.KEY_DOWN && keyCode == Keyboard.TAB)
    				{
    					var tabStack = new Array<InteractiveObject>();

    					__tabTest(tabStack);

    					var nextIndex = -1;
    					var nextObject:InteractiveObject = null;
    					var nextOffset = modifier.shiftKey ? -1 : 1;

    					if (tabStack.length > 1)
    					{
    						ArraySort.sort(tabStack, function(a, b)
    						{
    							return a.tabIndex - b.tabIndex;
    						});

    						if (tabStack[tabStack.length - 1].tabIndex != -1)
    						{
    							// if some tabIndices aren't equal to -1, remove all
    							// of the ones that are
    							var i = 0;
    							while (i < tabStack.length)
    							{
    								if (tabStack[i].tabIndex > -1)
    								{
    									if (i > 0) tabStack.splice(0, i);
    									break;
    								}

    								i++;
    							}
    						}

    						if (focus != null)
    						{
    							var current = focus;
    							var index = tabStack.indexOf(current);
    							while (index == -1 && current != null)
    							{
    								// if the current focus is not in the tab stack,
    								// try to find the nearest object in the display
    								// list that is in the stack
    								var currentParent = current.parent;
    								if (currentParent != null && currentParent.tabChildren)
    								{
    									var currentIndex = currentParent.__children.indexOf(current);
    									if (currentIndex == -1)
    									{
    										current = currentParent;
    										continue;
    									}
    									var i = currentIndex + nextOffset;
    									while (modifier.shiftKey ? (i >= 0) : (i < currentParent.__children.length))
    									{
    										var sibling = currentParent.__children[i];
    										if ((sibling is InteractiveObject))
    										{
    											var interactiveSibling = cast(sibling, InteractiveObject);
    											index = tabStack.indexOf(interactiveSibling);
    											if (index != -1)
    											{
    												nextOffset = 0;
    												break;
    											}
    										}
    										i += nextOffset;
    									}
    								}
    								else if (modifier.shiftKey)
    								{
    									index = tabStack.indexOf(currentParent);
    									if (index != -1) nextOffset = 0;
    								}
    								current = currentParent;
    							}

    							if (index < 0) nextIndex = 0;
    							else
    								nextIndex = index + nextOffset;
    						}
    						else
    						{
    							nextIndex = __currentTabOrderIndex;
    						}
    					}
    					else if (tabStack.length == 1)
    					{
    						nextObject = tabStack[0];

    						if (focus == nextObject) nextObject = null;
    					}

    					var cancelTab = nextIndex >= 0 && nextIndex < tabStack.length;
    					if (tabStack.length == 1 || tabStack.length == 0 && focus != null)
    					{
    						nextIndex = 0;
    					}
    					else if (tabStack.length > 1)
    					{
    						if (nextIndex < 0) nextIndex += tabStack.length;

    						nextIndex %= tabStack.length;
    						nextObject = tabStack[nextIndex];

    						if (nextObject == focus)
    						{
    							nextIndex += nextOffset;

    							if (nextIndex < 0) nextIndex += tabStack.length;

    							nextIndex %= tabStack.length;
    							nextObject = tabStack[nextIndex];
    						}
    					}

    					var focusEvent:FocusEvent = null;

    					if (focus != null)
    					{
    						focusEvent = new FocusEvent(FocusEvent.KEY_FOCUS_CHANGE, true, true, nextObject, modifier.shiftKey, 0);

    						stack = [];

    						focus.__getInteractive(stack);
    						stack.reverse();

    						__dispatchStack(focusEvent, stack);

    						if (focusEvent.isDefaultPrevented())
    						{
    							window.onKeyDown.cancel();
    						}
    					}

    					if (focusEvent == null || !focusEvent.isDefaultPrevented())
    					{
    						__currentTabOrderIndex = nextIndex;
    						if (nextObject != null) focus = nextObject;
    						if (cancelTab)
    						{
    							// ensure that the html5 target does not lose focus
    							// to the browser every time that tab is pressed
    							window.onKeyDown.cancel();
    						}

    						// TODO: handle border around focus
    					}
    				}
    				else if (type == KeyboardEvent.KEY_DOWN
    					&& focus != null
    					&& !#if (haxe_ver >= 4.2) Std.isOfType #else Std.is #end (focus, TextField))
    				{
    					var ctrlKey = (__macKeyboard ? (modifier.ctrlKey || modifier.metaKey) : modifier.ctrlKey);
    					if (ctrlKey && !modifier.altKey && !modifier.shiftKey)
    					{
    						switch (keyCode)
    						{
    							case Keyboard.C:
    								// flash docs say that bubbles and cancelable
    								// are false, but they're actually true
    								#if openfl_pool_events
    								var copyEvent = Event.__pool.get();
    								copyEvent.type = Event.COPY;
    								copyEvent.bubbles = true;
    								copyEvent.cancelable = true;
    								#else
    								var copyEvent = new Event(Event.COPY, true, true);
    								#end

    								focus.dispatchEvent(copyEvent);

    								#if openfl_pool_events
    								Event.__pool.release(copyEvent);
    								#end
    							case Keyboard.X:
    								#if openfl_pool_events
    								var cutEvent = Event.__pool.get();
    								cutEvent.type = Event.CUT;
    								cutEvent.bubbles = true;
    								cutEvent.cancelable = true;
    								#else
    								var cutEvent = new Event(Event.CUT, true, true);
    								#end

    								focus.dispatchEvent(cutEvent);

    								#if openfl_pool_events
    								Event.__pool.release(cutEvent);
    								#end
    							case Keyboard.V:
    								#if openfl_pool_events
    								var pasteEvent = Event.__pool.get();
    								pasteEvent.type = Event.PASTE;
    								pasteEvent.bubbles = true;
    								pasteEvent.cancelable = true;
    								#else
    								var pasteEvent = new Event(Event.PASTE, true, true);
    								#end

    								focus.dispatchEvent(pasteEvent);

    								#if openfl_pool_events
    								Event.__pool.release(pasteEvent);
    								#end
    							case Keyboard.A:
    								#if openfl_pool_events
    								var selectAllEvent = Event.__pool.get();
    								selectAllEvent.type = Event.SELECT_ALL;
    								selectAllEvent.bubbles = true;
    								selectAllEvent.cancelable = true;
    								#else
    								var selectAllEvent = new Event(Event.SELECT_ALL, true, true);
    								#end

    								focus.dispatchEvent(selectAllEvent);

    								#if openfl_pool_events
    								Event.__pool.release(selectAllEvent);
    								#end
    						}
    					}
    				}

    				// TODO: handle arrow keys changing the focus
    			}

    			if (event.__updateAfterEventFlag)
    			{
    				__renderAfterEvent();
    			}
    		}
    	}
    @:noCompletion private function __onLimeCreateWindow(window:Window):Void
    	{
    		if (this.window != window) return;

    		window.onActivate.add(__onLimeWindowActivate.bind(window));
    		window.onClose.add(__onLimeWindowClose.bind(window), false, -9000);
    		window.onDeactivate.add(__onLimeWindowDeactivate.bind(window));
    		window.onDropFile.add(__onLimeWindowDropFile.bind(window));
    		window.onEnter.add(__onLimeWindowEnter.bind(window));
    		window.onExpose.add(__onLimeWindowExpose.bind(window));
    		window.onFocusIn.add(__onLimeWindowFocusIn.bind(window));
    		window.onFocusOut.add(__onLimeWindowFocusOut.bind(window));
    		window.onFullscreen.add(__onLimeWindowFullscreen.bind(window));
    		window.onKeyDown.add(__onLimeKeyDown.bind(window));
    		window.onKeyUp.add(__onLimeKeyUp.bind(window));
    		window.onLeave.add(__onLimeWindowLeave.bind(window));
    		window.onMinimize.add(__onLimeWindowMinimize.bind(window));
    		window.onMouseDown.add(__onLimeMouseDown.bind(window));
    		window.onMouseMove.add(__onLimeMouseMove.bind(window));
    		window.onMouseMoveRelative.add(__onLimeMouseMoveRelative.bind(window));
    		window.onMouseUp.add(__onLimeMouseUp.bind(window));
    		window.onMouseWheel.add(__onLimeMouseWheel.bind(window));
    		window.onMove.add(__onLimeWindowMove.bind(window));
    		window.onRender.add(__onLimeRender);
    		window.onRenderContextLost.add(__onLimeRenderContextLost);
    		window.onRenderContextRestored.add(__onLimeRenderContextRestored);
    		window.onResize.add(__onLimeWindowResize.bind(window));
    		window.onRestore.add(__onLimeWindowRestore.bind(window));
    		window.onTextEdit.add(__onLimeTextEdit.bind(window));
    		window.onTextInput.add(__onLimeTextInput.bind(window));

    		__onLimeWindowCreate(window);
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
    @:noCompletion private function __onLimeGamepadConnect(gamepad:Gamepad):Void
    	{
    		if (__uncaughtErrorEvents.__enabled)
    		{
    			try
    			{
    				GameInput.__onGamepadConnect(gamepad);
    			}
    			catch (e:Dynamic)
    			{
    				__handleError(e);
    			}
    		}
    		else
    		{
    			GameInput.__onGamepadConnect(gamepad);
    		}

    		gamepad.onAxisMove.add(__onLimeGamepadAxisMove.bind(gamepad));
    		gamepad.onButtonDown.add(__onLimeGamepadButtonDown.bind(gamepad));
    		gamepad.onButtonUp.add(__onLimeGamepadButtonUp.bind(gamepad));
    		gamepad.onDisconnect.add(__onLimeGamepadDisconnect.bind(gamepad));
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
    @:noCompletion private function __onLimeKeyDown(window:Window, keyCode:KeyCode, modifier:KeyModifier):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__onKey(KeyboardEvent.KEY_DOWN, keyCode, modifier);
    	}
    @:noCompletion private function __onLimeKeyUp(window:Window, keyCode:KeyCode, modifier:KeyModifier):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__onKey(KeyboardEvent.KEY_UP, keyCode, modifier);
    	}
    @:noCompletion private function __onLimeModuleExit(code:Int):Void
    	{
    		if (window != null)
    		{
    			var event:Event = null;

    			#if openfl_pool_events
    			event = Event.__pool.get();
    			event.type = Event.DEACTIVATE;
    			#else
    			event = new Event(Event.DEACTIVATE);
    			#end

    			__broadcastEvent(event);

    			#if openfl_pool_events
    			Event.__pool.release(event);
    			#end
    		}
    	}
    @:noCompletion private function __onLimeMouseDown(window:Window, x:Float, y:Float, button:Int):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__dispatchPendingMouseEvent();

    		var type = switch (button)
    		{
    			case 1: MouseEvent.MIDDLE_MOUSE_DOWN;
    			case 2: MouseEvent.RIGHT_MOUSE_DOWN;
    			default: MouseEvent.MOUSE_DOWN;
    		}

    		__onMouse(type, Std.int(x * window.scale), Std.int(y * window.scale), button);

    		if (!showDefaultContextMenu && button == 2)
    		{
    			window.onMouseDown.cancel();
    		}
    	}
    @:noCompletion private function __onLimeMouseMove(window:Window, x:Float, y:Float):Void
    	{
    		if (this.window == null || this.window != window) return;

    		#if openfl_always_dispatch_mouse_events
    		__onMouse(MouseEvent.MOUSE_MOVE, Std.int(x * window.scale), Std.int(y * window.scale), 0);
    		#else
    		__pendingMouseEvent = true;
    		__pendingMouseX = Std.int(x * window.scale);
    		__pendingMouseY = Std.int(y * window.scale);
    		#end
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
    @:noCompletion private function __onLimeMouseUp(window:Window, x:Float, y:Float, button:Int):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__dispatchPendingMouseEvent();

    		var type = switch (button)
    		{
    			case 1: MouseEvent.MIDDLE_MOUSE_UP;
    			case 2: MouseEvent.RIGHT_MOUSE_UP;
    			default: MouseEvent.MOUSE_UP;
    		}

    		__onMouse(type, Std.int(x * window.scale), Std.int(y * window.scale), button);

    		if (!showDefaultContextMenu && button == 2)
    		{
    			window.onMouseUp.cancel();
    		}
    	}
    @:noCompletion private function __onLimeMouseWheel(window:Window, deltaX:Float, deltaY:Float, deltaMode:MouseWheelMode):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__dispatchPendingMouseEvent();

    		if (deltaMode == PIXELS)
    		{
    			__onMouseWheel(Std.int(deltaX * window.scale), Std.int(deltaY * window.scale), deltaMode);
    		}
    		else
    		{
    			__onMouseWheel(Std.int(deltaX), Std.int(deltaY), deltaMode);
    		}
    	}
    @:noCompletion private function __onLimeRender(context:RenderContext):Void
    	{
    		if (__rendering) return;
    		__rendering = true;
    		// Lime made this window's context current to render it
    		__contextStage = context3D != null ? this : null;

    		#if hxtelemetry
    		Telemetry.__advanceFrame();
    		#end

    		#if gl_stats
    		Context3DStats.resetDrawCalls();
    		#end

    		var event:Event = null;

    		#if openfl_pool_events
    		event = Event.__pool.get();
    		event.type = Event.ENTER_FRAME;

    		__broadcastEvent(event);

    		Event.__pool.release(event);
    		event = Event.__pool.get();
    		event.type = Event.FRAME_CONSTRUCTED;

    		__broadcastEvent(event);

    		Event.__pool.release(event);
    		event = Event.__pool.get();
    		event.type = Event.EXIT_FRAME;

    		__broadcastEvent(event);

    		Event.__pool.release(event);
    		#else
    		__broadcastEvent(new Event(Event.ENTER_FRAME));
    		__broadcastEvent(new Event(Event.FRAME_CONSTRUCTED));
    		__broadcastEvent(new Event(Event.EXIT_FRAME));
    		#end

    		__renderable = true;
    		__enterFrame(__deltaTime);
    		__deltaTime = 0;

    		var cancelled = __render(context);
    		if (cancelled)
    		{
    			window.onRender.cancel();
    		}

    		// Lime makes the next window's context current, or the main window's
    		__contextStage = null;
    		__rendering = false;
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
    @:noCompletion private function __onLimeTextInput(window:Window, text:String):Void
    	{
    		if (this.window == null || this.window != window) return;

    		var stack = new Array<DisplayObject>();

    		if (__focus == null)
    		{
    			__getInteractive(stack);
    		}
    		else
    		{
    			__focus.__getInteractive(stack);
    		}

    		var event = new TextEvent(TextEvent.TEXT_INPUT, true, true, text);
    		if (stack.length > 0)
    		{
    			stack.reverse();
    			__dispatchStack(event, stack);
    		}
    		else
    		{
    			__dispatchEvent(event);
    		}

    		if (event.isDefaultPrevented())
    		{
    			window.onTextInput.cancel();
    		}
    	}
    @:noCompletion private function __onLimeTouchCancel(touch:Touch):Void
    	{
    		// TODO: Should we handle this differently?
    		var isPrimaryTouchPoint = __primaryTouch == touch;
    		if (isPrimaryTouchPoint)
    		{
    			__primaryTouch = null;
    		}

    		__onTouch(TouchEvent.TOUCH_END, touch, isPrimaryTouchPoint);
    	}
    @:noCompletion private function __onLimeTouchEnd(touch:Touch):Void
    	{
    		var isPrimaryTouchPoint = __primaryTouch == touch;
    		if (isPrimaryTouchPoint)
    		{
    			__primaryTouch = null;
    		}

    		__onTouch(TouchEvent.TOUCH_END, touch, isPrimaryTouchPoint);
    	}
    @:noCompletion private function __onLimeTouchMove(touch:Touch):Void
    	{
    		__onTouch(TouchEvent.TOUCH_MOVE, touch, __primaryTouch == touch);
    	}
    @:noCompletion private function __onLimeTouchStart(touch:Touch):Void
    	{
    		if (__primaryTouch == null)
    		{
    			__primaryTouch = touch;
    		}

    		__onTouch(TouchEvent.TOUCH_BEGIN, touch, __primaryTouch == touch);
    	}
    @:noCompletion private function __onLimeUpdate(deltaTime:Int):Void
    	{
    		__deltaTime = deltaTime;

    		__dispatchPendingMouseEvent();
    	}
    @:noCompletion private function __onLimeWindowActivate(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		// __broadcastEvent (new Event (Event.ACTIVATE));
    	}
    @:noCompletion private function __onLimeWindowClose(window:Window):Void
    	{
    		if (this.window == window)
    		{
    			this.window = null;
    		}

    		if (__contextStage == this)
    		{
    			__contextStage = null;
    		}

    		__primaryTouch = null;

    		var event:Event = null;

    		#if openfl_pool_events
    		event = Event.__pool.get();
    		event.type = Event.DEACTIVATE;
    		#else
    		event = new Event(Event.DEACTIVATE);
    		#end

    		__broadcastEvent(event);

    		#if openfl_pool_events
    		Event.__pool.release(event);
    		#end
    	}
    @:noCompletion private function __onLimeWindowCreate(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		if (window.context != null)
    		{
    			__createRenderer();
    		}

    		#if (lime >= "8.3.0")
    		if (window.display != null)
    		{
    			// StageOrientationEvent references both the old and new
    			// orientations, so save the initial orientation for the first time
    			// that the event is dispatched
    			switch (window.display.orientation)
    			{
    				case PORTRAIT:
    					__oldStageOrientation = DEFAULT;
    				case PORTRAIT_FLIPPED:
    					__oldStageOrientation = UPSIDE_DOWN;
    				case LANDSCAPE:
    					__oldStageOrientation = ROTATED_LEFT;
    				case LANDSCAPE_FLIPPED:
    					__oldStageOrientation = ROTATED_RIGHT;
    				default:
    					__oldStageOrientation = UNKNOWN;
    			}
    		}
    		#end
    	}
    @:noCompletion private function __onLimeWindowDeactivate(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		// __primaryTouch = null;
    		// __broadcastEvent (new Event (Event.DEACTIVATE));
    	}
    @:noCompletion private function __onLimeWindowDropFile(window:Window, file:String):Void {}
    @:noCompletion private function __onLimeWindowEnter(window:Window):Void
    	{
    		// if (this.window == null || this.window != window) return;
    	}
    @:noCompletion private function __onLimeWindowExpose(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__renderDirty = true;
    	}
    @:noCompletion private function __onLimeWindowFocusIn(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		#if !desktop
    		// TODO: Is this needed?
    		__renderDirty = true;
    		#end

    		var event:Event = null;

    		#if openfl_pool_events
    		event = Event.__pool.get();
    		event.type = Event.ACTIVATE;
    		#else
    		event = new Event(Event.ACTIVATE);
    		#end

    		__broadcastEvent(event);

    		#if openfl_pool_events
    		Event.__pool.release(event);
    		#end

    		#if !desktop
    		focus = __cacheFocus;
    		#end
    	}
    @:noCompletion private function __onLimeWindowFocusOut(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__primaryTouch = null;

    		var event:Event = null;

    		#if openfl_pool_events
    		event = Event.__pool.get();
    		event.type = Event.DEACTIVATE;
    		#else
    		event = new Event(Event.DEACTIVATE);
    		#end

    		__broadcastEvent(event);

    		#if openfl_pool_events
    		Event.__pool.release(event);
    		#end

    		var currentFocus = focus;
    		focus = null;
    		__cacheFocus = currentFocus;

    		MouseEvent.__altKey = false;
    		MouseEvent.__commandKey = false;
    		MouseEvent.__ctrlKey = false;
    		MouseEvent.__shiftKey = false;
    	}
    @:noCompletion private function __onLimeWindowFullscreen(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__resize();

    		if (!__wasFullscreen)
    		{
    			__wasFullscreen = true;
    			if (__displayState == NORMAL) __displayState = FULL_SCREEN_INTERACTIVE;
    			__dispatchEvent(new FullScreenEvent(FullScreenEvent.FULL_SCREEN, false, false, true, true));
    		}
    	}
    @:noCompletion private function __onLimeWindowLeave(window:Window):Void
    	{
    		if (this.window == null || this.window != window || MouseEvent.__buttonDown) return;

    		__dispatchPendingMouseEvent();

    		var event:Event = null;

    		#if openfl_pool_events
    		event = Event.__pool.get();
    		event.type = Event.MOUSE_LEAVE;
    		#else
    		event = new Event(Event.MOUSE_LEAVE);
    		#end

    		__dispatchEvent(event);

    		#if openfl_pool_events
    		Event.__pool.release(event);
    		#end
    	}
    @:noCompletion private function __onLimeWindowMinimize(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		// __primaryTouch = null;
    		// __broadcastEvent (new Event (Event.DEACTIVATE));
    	}
    @:noCompletion private function __onLimeWindowMove(window:Window, x:Float, y:Float):Void
    	{
    		// if (this.window == null || this.window != window) return;
    	}
    @:noCompletion private function __onLimeWindowResize(window:Window, width:Int, height:Int):Void
    	{
    		if (this.window == null || this.window != window) return;

    		__resize();

    		#if android
    		// workaround for newer behavior
    		__forceRender = true;
    		Lib.setTimeout(function()
    		{
    			__forceRender = false;
    		}, 500);
    		#end

    		if (__wasFullscreen && !window.fullscreen)
    		{
    			__wasFullscreen = false;
    			__displayState = NORMAL;
    			__dispatchEvent(new FullScreenEvent(FullScreenEvent.FULL_SCREEN, false, false, false, true));
    		}
    	}
    @:noCompletion private function __onLimeWindowRestore(window:Window):Void
    	{
    		if (this.window == null || this.window != window) return;

    		if (__wasFullscreen && !window.fullscreen)
    		{
    			__wasFullscreen = false;
    			__displayState = NORMAL;
    			__dispatchEvent(new FullScreenEvent(FullScreenEvent.FULL_SCREEN, false, false, false, true));
    		}
    	}
    @:noCompletion private function __onMouse(type:String, x:Float, y:Float, button:Int):Void
    	{
    		if (button > 2) return;

    		__untransformedMouseX = x;
    		__untransformedMouseY = y;

    		var targetPoint = Point.__pool.get();
    		targetPoint.setTo(x, y);
    		__displayMatrix.__transformInversePoint(targetPoint);

    		__mouseX = targetPoint.x;
    		__mouseY = targetPoint.y;

    		var stack:Array<DisplayObject> = [];
    		var target:InteractiveObject = null;

    		if (__hitTest(__mouseX, __mouseY, true, stack, true, this))
    		{
    			target = cast stack[stack.length - 1];
    		}
    		else
    		{
    			target = this;
    			stack = [this];
    		}

    		if (target == null) target = this;

    		var clickType:String = null;
    		var supportsClickCount = false;

    		if (type != null)
    		{
    			switch (type)
    			{
    				case MouseEvent.MOUSE_DOWN:
    					if (focus != null)
    					{
    						if (focus != target)
    						{
    							var focusEvent = new FocusEvent(FocusEvent.MOUSE_FOCUS_CHANGE, true, true, target, false, 0);
    							focus.dispatchEvent(focusEvent);

    							if (!focusEvent.isDefaultPrevented())
    							{
    								if (target.__allowMouseFocus())
    								{
    									focus = target;
    								}
    								else
    								{
    									focus = null;
    								}
    							}
    						}
    					}
    					else
    					{
    						if (target.__allowMouseFocus())
    						{
    							focus = target;
    						}
    						else
    						{
    							focus = null;
    						}
    					}

    					__mouseDownLeft = target;
    					if (__lastClickTarget != target)
    					{
    						// the target has changed since the previous click
    						// so we can't double-click the old target anymore
    						__lastClickTarget = null;
    						__lastClickTime = 0;
    					}
    					MouseEvent.__buttonDown = true;
    					supportsClickCount = true;

    				case MouseEvent.MIDDLE_MOUSE_DOWN:
    					__mouseDownMiddle = target;
    					supportsClickCount = true;

    				case MouseEvent.RIGHT_MOUSE_DOWN:
    					__mouseDownRight = target;
    					supportsClickCount = true;

    				case MouseEvent.MOUSE_UP:
    					if (__mouseDownLeft != null)
    					{
    						MouseEvent.__buttonDown = false;

    						if (__mouseDownLeft == target)
    						{
    							clickType = MouseEvent.CLICK;
    						}
    						else
    						{
    							var event:MouseEvent = null;

    							#if openfl_pool_events
    							event = MouseEvent.__pool.get();
    							event.type = MouseEvent.RELEASE_OUTSIDE;
    							event.stageX = __mouseX;
    							event.stageY = __mouseY;
    							event.localX = __mouseX;
    							event.localY = __mouseY;
    							event.target = this;
    							event.clickCount = 0;
    							#else
    							event = MouseEvent.__create(MouseEvent.RELEASE_OUTSIDE, 1, 0, __mouseX, __mouseY, new Point(__mouseX, __mouseY), this);
    							#end

    							__mouseDownLeft.dispatchEvent(event);

    							#if openfl_pool_events
    							MouseEvent.__pool.release(event);
    							#end
    						}

    						__mouseDownLeft = null;
    					}
    					supportsClickCount = true;

    				case MouseEvent.MIDDLE_MOUSE_UP:
    					if (__mouseDownMiddle == target)
    					{
    						clickType = MouseEvent.MIDDLE_CLICK;
    					}

    					__mouseDownMiddle = null;
    					supportsClickCount = true;

    				case MouseEvent.RIGHT_MOUSE_UP:
    					if (__mouseDownRight == target)
    					{
    						clickType = MouseEvent.RIGHT_CLICK;
    					}

    					__mouseDownRight = null;
    					supportsClickCount = true;

    				default:
    			}
    		}

    		var localPoint = Point.__pool.get();
    		// we're allowing type to be null, so we might not dispatch an event
    		// in this section.
    		// there are times that we want to see if the mouse over target has
    		// changed, to dispatch over/out events, even if the mouse hasn't moved.
    		// instead, it's possible for the state of the old mouse over target to
    		// change, such as being removed from the stage, being set invisible, or
    		// transformed so that it no longer appears under the mouse.
    		if (type != null)
    		{
    			var event:MouseEvent = null;

    			var clickCount = #if (lime >= "8.1.0") supportsClickCount ? window.clickCount : 0 #else 0 #end;
    			#if openfl_pool_events
    			event = MouseEvent.__pool.get();
    			event.type = type;
    			event.stageX = __mouseX;
    			event.stageY = __mouseY;
    			var local = target.__globalToLocal(targetPoint, localPoint);
    			event.localX = local.x;
    			event.localY = local.y;
    			event.target = target;
    			event.clickCount = clickCount;
    			#else
    			event = MouseEvent.__create(type, button, clickCount, __mouseX, __mouseY, target.__globalToLocal(targetPoint, localPoint), target);
    			#end

    			__dispatchStack(event, stack);

    			if (event.__updateAfterEventFlag)
    			{
    				__renderAfterEvent();
    			}

    			#if openfl_pool_events
    			MouseEvent.__pool.release(event);
    			#end
    		}

    		if (clickType != null)
    		{
    			var event:MouseEvent = null;

    			#if openfl_pool_events
    			event = MouseEvent.__pool.get();
    			event.type = clickType;
    			event.stageX = __mouseX;
    			event.stageY = __mouseY;
    			var local = target.__globalToLocal(targetPoint, localPoint);
    			event.localX = local.x;
    			event.localY = local.y;
    			event.target = target;
    			event.clickCount = 0;
    			#else
    			event = MouseEvent.__create(clickType, button, 0, __mouseX, __mouseY, target.__globalToLocal(targetPoint, localPoint), target);
    			#end

    			__dispatchStack(event, stack);

    			if (event.__updateAfterEventFlag)
    			{
    				__renderAfterEvent();
    			}

    			#if openfl_pool_events
    			MouseEvent.__pool.release(event);
    			#end

    			if (type == MouseEvent.MOUSE_UP)
    			{
    				if (target.doubleClickEnabled)
    				{
    					var currentTime = Lib.getTimer();
    					if (currentTime - __lastClickTime < 500 && target == __lastClickTarget)
    					{
    						#if openfl_pool_events
    						event = MouseEvent.__pool.get();
    						event.type = MouseEvent.DOUBLE_CLICK;
    						event.stageX = __mouseX;
    						event.stageY = __mouseY;
    						var local = target.__globalToLocal(targetPoint, localPoint);
    						event.localX = local.x;
    						event.localY = local.y;
    						event.target = target;
    						event.clickCount = 0;
    						#else
    						event = MouseEvent.__create(MouseEvent.DOUBLE_CLICK, button, 0, __mouseX, __mouseY, target.__globalToLocal(targetPoint, localPoint),
    							target);
    						#end

    						__dispatchStack(event, stack);

    						if (event.__updateAfterEventFlag)
    						{
    							__renderAfterEvent();
    						}

    						#if openfl_pool_events
    						MouseEvent.__pool.release(event);
    						#end

    						__lastClickTime = 0;
    						__lastClickTarget = null;
    					}
    					else
    					{
    						// it's been too long since the previous click,
    						// or the target has changed since the previous click
    						__lastClickTarget = target;
    						__lastClickTime = currentTime;
    					}
    				}
    				else
    				{
    					// if the current target can't be double-clicked, clear the
    					// old value so that it doesn't become a memory leak
    					__lastClickTarget = null;
    					__lastClickTime = 0;
    				}
    			}
    		}

    		if (Mouse.__cursor == MouseCursor.AUTO && !Mouse.__hidden)
    		{
    			var cursor:MouseCursor = null;

    			if (__mouseDownLeft != null)
    			{
    				cursor = __mouseDownLeft.__getCursor();
    			}
    			else
    			{
    				for (target in stack)
    				{
    					cursor = target.__getCursor();

    					if (cursor != null && window != null)
    					{
    						window.cursor = cursor;
    						break;
    					}
    				}
    			}

    			if (cursor == null && window != null)
    			{
    				window.cursor = ARROW;
    			}
    		}

    		if (target != __mouseOverTarget)
    		{
    			if (__mouseOverTarget != null)
    			{
    				var event:MouseEvent = null;

    				#if openfl_pool_events
    				event = MouseEvent.__pool.get();
    				event.type = MouseEvent.MOUSE_OUT;
    				event.stageX = __mouseX;
    				event.stageY = __mouseY;
    				var local = __mouseOverTarget.__globalToLocal(targetPoint, localPoint);
    				event.localX = local.x;
    				event.localY = local.y;
    				event.target = __mouseOverTarget;
    				event.clickCount = 0;
    				#else
    				event = MouseEvent.__create(MouseEvent.MOUSE_OUT, button, 0, __mouseX, __mouseY, __mouseOverTarget.__globalToLocal(targetPoint, localPoint),
    					cast __mouseOverTarget);
    				#end

    				__dispatchStack(event, __mouseOutStack);

    				if (event.__updateAfterEventFlag)
    				{
    					__renderAfterEvent();
    				}

    				#if openfl_pool_events
    				MouseEvent.__pool.release(event);
    				#end
    			}
    		}

    		var item:DisplayObject;
    		var i = 0;
    		while (i < __rollOutStack.length)
    		{
    			item = __rollOutStack[i];
    			if (stack.indexOf(item) == -1)
    			{
    				__rollOutStack.remove(item);

    				// ROLL_OUT doesn't bubble, so we can skip dispatch if we don't
    				// have a listener
    				if (item.hasEventListener(MouseEvent.ROLL_OUT))
    				{
    					var event:MouseEvent = null;

    					#if openfl_pool_events
    					event = MouseEvent.__pool.get();
    					event.type = MouseEvent.ROLL_OUT;
    					event.stageX = __mouseX;
    					event.stageY = __mouseY;
    					var local = __mouseOverTarget.__globalToLocal(targetPoint, localPoint);
    					event.localX = local.x;
    					event.localY = local.y;
    					event.target = item;
    					event.clickCount = 0;
    					#else
    					event = MouseEvent.__create(MouseEvent.ROLL_OUT, button, 0, __mouseX, __mouseY,
    						__mouseOverTarget.__globalToLocal(targetPoint, localPoint), cast item);
    					#end
    					event.bubbles = false;

    					__dispatchTarget(item, event);

    					if (event.__updateAfterEventFlag)
    					{
    						__renderAfterEvent();
    					}

    					#if openfl_pool_events
    					MouseEvent.__pool.release(event);
    					#end
    				}
    			}
    			else
    			{
    				i++;
    			}
    		}

    		var newMouseOverTarget:InteractiveObject = null;
    		if (target != __mouseOverTarget)
    		{
    			newMouseOverTarget = target;
    			__mouseOverTarget = target;
    			__mouseOutStack = stack;
    		}

    		for (item in stack)
    		{
    			if (__rollOutStack.indexOf(item) == -1 && __mouseOverTarget != null)
    			{
    				// ROLL_OVER doesn't bubble, so we can skip dispatch if we don't
    				// have a listener
    				if (item.hasEventListener(MouseEvent.ROLL_OVER))
    				{
    					var event:MouseEvent = null;

    					#if openfl_pool_events
    					event = MouseEvent.__pool.get();
    					event.type = MouseEvent.ROLL_OVER;
    					event.stageX = __mouseX;
    					event.stageY = __mouseY;
    					var local = __mouseOverTarget.__globalToLocal(targetPoint, localPoint);
    					event.localX = local.x;
    					event.localY = local.y;
    					event.target = item;
    					event.clickCount = 0;
    					#else
    					event = MouseEvent.__create(MouseEvent.ROLL_OVER, button, 0, __mouseX, __mouseY,
    						__mouseOverTarget.__globalToLocal(targetPoint, localPoint), cast item);
    					#end
    					event.bubbles = false;

    					__dispatchTarget(item, event);

    					if (event.__updateAfterEventFlag)
    					{
    						__renderAfterEvent();
    					}

    					#if openfl_pool_events
    					MouseEvent.__pool.release(cast event);
    					#end
    				}

    				// a ROLL_OUT listener could be added later, so don't check if
    				// we have a listener here
    				__rollOutStack.push(item);
    			}
    		}

    		if (newMouseOverTarget != null)
    		{
    			var event:MouseEvent = null;

    			#if openfl_pool_events
    			event = MouseEvent.__pool.get();
    			// MOUSE_OVER should be dispatched after ROLL_OVER
    			event.type = MouseEvent.MOUSE_OVER;
    			event.stageX = __mouseX;
    			event.stageY = __mouseY;
    			var local = newMouseOverTarget.__globalToLocal(targetPoint, localPoint);
    			event.localX = local.x;
    			event.localY = local.y;
    			event.target = newMouseOverTarget;
    			event.clickCount = 0;
    			#else
    			event = MouseEvent.__create(MouseEvent.MOUSE_OVER, button, 0, __mouseX, __mouseY, newMouseOverTarget.__globalToLocal(targetPoint, localPoint),
    				cast newMouseOverTarget);
    			#end

    			__dispatchStack(event, stack);

    			if (event.__updateAfterEventFlag)
    			{
    				__renderAfterEvent();
    			}

    			#if openfl_pool_events
    			MouseEvent.__pool.release(event);
    			#end
    		}

    		if (__dragObject != null)
    		{
    			__drag(targetPoint);

    			var dropTarget:DisplayObject = null;

    			if (__dragObject.contains(__mouseOverTarget))
    			{
    				var cacheMouseEnabled = __dragObject.mouseEnabled;
    				var cacheMouseChildren = __dragObject.mouseChildren;

    				__dragObject.mouseEnabled = false;
    				__dragObject.mouseChildren = false;

    				var stack:Array<DisplayObject> = [];

    				if (__hitTest(__mouseX, __mouseY, true, stack, true, this))
    				{
    					dropTarget = stack[stack.length - 1];
    				}

    				__dragObject.mouseEnabled = cacheMouseEnabled;
    				__dragObject.mouseChildren = cacheMouseChildren;
    			}
    			else if (__mouseOverTarget != this)
    			{
    				dropTarget = __mouseOverTarget;
    			}

    			__dragObject.dropTarget = dropTarget;
    		}

    		Point.__pool.release(targetPoint);
    		Point.__pool.release(localPoint);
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
    @:noCompletion private function __onTouch(type:String, touch:Touch, isPrimaryTouchPoint:Bool):Void
    	{
    		var targetPoint = Point.__pool.get();
    		targetPoint.setTo(Math.round(touch.x * window.width * window.scale), Math.round(touch.y * window.height * window.scale));
    		__displayMatrix.__transformInversePoint(targetPoint);

    		var touchX = targetPoint.x;
    		var touchY = targetPoint.y;

    		var stack:Array<DisplayObject> = [];
    		var target:InteractiveObject = null;

    		if (__hitTest(touchX, touchY, false, stack, true, this))
    		{
    			target = cast stack[stack.length - 1];
    		}
    		else
    		{
    			target = this;
    			stack = [this];
    		}

    		if (target == null) target = this;

    		var touchId:Int = touch.id;
    		var touchData:TouchData = null;

    		if (__touchData.exists(touchId))
    		{
    			touchData = __touchData.get(touchId);
    		}
    		else
    		{
    			touchData = TouchData.__pool.get();
    			touchData.reset();
    			touchData.touch = touch;
    			__touchData.set(touchId, touchData);
    		}

    		var touchType:String = null;
    		var releaseTouchData:Bool = false;

    		switch (type)
    		{
    			case TouchEvent.TOUCH_BEGIN:
    				touchData.touchDownTarget = target;

    			case TouchEvent.TOUCH_END:
    				if (touchData.touchDownTarget == target)
    				{
    					touchType = TouchEvent.TOUCH_TAP;
    				}

    				touchData.touchDownTarget = null;
    				releaseTouchData = true;

    			default:
    		}

    		var localPoint = Point.__pool.get();
    		var touchEvent = TouchEvent.__create(type, null, touchX, touchY, target.__globalToLocal(targetPoint, localPoint), cast target);
    		touchEvent.touchPointID = touchId;
    		touchEvent.isPrimaryTouchPoint = isPrimaryTouchPoint;
    		touchEvent.pressure = touch.pressure;

    		__dispatchStack(touchEvent, stack);

    		if (touchEvent.__updateAfterEventFlag)
    		{
    			__renderAfterEvent();
    		}

    		if (touchType != null)
    		{
    			touchEvent = TouchEvent.__create(touchType, null, touchX, touchY, target.__globalToLocal(targetPoint, localPoint), cast target);
    			touchEvent.touchPointID = touchId;
    			touchEvent.isPrimaryTouchPoint = isPrimaryTouchPoint;
    			touchEvent.pressure = touch.pressure;

    			__dispatchStack(touchEvent, stack);

    			if (touchEvent.__updateAfterEventFlag)
    			{
    				__renderAfterEvent();
    			}
    		}

    		var touchOverTarget = touchData.touchOverTarget;

    		if (target != touchOverTarget && touchOverTarget != null)
    		{
    			touchEvent = TouchEvent.__create(TouchEvent.TOUCH_OUT, null, touchX, touchY, touchOverTarget.__globalToLocal(targetPoint, localPoint),
    				cast touchOverTarget);
    			touchEvent.touchPointID = touchId;
    			touchEvent.isPrimaryTouchPoint = isPrimaryTouchPoint;
    			touchEvent.pressure = touch.pressure;

    			__dispatchTarget(touchOverTarget, touchEvent);

    			if (touchEvent.__updateAfterEventFlag)
    			{
    				__renderAfterEvent();
    			}
    		}

    		var touchOutStack = touchData.rollOutStack;
    		var item:DisplayObject;
    		var i = 0;
    		while (i < touchOutStack.length)
    		{
    			item = touchOutStack[i];
    			if (stack.indexOf(item) == -1)
    			{
    				touchOutStack.remove(item);

    				touchEvent = TouchEvent.__create(TouchEvent.TOUCH_ROLL_OUT, null, touchX, touchY, touchOverTarget.__globalToLocal(targetPoint, localPoint),
    					cast touchOverTarget);
    				touchEvent.touchPointID = touchId;
    				touchEvent.isPrimaryTouchPoint = isPrimaryTouchPoint;
    				touchEvent.bubbles = false;
    				touchEvent.pressure = touch.pressure;

    				__dispatchTarget(item, touchEvent);

    				if (touchEvent.__updateAfterEventFlag)
    				{
    					__renderAfterEvent();
    				}
    			}
    			else
    			{
    				i++;
    			}
    		}

    		for (item in stack)
    		{
    			if (touchOutStack.indexOf(item) == -1)
    			{
    				if (item.hasEventListener(TouchEvent.TOUCH_ROLL_OVER))
    				{
    					touchEvent = TouchEvent.__create(TouchEvent.TOUCH_ROLL_OVER, null, touchX, touchY,
    						touchOverTarget.__globalToLocal(targetPoint, localPoint), cast item);
    					touchEvent.touchPointID = touchId;
    					touchEvent.isPrimaryTouchPoint = isPrimaryTouchPoint;
    					touchEvent.bubbles = false;
    					touchEvent.pressure = touch.pressure;

    					__dispatchTarget(item, touchEvent);

    					if (touchEvent.__updateAfterEventFlag)
    					{
    						__renderAfterEvent();
    					}
    				}

    				if (item.hasEventListener(TouchEvent.TOUCH_ROLL_OUT))
    				{
    					touchOutStack.push(item);
    				}
    			}
    		}

    		if (target != touchOverTarget)
    		{
    			if (target != null)
    			{
    				touchEvent = TouchEvent.__create(TouchEvent.TOUCH_OVER, null, touchX, touchY, target.__globalToLocal(targetPoint, localPoint), cast target);
    				touchEvent.touchPointID = touchId;
    				touchEvent.isPrimaryTouchPoint = isPrimaryTouchPoint;
    				touchEvent.bubbles = true;
    				touchEvent.pressure = touch.pressure;

    				__dispatchTarget(target, touchEvent);

    				if (touchEvent.__updateAfterEventFlag)
    				{
    					__renderAfterEvent();
    				}
    			}

    			touchData.touchOverTarget = target;
    		}

    		Point.__pool.release(targetPoint);
    		Point.__pool.release(localPoint);

    		if (releaseTouchData)
    		{
    			__touchData.remove(touchId);
    			touchData.reset();
    			TouchData.__pool.release(touchData);
    		}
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
    @:noCompletion private function __render(context:RenderContext):Bool
    	{
    		var cancelled = false;

    		var event:Event = null;

    		var shouldRender = #if !openfl_disable_display_render (__renderer != null #if !openfl_always_render && (__renderDirty || __forceRender) #end) #else false #end;

    		if (__invalidated && shouldRender)
    		{
    			__invalidated = false;

    			#if openfl_pool_events
    			event = Event.__pool.get();
    			event.type = Event.RENDER;
    			#else
    			event = new Event(Event.RENDER);
    			#end

    			__broadcastEvent(event);

    			#if openfl_pool_events
    			Event.__pool.release(event);
    			#end
    		}

    		#if hxtelemetry
    		var stack = Telemetry.__unwindStack();
    		Telemetry.__startTiming(TelemetryCommandName.RENDER);
    		#end

    		#if (openfl_enable_experimental_update_queue && !dom)
    		__updateQueue(false, true);
    		#else
    		__update(false, true);
    		#end

    		#if lime
    		// Code run for this frame may have used another window's context
    		if (context3D != null && __contextStage != this)
    		{
    			__makeContextCurrent();
    		}

    		if (__renderer != null)
    		{
    			if (context3D != null)
    			{
    				for (stage3D in stage3Ds)
    				{
    					context3D.__renderStage3D(stage3D);
    				}

    				#if !openfl_disable_display_render
    				if (context3D.__present) shouldRender = true;
    				#end
    			}

    			if (shouldRender)
    			{
    				if (__renderer.__type == CAIRO)
    				{
    					#if lime_cairo
    					cast(__renderer, CairoRenderer).cairo = context.cairo;
    					#end
    				}

    				if (context3D == null)
    				{
    					__renderer.__clear();
    				}

    				__renderer.__render(this);
    			}
    			else if (context3D == null)
    			{
    				cancelled = true;
    			}

    			if (context3D != null)
    			{
    				if (!context3D.__present)
    				{
    					cancelled = true;
    				}
    				else
    				{
    					if (!__renderer.__cleared)
    					{
    						__renderer.__clear();
    					}

    					context3D.__present = false;
    					context3D.__cleared = false;
    				}
    			}

    			__renderer.__cleared = false;
    		}
    		#end

    		#if hxtelemetry
    		Telemetry.__endTiming(TelemetryCommandName.RENDER);
    		Telemetry.__rewindStack(stack);
    		#end

    		#if HXCPP_TRACY
    		cpp.vm.tracy.TracyProfiler.frameMark();
    		#end

    		return cancelled;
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
    @:noCompletion private function __resize():Void
    	{
    		var cacheWidth = stageWidth;
    		var cacheHeight = stageHeight;

    		var windowWidth = Std.int(window.width * window.scale);
    		var windowHeight = Std.int(window.height * window.scale);

    		__contentsScaleFactor = window.scale;

    		__displayMatrix.identity();

    		// Assuming `fullScreenSourceRect` ignores `stageScaleMode`

    		if (fullScreenSourceRect != null && window.fullscreen)
    		{
    			// Should stageWidth / stageHeight be changed?

    			stageWidth = Std.int(fullScreenSourceRect.width);
    			stageHeight = Std.int(fullScreenSourceRect.height);

    			var displayScaleX = windowWidth / stageWidth;
    			var displayScaleY = windowHeight / stageHeight;

    			__displayMatrix.translate(-fullScreenSourceRect.x, -fullScreenSourceRect.y);
    			__displayMatrix.scale(displayScaleX, displayScaleY);

    			__displayRect.setTo(fullScreenSourceRect.left, fullScreenSourceRect.right, fullScreenSourceRect.top, fullScreenSourceRect.bottom);
    		}
    		else
    		{
    			if (__logicalWidth == 0 || __logicalHeight == 0 || scaleMode == NO_SCALE || windowWidth == 0 || windowHeight == 0)
    			{
    				#if openfl_dpi_aware
    				stageWidth = windowWidth;
    				stageHeight = windowHeight;
    				#else
    				stageWidth = Math.round(windowWidth / window.scale);
    				stageHeight = Math.round(windowHeight / window.scale);

    				__displayMatrix.scale(window.scale, window.scale);
    				#end

    				__displayRect.setTo(0, 0, stageWidth, stageHeight);
    			}
    			else
    			{
    				stageWidth = __logicalWidth;
    				stageHeight = __logicalHeight;

    				switch (scaleMode)
    				{
    					case EXACT_FIT:
    						var displayScaleX = windowWidth / __logicalWidth;
    						var displayScaleY = windowHeight / __logicalHeight;

    						__displayMatrix.scale(displayScaleX, displayScaleY);
    						__displayRect.setTo(0, 0, __logicalWidth, __logicalHeight);

    					case NO_BORDER:
    						var scaleX = windowWidth / __logicalWidth;
    						var scaleY = windowHeight / __logicalHeight;

    						var scale = Math.max(scaleX, scaleY);

    						__applyScaleAndAlign(windowWidth, windowHeight, scale, scale);

    					default: // SHOW_ALL

    						var scaleX = windowWidth / __logicalWidth;
    						var scaleY = windowHeight / __logicalHeight;
    						var scale = Math.min(scaleX, scaleY);

    						__applyScaleAndAlign(windowWidth, windowHeight, scale, scale);
    				}
    			}
    		}

    		if (context3D != null)
    		{
    			#if openfl_dpi_aware
    			context3D.configureBackBuffer(windowWidth, windowHeight, 0, true, true, true);
    			#else
    			var unscaledWindowWidth = Std.int(window.width);
    			var unscaledWindowHeight = Std.int(window.height);
    			context3D.configureBackBuffer(unscaledWindowWidth, unscaledWindowHeight, 0, true, true, true);
    			#end
    		}

    		for (stage3D in stage3Ds)
    		{
    			stage3D.__resize(windowWidth, windowHeight);
    		}

    		if (__renderer != null)
    		{
    			#if (js && html5 && dom && !openfl_disable_hdpi)
    			__renderer.__pixelRatio = Browser.window.devicePixelRatio;
    			#else
    			__renderer.__pixelRatio = #if openfl_disable_hdpi 1 #else window.scale #end;
    			#end
    			__renderer.__resize(windowWidth, windowHeight);
    		}

    		__renderDirty = true;

    		if (stageWidth != cacheWidth || stageHeight != cacheHeight)
    		{
    			__setTransformDirty();

    			var event:Event = null;

    			#if openfl_pool_events
    			event = Event.__pool.get();
    			event.type = Event.RESIZE;
    			#else
    			event = new Event(Event.RESIZE);
    			#end

    			__dispatchEvent(event);

    			#if openfl_pool_events
    			Event.__pool.release(event);
    			#end
    		}
    	}
    @:noCompletion private function __setLogicalSize(width:Int, height:Int):Void
    	{
    		__logicalWidth = width;
    		__logicalHeight = height;

    		__resize();
    	}
    @:noCompletion private function __startDrag(sprite:Sprite, lockCenter:Bool, bounds:Rectangle):Void
    	{
    		if (bounds == null)
    		{
    			__dragBounds = null;
    		}
    		else
    		{
    			__dragBounds = new Rectangle();

    			var right = bounds.right;
    			var bottom = bounds.bottom;
    			__dragBounds.x = right < bounds.x ? right : bounds.x;
    			__dragBounds.y = bottom < bounds.y ? bottom : bounds.y;
    			__dragBounds.width = Math.abs(bounds.width);
    			__dragBounds.height = Math.abs(bounds.height);
    		}

    		__dragObject = sprite;

    		if (__dragObject != null)
    		{
    			if (lockCenter)
    			{
    				__dragOffsetX = 0;
    				__dragOffsetY = 0;
    			}
    			else
    			{
    				var mouse = Point.__pool.get();
    				mouse.setTo(mouseX, mouseY);
    				var parent = __dragObject.parent;

    				if (parent != null)
    				{
    					parent.__getWorldTransform().__transformInversePoint(mouse);
    				}

    				__dragOffsetX = __dragObject.x - mouse.x;
    				__dragOffsetY = __dragObject.y - mouse.y;
    				Point.__pool.release(mouse);
    			}
    		}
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
    @:noCompletion private override function __update(transformOnly:Bool, updateChildren:Bool):Void
    	{
    		if (transformOnly)
    		{
    			if (__transformDirty)
    			{
    				super.__update(true, updateChildren);

    				if (updateChildren)
    				{
    					__transformDirty = false;
    					// __dirty = true;
    				}
    			}
    		}
    		else
    		{
    			if (__transformDirty || __renderDirty)
    			{
    				super.__update(false, updateChildren);

    				if (updateChildren)
    				{
    					if (DisplayObject.__supportDOM)
    					{
    						__wasDirty = true;
    					}

    					// __dirty = false;
    				}
    			}
    			/*
    				#if dom
    			**/
    			else if (!__renderDirty && __wasDirty)
    			{
    				// If we were dirty last time, we need at least one more
    				// update in order to clear "changed" properties

    				super.__update(false, updateChildren);

    				if (updateChildren)
    				{
    					__wasDirty = false;
    				}
    			}
    			/*
    				#end
    			**/
    		}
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
