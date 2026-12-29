package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Window {
    // ---- 字段（成员表实证，80 个）----
    public var display:Dynamic;
    public var hidden:Dynamic;
    public var scale:Dynamic;
    public var alert:Dynamic;
    public var close:Dynamic;
    public var focus:Dynamic;
    public var move:Dynamic;
    public var readPixels:Dynamic;
    public var resize:Dynamic;
    public var setMinSize:Dynamic;
    public var setMaxSize:Dynamic;
    public var setIcon:Dynamic;
    public var toString:Dynamic;
    public var warpMouse:Dynamic;
    public var get_cursor:Dynamic;
    public var set_cursor:Dynamic;
    public var get_display:Dynamic;
    public var get_displayMode:Dynamic;
    public var set_displayMode:Dynamic;
    public var get_borderless:Dynamic;
    public var set_borderless:Dynamic;
    public var get_frameRate:Dynamic;
    public var set_frameRate:Dynamic;
    public var get_fullscreen:Dynamic;
    public var set_fullscreen:Dynamic;
    public var get_height:Dynamic;
    public var set_height:Dynamic;
    public var get_hidden:Dynamic;
    public var get_maxHeight:Dynamic;
    public var set_maxHeight:Dynamic;
    public var get_maximized:Dynamic;
    public var set_maximized:Dynamic;
    public var get_maxWidth:Dynamic;
    public var set_maxWidth:Dynamic;
    public var get_minHeight:Dynamic;
    public var set_minHeight:Dynamic;
    public var get_minimized:Dynamic;
    public var set_minimized:Dynamic;
    public var get_minWidth:Dynamic;
    public var set_minWidth:Dynamic;
    public var get_mouseLock:Dynamic;
    public var set_mouseLock:Dynamic;
    public var get_opacity:Dynamic;
    public var set_opacity:Dynamic;
    public var get_resizable:Dynamic;
    public var set_resizable:Dynamic;
    public var get_scale:Dynamic;
    public var get_textInputEnabled:Dynamic;
    public var set_textInputEnabled:Dynamic;
    public var setTextInputRect:Dynamic;
    public var get_title:Dynamic;
    public var set_title:Dynamic;
    public var get_visible:Dynamic;
    public var set_visible:Dynamic;
    public var get_vsync:Dynamic;
    public var set_vsync:Dynamic;
    public var get_width:Dynamic;
    public var set_width:Dynamic;
    public var get_x:Dynamic;
    public var set_x:Dynamic;
    public var get_y:Dynamic;
    public var set_y:Dynamic;
    public var cursor:Dynamic;
    public var displayMode:Dynamic;
    public var frameRate:Dynamic;
    public var mouseLock:Dynamic;
    public var alert:Dynamic;
    public var close:Dynamic;
    public var focus:Dynamic;
    public var move:Dynamic;
    public var readPixels:Dynamic;
    public var resize:Dynamic;
    public var setMinSize:Dynamic;
    public var setMaxSize:Dynamic;
    public var setTextInputRect:Dynamic;
    public var setIcon:Dynamic;
    public var warpMouse:Dynamic;
    public var get_x:Dynamic;
    public var get_y:Dynamic;
    public var toString:Dynamic;

    public function alert(message:String = null, title:String = null):Void
    	{
    		__backend.alert(message, title);
    	}
    public function close():Void
    	{
    		destroy();
    		#if FLX_DEBUG
    		FlxG.game.debugger.removeWindow(this);
    		#end
    	}
    public function focus():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.focus");
    }
    public function get_borderless():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_borderless");
    }
    public function get_cursor():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_cursor");
    }
    public function get_display():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_display");
    }
    public function get_displayMode():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_displayMode");
    }
    public function get_frameRate():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_frameRate");
    }
    public function get_fullscreen():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_fullscreen");
    }
    public function get_height():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_height");
    }
    public function get_hidden():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_hidden");
    }
    public function get_maxHeight():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_maxHeight");
    }
    public function get_maxWidth():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_maxWidth");
    }
    public function get_maximized():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_maximized");
    }
    public function get_minHeight():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_minHeight");
    }
    public function get_minWidth():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_minWidth");
    }
    public function get_minimized():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_minimized");
    }
    public function get_mouseLock():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_mouseLock");
    }
    public function get_opacity():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_opacity");
    }
    public function get_resizable():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_resizable");
    }
    public function get_scale():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_scale");
    }
    public function get_textInputEnabled():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_textInputEnabled");
    }
    public function get_title():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_title");
    }
    public function get_visible():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_visible");
    }
    public function get_vsync():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_vsync");
    }
    public function get_width():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_width");
    }
    public function get_x():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_x");
    }
    public function get_y():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_y");
    }
    public function move(x:Int, y:Int):Void
    	{
    		__backend.move(x, y);

    		__x = x;
    		__y = y;
    	}
    public function new(title, ?icon, width = 0.0, height = 0.0, resizable = true, ?bounds, closable = false, alwaysOnTop = true)
    	{
    		super();

    		minSize = new Point(50, 30);

    		_width = Std.int(Math.abs(width));
    		_height = Std.int(Math.abs(height));
    		updateBounds(bounds);
    		_drag = new Point();
    		_resizable = resizable;
    		_closable = closable;
    		_alwaysOnTop = alwaysOnTop;

    		_shadow = new Bitmap(new BitmapData(1, 2, true, FlxColor.BLACK));
    		_background = new Bitmap(new BitmapData(1, 1, true, BG_COLOR));
    		_header = new Bitmap(new BitmapData(1, HEADER_HEIGHT, true, HEADER_COLOR));
    		_background.y = _header.height;

    		_title = DebuggerUtil.createTextField(2, -1);
    		_title.alpha = HEADER_ALPHA;
    		_title.text = title;

    		addChild(_shadow);
    		addChild(_background);
    		addChild(_header);
    		addChild(_title);

    		if (icon != null)
    		{
    			DebuggerUtil.fixSize(icon);
    			_icon = new Bitmap(icon);
    			_icon.x = 5;
    			_icon.y = 2;
    			_icon.alpha = HEADER_ALPHA;
    			_title.x = _icon.x + _icon.width + 2;
    			addChild(_icon);
    		}

    		if (_resizable)
    		{
    			_handle = new Bitmap(DebuggerUtil.fixSize(Icon.windowHandle));
    			addChild(_handle);
    		}

    		if (_closable)
    		{
    			_closeButton = new FlxSystemButton(Icon.close, close);
    			_closeButton.alpha = HEADER_ALPHA;
    			addChild(_closeButton);
    		}
    		else
    		{
    			_id = windowAmount;
    			#if FLX_SAVE
    			loadSaveData();
    			#end
    			windowAmount++;
    		}

    		if (_width != 0 || _height != 0)
    		{
    			updateSize();
    		}
    		bound();

    		addEventListener(Event.ENTER_FRAME, init);
    	}
    public function readPixels(rect:Rectangle = null):Image
    	{
    		return __backend.readPixels(rect);
    	}
    public function resize(width:Int, height:Int):Void
    	{
    		__backend.resize(width, height);

    		__width = width;
    		__height = height;
    	}
    public function setIcon(image:Image):Void
    	{
    		if (image == null)
    		{
    			return;
    		}

    		__backend.setIcon(image);
    	}
    public function setMaxSize():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.setMaxSize");
    }
    public function setMinSize():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.setMinSize");
    }
    public function setTextInputRect(value:Rectangle):Rectangle
    	{
    		return __backend.setTextInputRect(value);
    	}
    public function set_borderless():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_borderless");
    }
    public function set_cursor():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_cursor");
    }
    public function set_displayMode():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_displayMode");
    }
    public function set_frameRate():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_frameRate");
    }
    public function set_fullscreen():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_fullscreen");
    }
    public function set_height():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_height");
    }
    public function set_maxHeight():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_maxHeight");
    }
    public function set_maxWidth():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_maxWidth");
    }
    public function set_maximized():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_maximized");
    }
    public function set_minHeight():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_minHeight");
    }
    public function set_minWidth():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_minWidth");
    }
    public function set_minimized():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_minimized");
    }
    public function set_mouseLock():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_mouseLock");
    }
    public function set_opacity():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_opacity");
    }
    public function set_resizable():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_resizable");
    }
    public function set_textInputEnabled():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_textInputEnabled");
    }
    public function set_title():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_title");
    }
    public function set_visible():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_visible");
    }
    public function set_vsync():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_vsync");
    }
    public function set_width():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_width");
    }
    public function set_x():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_x");
    }
    public function set_y():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_y");
    }
    public function toString():String
    	{
    		return "[object Window]";
    	}
    public function warpMouse(x:Int, y:Int):Void
    	{
    		__backend.warpMouse(x, y);
    	}
}
