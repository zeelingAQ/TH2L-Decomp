package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeWindow {
    // ---- 字段（成员表实证，7 个）----
    public var maximizable:Dynamic;
    public var minimizable:Dynamic;
    public var owner:Dynamic;
    public var renderMode:Dynamic;
    public var resizable:Dynamic;
    public var systemChrome:Dynamic;
    public var transparent:Dynamic;

    public function activate():Void
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		visible = true;
    		__window.focus();
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.boot");
    }
    public function close():Void
    	{
    		if (!closing)
    		{
    			closing = true;
    			parent.onClose.dispatch();

    			if (!parent.onClose.canceled)
    			{
    				if (handle != null)
    				{
    					#if (!macro && lime_cffi)
    					NativeCFFI.lime_window_close(handle);
    					#end
    					handle = null;
    				}
    			}
    			else
    			{
    				closing = false;
    			}
    		}
    	}
    @:noCompletion private function get_active():Bool
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __active;
    	}
    @:noCompletion private function get_bounds():Rectangle
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return new Rectangle(__window.x, __window.y, __window.width, __window.height);
    	}
    @:noCompletion private function get_closed():Bool
    	{
    		return __closed;
    	}
    @:noCompletion private function get_displayState():NativeWindowDisplayState
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		if (__window.minimized)
    		{
    			return MINIMIZED;
    		}
    		else if (__window.maximized)
    		{
    			return MAXIMIZED;
    		}
    		return NORMAL;
    	}
    @:noCompletion private function get_height():Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		#if (lime < "8.1.0")
    		if (!__opened)
    		{
    			return __pendingHeight;
    		}
    		#end
    		return __window.height;
    	}
    @:noCompletion private static function get_isSupported():Bool
    	{
    		#if (!sys || !desktop)
    		return false;
    		#else
    		return true;
    		#end
    	}
    @:noCompletion private function get_maxSize():Point
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return new Point(__window.maxWidth, __window.maxHeight);
    	}
    public function get_maximizable():Dynamic {
        return maximizable;
    }
    @:noCompletion private function get_minSize():Point
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return new Point(__window.minWidth, __window.minHeight);
    	}
    public function get_minimizable():Dynamic {
        return minimizable;
    }
    public function get_owner():Dynamic {
        return owner;
    }
    public function get_renderMode():Dynamic {
        return renderMode;
    }
    public function get_resizable():Dynamic {
        return resizable;
    }
    @:noCompletion private function get_stage():Stage
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.stage;
    	}
    @:noCompletion private static function get_supportsMenu():Bool
    	{
    		return false;
    	}
    @:noCompletion private static function get_supportsTransparency():Bool
    	{
    		return false;
    	}
    public function get_systemChrome():Dynamic {
        return systemChrome;
    }
    @:noCompletion private function get_title():String
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.title;
    	}
    public function get_transparent():Dynamic {
        return transparent;
    }
    @:noCompletion private function get_visible():Bool
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		#if (lime < "8.1.0")
    		return __opened;
    		#else
    		// visible may be null instead of false in some versions of Lime
    		return __window.visible == true;
    		#end
    	}
    @:noCompletion private function get_width():Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		#if (lime < "8.1.0")
    		if (!__opened)
    		{
    			return __pendingWidth;
    		}
    		#end
    		return __window.width;
    	}
    @:noCompletion private function get_x():Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.x;
    	}
    @:noCompletion private function get_y():Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.y;
    	}
    public function listOwnedWindows():Vector<NativeWindow>
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		// don't allow the original value to be edited externally
    		return __ownedWindows.copy();
    	}
    public function maximize():Void
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		__window.maximized = true;
    	}
    public function minimize():Void
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		__window.minimized = true;
    	}
    public function new(parent:Window)
    	{
    		this.parent = parent;

    		cursor = DEFAULT;
    		displayMode = new DisplayMode(0, 0, 0, 0);

    		var attributes = parent.__attributes;
    		var contextAttributes = Reflect.hasField(attributes, "context") ? attributes.context : {};
    		var title = Reflect.hasField(attributes, "title") ? attributes.title : "Lime Application";
    		var flags = 0;

    		if (!Reflect.hasField(contextAttributes, "antialiasing")) contextAttributes.antialiasing = 0;
    		if (!Reflect.hasField(contextAttributes, "background")) contextAttributes.background = 0;
    		if (!Reflect.hasField(contextAttributes, "colorDepth")) contextAttributes.colorDepth = 24;
    		if (!Reflect.hasField(contextAttributes, "depth")) contextAttributes.depth = true;
    		if (!Reflect.hasField(contextAttributes, "hardware")) contextAttributes.hardware = true;
    		if (!Reflect.hasField(contextAttributes, "stencil")) contextAttributes.stencil = true;
    		if (!Reflect.hasField(contextAttributes, "vsync")) contextAttributes.vsync = false;

    		#if (cairo || (!lime_opengl && !lime_opengles))
    		contextAttributes.type = CAIRO;
    		#end
    		if (Reflect.hasField(contextAttributes, "type") && contextAttributes.type == CAIRO) contextAttributes.hardware = false;

    		if (Reflect.hasField(attributes, "allowHighDPI") && attributes.allowHighDPI) flags |= cast WindowFlags.WINDOW_FLAG_ALLOW_HIGHDPI;
    		if (Reflect.hasField(attributes, "alwaysOnTop") && attributes.alwaysOnTop) flags |= cast WindowFlags.WINDOW_FLAG_ALWAYS_ON_TOP;
    		if (Reflect.hasField(attributes, "borderless") && attributes.borderless) flags |= cast WindowFlags.WINDOW_FLAG_BORDERLESS;
    		if (Reflect.hasField(attributes, "fullscreen") && attributes.fullscreen) flags |= cast WindowFlags.WINDOW_FLAG_FULLSCREEN;
    		if (Reflect.hasField(attributes, "hidden") && attributes.hidden) flags |= cast WindowFlags.WINDOW_FLAG_HIDDEN;
    		if (Reflect.hasField(attributes, "maximized") && attributes.maximized) flags |= cast WindowFlags.WINDOW_FLAG_MAXIMIZED;
    		if (Reflect.hasField(attributes, "minimized") && attributes.minimized) flags |= cast WindowFlags.WINDOW_FLAG_MINIMIZED;
    		if (Reflect.hasField(attributes, "resizable") && attributes.resizable) flags |= cast WindowFlags.WINDOW_FLAG_RESIZABLE;

    		if (contextAttributes.antialiasing >= 4)
    		{
    			flags |= cast WindowFlags.WINDOW_FLAG_HW_AA_HIRES;
    		}
    		else if (contextAttributes.antialiasing >= 2)
    		{
    			flags |= cast WindowFlags.WINDOW_FLAG_HW_AA;
    		}

    		if (contextAttributes.colorDepth == 32) flags |= cast WindowFlags.WINDOW_FLAG_COLOR_DEPTH_32_BIT;
    		if (contextAttributes.depth) flags |= cast WindowFlags.WINDOW_FLAG_DEPTH_BUFFER;
    		if (contextAttributes.hardware) flags |= cast WindowFlags.WINDOW_FLAG_HARDWARE;
    		if (contextAttributes.stencil) flags |= cast WindowFlags.WINDOW_FLAG_STENCIL_BUFFER;
    		if (contextAttributes.vsync) flags |= cast WindowFlags.WINDOW_FLAG_VSYNC;

    		var width = Reflect.hasField(attributes, "width") ? attributes.width : #if desktop 800 #else 0 #end;
    		var height = Reflect.hasField(attributes, "height") ? attributes.height : #if desktop 600 #else 0 #end;

    		#if (!macro && lime_cffi)
    		handle = NativeCFFI.lime_window_create(parent.application.__backend.handle, width, height, flags, title);

    		if (handle != null)
    		{
    			parent.__width = NativeCFFI.lime_window_get_width(handle);
    			parent.__height = NativeCFFI.lime_window_get_height(handle);
    			parent.__x = NativeCFFI.lime_window_get_x(handle);
    			parent.__y = NativeCFFI.lime_window_get_y(handle);
    			parent.__hidden = (Reflect.hasField(attributes, "hidden") && attributes.hidden);
    			parent.id = NativeCFFI.lime_window_get_id(handle);
    		}

    		parent.__scale = NativeCFFI.lime_window_get_scale(handle);

    		var context = new RenderContext();
    		context.window = parent;

    		#if hl
    		var contextType = @:privateAccess String.fromUTF8(NativeCFFI.lime_window_get_context_type(handle));
    		#else
    		var contextType:String = NativeCFFI.lime_window_get_context_type(handle);
    		#end

    		switch (contextType)
    		{
    			case "opengl":
    				var gl = new NativeOpenGLRenderContext();

    				useHardware = true;

    				#if lime_opengl
    				context.gl = gl;
    				#end

    				context.gles2 = gl;
    				context.webgl = gl;
    				context.type = gl.type;
    				context.version = Std.string(gl.version);

    				if (gl.type == OPENGLES && gl.version >= 3)
    				{
    					context.gles3 = gl;
    					context.webgl2 = gl;
    				}

    				if (GL.context == null)
    				{
    					GL.context = gl;
    				}

    			default:
    				useHardware = false;

    				#if lime_cairo
    				context.cairo = cairo;
    				context.type = CAIRO;
    				context.version = "";

    				parent.context = context;
    				render();
    				#end
    				context.type = CAIRO;
    		}

    		contextAttributes.type = context.type;
    		context.attributes = contextAttributes;
    		parent.context = context;

    		setFrameRate(Reflect.hasField(attributes, "frameRate") ? attributes.frameRate : 60);
    		#end
    	}
    public function restore():Void
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		if (__window.maximized)
    		{
    			__window.maximized = false;
    		}
    		if (__window.minimized)
    		{
    			__window.minimized = false;
    		}
    	}
    @:noCompletion private function set_bounds(value:Rectangle):Rectangle
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		__window.move(Std.int(value.x), Std.int(value.y));
    		__window.resize(Std.int(value.width), Std.int(value.height));
    		return new Rectangle(__window.x, __window.y, __window.width, __window.height);
    	}
    @:noCompletion private function set_height(value:Float):Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		#if (lime < "8.1.0")
    		if (!__opened)
    		{
    			return __pendingHeight = Std.int(value);
    		}
    		#end
    		return __window.height = Std.int(value);
    	}
    @:noCompletion private function set_maxSize(value:Point):Point
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		__window.setMaxSize(Std.int(value.x), Std.int(value.y));
    		return value;
    	}
    	#end
    @:noCompletion private function set_minSize(value:Point):Point
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		__window.setMinSize(Std.int(value.x), Std.int(value.y));
    		return value;
    	}
    	#end
    @:noCompletion private function set_title(value:String):String
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.title = value;
    	}
    @:noCompletion private function set_visible(value:Bool):Bool
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		#if (lime < "8.1.0")
    		if (!__opened)
    		{
    			__opened = true;
    			__previousWidth = __pendingWidth;
    			__previousHeight = __pendingHeight;
    			__window.width = __pendingWidth;
    			__window.height = __pendingHeight;
    		}
    		if (!value)
    		{
    			throw new IllegalOperationError("Setting NativeWindow visible to false is not supported at this time");
    		}
    		return __opened;
    		#else
    		return __window.visible = value;
    		#end
    	}
    @:noCompletion private function set_width(value:Float):Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		#if (lime < "8.1.0")
    		if (!__opened)
    		{
    			return __pendingWidth = Std.int(value);
    		}
    		#end
    		return __window.width = Std.int(value);
    	}
    @:noCompletion private function set_x(value:Float):Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.x = Std.int(value);
    	}
    @:noCompletion private function set_y(value:Float):Float
    	{
    		if (__closed)
    		{
    			throw new Error(ERROR_CLOSED, 3200);
    		}
    		return __window.y = Std.int(value);
    	}
    @:noCompletion private function window_onClose():Void
    	{
    		if (!__skipClosingEvent)
    		{
    			#if openfl_pool_events
    			var closingEvent = Event.__pool.get();
    			closingEvent.type = Event.CLOSING;
    			closingEvent.cancelable = true;
    			#else
    			var closingEvent = new Event(Event.CLOSING, false, true);
    			#end

    			var result = dispatchEvent(closingEvent);

    			#if openfl_pool_events
    			Event.__pool.release(closingEvent);
    			#end

    			if (!result)
    			{
    				__window.onClose.cancel();
    				return;
    			}
    		}

    		// all child windows are closed when their owner is closed
    		// the child windows do not dispatch Event.CLOSING
    		while (__ownedWindows.length > 0)
    		{
    			var childWindow = __ownedWindows.pop();
    			childWindow.close();
    		}
    		__closed = true;
    		__window.onFocusIn.remove(window_onFocusIn);
    		__window.onFocusOut.remove(window_onFocusOut);
    		__window.onResize.remove(window_onResize);
    		__window.onMouseDown.remove(window_onMouseDown);
    		__window.onMouseUp.remove(window_onMouseUp);
    		__stopStartMove();
    		if (__initOptions.owner != null)
    		{
    			var index = __initOptions.owner.__ownedWindows.indexOf(this);
    			if (index != -1)
    			{
    				__initOptions.owner.__ownedWindows.removeAt(index);
    			}
    		}
    		var index = NativeApplication.nativeApplication.__openedWindows.indexOf(this);
    		if (index != -1)
    		{
    			NativeApplication.nativeApplication.__openedWindows.splice(index, 1);
    		}

    		#if openfl_pool_events
    		var closeEvent = Event.__pool.get();
    		closeEvent.type = Event.CLOSE;
    		#else
    		var closeEvent = new Event(Event.CLOSE);
    		#end

    		dispatchEvent(closeEvent);

    		#if openfl_pool_events
    		Event.__pool.release(closeEvent);
    		#end
    	}
    @:noCompletion private function window_onFocusIn():Void
    	{
    		if (__active)
    		{
    			return;
    		}

    		__active = true;
    		NativeApplication.nativeApplication.__activeWindow = this;

    		#if openfl_pool_events
    		var activateEvent = Event.__pool.get();
    		activateEvent.type = Event.ACTIVATE;
    		#else
    		var activateEvent = new Event(Event.ACTIVATE);
    		#end

    		dispatchEvent(activateEvent);

    		#if openfl_pool_events
    		Event.__pool.release(activateEvent);
    		#end

    		// TODO: dispatch only when the previously focused window was from
    		// a different application

    		#if openfl_pool_events
    		var activateEvent = Event.__pool.get();
    		activateEvent.type = Event.ACTIVATE;
    		#else
    		var activateEvent = new Event(Event.ACTIVATE);
    		#end

    		NativeApplication.nativeApplication.dispatchEvent(activateEvent);

    		#if openfl_pool_events
    		Event.__pool.release(activateEvent);
    		#end
    	}
    @:noCompletion private function window_onFocusOut():Void
    	{
    		if (!__active)
    		{
    			return;
    		}

    		__active = false;

    		__mouseButtonDown = false;
    		__stopStartMove();

    		if (NativeApplication.nativeApplication.__activeWindow == this)
    		{
    			NativeApplication.nativeApplication.__activeWindow = null;
    			// TODO: dispatch only when the next focused window isn't a part of
    			// this application

    			#if openfl_pool_events
    			var deactivateEvent = Event.__pool.get();
    			deactivateEvent.type = Event.DEACTIVATE;
    			#else
    			var deactivateEvent = new Event(Event.DEACTIVATE);
    			#end

    			NativeApplication.nativeApplication.dispatchEvent(deactivateEvent);

    			#if openfl_pool_events
    			Event.__pool.release(deactivateEvent);
    			#end
    		}

    		#if openfl_pool_events
    		var deactivateEvent = Event.__pool.get();
    		deactivateEvent.type = Event.DEACTIVATE;
    		#else
    		var deactivateEvent = new Event(Event.DEACTIVATE);
    		#end

    		dispatchEvent(deactivateEvent);

    		#if openfl_pool_events
    		Event.__pool.release(deactivateEvent);
    		#end
    	}
    @:noCompletion private function window_onMaximize():Void
    	{
    		var beforeDisplayState = __previousDisplayState;
    		var afterDisplayState = NativeWindowDisplayState.MAXIMIZED;
    		__previousDisplayState = afterDisplayState;
    		dispatchEvent(new NativeWindowDisplayStateEvent(NativeWindowDisplayStateEvent.DISPLAY_STATE_CHANGE, false, false, beforeDisplayState,
    			afterDisplayState));
    	}
    @:noCompletion private function window_onMinimize():Void
    	{
    		var beforeDisplayState = __previousDisplayState;
    		var afterDisplayState = NativeWindowDisplayState.MINIMIZED;
    		__previousDisplayState = afterDisplayState;
    		dispatchEvent(new NativeWindowDisplayStateEvent(NativeWindowDisplayStateEvent.DISPLAY_STATE_CHANGE, false, false, beforeDisplayState,
    			afterDisplayState));
    	}
    @:noCompletion private function window_onMove(x:Float, y:Float):Void
    	{
    		var beforeBounds = new Rectangle(__previousX, __previousY, __window.width, __window.height);
    		var afterBounds = new Rectangle(__window.x, __window.y, __window.width, __window.height);
    		__previousX = __window.x;
    		__previousY = __window.y;
    		dispatchEvent(new NativeWindowBoundsEvent(NativeWindowBoundsEvent.MOVE, false, false, beforeBounds, afterBounds));
    	}
    @:noCompletion private function window_onResize(width:Float, height:Float):Void
    	{
    		var beforeBounds = new Rectangle(__window.x, __window.y, __previousWidth, __previousHeight);
    		var afterBounds = new Rectangle(__window.x, __window.y, __window.width, __window.height);
    		__previousWidth = __window.width;
    		__previousHeight = __window.height;
    		dispatchEvent(new NativeWindowBoundsEvent(NativeWindowBoundsEvent.RESIZE, false, false, beforeBounds, afterBounds));
    	}
    @:noCompletion private function window_onRestore():Void
    	{
    		var beforeDisplayState = __previousDisplayState;
    		var afterDisplayState = NativeWindowDisplayState.NORMAL;
    		__previousDisplayState = afterDisplayState;
    		dispatchEvent(new NativeWindowDisplayStateEvent(NativeWindowDisplayStateEvent.DISPLAY_STATE_CHANGE, false, false, beforeDisplayState,
    			afterDisplayState));
    	}
}
