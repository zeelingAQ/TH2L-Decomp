package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeWindow {
    // ---- 字段（成员表实证，53 个）----
    public var get_stage:Dynamic;
    public var get_x:Dynamic;
    public var set_x:Dynamic;
    public var get_y:Dynamic;
    public var set_y:Dynamic;
    public var get_width:Dynamic;
    public var set_width:Dynamic;
    public var get_height:Dynamic;
    public var set_height:Dynamic;
    public var get_bounds:Dynamic;
    public var set_bounds:Dynamic;
    public var get_title:Dynamic;
    public var set_title:Dynamic;
    public var get_visible:Dynamic;
    public var set_visible:Dynamic;
    public var get_systemChrome:Dynamic;
    public var get_displayState:Dynamic;
    public var get_active:Dynamic;
    public var get_closed:Dynamic;
    public var get_maximizable:Dynamic;
    public var get_minimizable:Dynamic;
    public var get_owner:Dynamic;
    public var get_renderMode:Dynamic;
    public var get_resizable:Dynamic;
    public var get_transparent:Dynamic;
    public var get_minSize:Dynamic;
    public var set_minSize:Dynamic;
    public var get_maxSize:Dynamic;
    public var set_maxSize:Dynamic;
    public var activate:Dynamic;
    public var close:Dynamic;
    public var minimize:Dynamic;
    public var maximize:Dynamic;
    public var restore:Dynamic;
    public var listOwnedWindows:Dynamic;
    public var window_onFocusIn:Dynamic;
    public var window_onFocusOut:Dynamic;
    public var window_onMove:Dynamic;
    public var window_onResize:Dynamic;
    public var window_onMinimize:Dynamic;
    public var window_onMaximize:Dynamic;
    public var window_onRestore:Dynamic;
    public var window_onClose:Dynamic;
    public var get_isSupported:Dynamic;
    public var get_supportsMenu:Dynamic;
    public var get_supportsTransparency:Dynamic;
    public var maximizable:Dynamic;
    public var minimizable:Dynamic;
    public var owner:Dynamic;
    public var renderMode:Dynamic;
    public var resizable:Dynamic;
    public var systemChrome:Dynamic;
    public var transparent:Dynamic;

    public function activate():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.activate");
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
    public function get_active():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_active");
    }
    public function get_bounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_bounds");
    }
    public function get_closed():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_closed");
    }
    public function get_displayState():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_displayState");
    }
    public function get_height():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_height");
    }
    public function get_isSupported():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_isSupported");
    }
    public function get_maxSize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_maxSize");
    }
    public function get_maximizable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_maximizable");
    }
    public function get_minSize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_minSize");
    }
    public function get_minimizable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_minimizable");
    }
    public function get_owner():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_owner");
    }
    public function get_renderMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_renderMode");
    }
    public function get_resizable():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_resizable");
    }
    public function get_stage():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_stage");
    }
    public function get_supportsMenu():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_supportsMenu");
    }
    public function get_supportsTransparency():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_supportsTransparency");
    }
    public function get_systemChrome():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_systemChrome");
    }
    public function get_title():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_title");
    }
    public function get_transparent():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_transparent");
    }
    public function get_visible():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_visible");
    }
    public function get_width():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_width");
    }
    public function get_x():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_x");
    }
    public function get_y():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.get_y");
    }
    public function listOwnedWindows():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.listOwnedWindows");
    }
    public function maximize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.maximize");
    }
    public function minimize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.minimize");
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
    public function restore():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.restore");
    }
    public function set_bounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_bounds");
    }
    public function set_height():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_height");
    }
    public function set_maxSize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_maxSize");
    }
    public function set_minSize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_minSize");
    }
    public function set_title():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_title");
    }
    public function set_visible():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_visible");
    }
    public function set_width():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_width");
    }
    public function set_x():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_x");
    }
    public function set_y():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.set_y");
    }
    public function window_onClose():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onClose");
    }
    public function window_onFocusIn():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onFocusIn");
    }
    public function window_onFocusOut():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onFocusOut");
    }
    public function window_onMaximize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onMaximize");
    }
    public function window_onMinimize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onMinimize");
    }
    public function window_onMove():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onMove");
    }
    public function window_onResize():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onResize");
    }
    public function window_onRestore():Dynamic {
        throw new haxe.Exception("TODO openfl.display.NativeWindow.window_onRestore");
    }
}
