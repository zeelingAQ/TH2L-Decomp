package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Window {
    // ---- 字段（成员表实证，7 个）----
    public var display:Dynamic;
    public var hidden:Dynamic;
    public var scale:Dynamic;
    public var cursor:Dynamic;
    public var displayMode:Dynamic;
    public var frameRate:Dynamic;
    public var mouseLock:Dynamic;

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
    public function focus():Void
    	{
    		__backend.focus();
    	}
    @:noCompletion private inline function get_borderless():Bool
    	{
    		return __borderless;
    	}
    public function get_cursor():Dynamic {
        return cursor;
    }
    public function get_display():Dynamic {
        return display;
    }
    public function get_displayMode():Dynamic {
        return displayMode;
    }
    public function get_frameRate():Dynamic {
        return frameRate;
    }
    @:noCompletion private inline function get_fullscreen():Bool
    	{
    		return __fullscreen;
    	}
    @:noCompletion private inline function get_height():Int
    	{
    		return __height;
    	}
    public function get_hidden():Dynamic {
        return hidden;
    }
    @:noCompletion private inline function get_maxHeight():Int
    	{
    		return __maxHeight;
    	}
    @:noCompletion private inline function get_maxWidth():Int
    	{
    		return __maxWidth;
    	}
    @:noCompletion private inline function get_maximized():Bool
    	{
    		return __maximized;
    	}
    @:noCompletion private inline function get_minHeight():Int
    	{
    		return __minHeight;
    	}
    @:noCompletion private inline function get_minWidth():Int
    	{
    		return __minWidth;
    	}
    @:noCompletion private inline function get_minimized():Bool
    	{
    		return __minimized;
    	}
    public function get_mouseLock():Dynamic {
        return mouseLock;
    }
    @:noCompletion private function get_opacity():Float
    	{
    		return __backend.getOpacity();
    	}
    @:noCompletion private inline function get_resizable():Bool
    	{
    		return __resizable;
    	}
    public function get_scale():Dynamic {
        return scale;
    }
    @:noCompletion private inline function get_textInputEnabled():Bool
    	{
    		return __backend.getTextInputEnabled();
    	}
    @:noCompletion private inline function get_title():String
    	{
    		return __title;
    	}
    @:noCompletion private inline function get_visible():Bool
    	{
    		return !__hidden;
    	}
    public function get_vsync():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.get_vsync");
    }
    @:noCompletion private inline function get_width():Int
    	{
    		return __width;
    	}
    @:noCompletion private inline function get_x():Int
    	{
    		return __x;
    	}
    @:noCompletion private inline function get_y():Int
    	{
    		return __y;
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
    public function setMaxSize(width:Int, height:Int):Void
    	{
    		__backend.setMaxSize(width, height);

    		__maxWidth = width;
    		__maxHeight = height;
    		if (__width > __maxWidth || __height > __maxHeight) {
    			resize(__width, __height);
    		}
    	}
    public function setMinSize(width:Int, height:Int):Void
    	{
    		__backend.setMinSize(width, height);

    		__minWidth = width;
    		__minHeight = height;
    		if (__width < __minWidth || __height < __minHeight) {
    			resize(__width, __height);
    		}
    	}
    public function setTextInputRect(value:Rectangle):Rectangle
    	{
    		return __backend.setTextInputRect(value);
    	}
    @:noCompletion private function set_borderless(value:Bool):Bool
    	{
    		return __borderless = __backend.setBorderless(value);
    	}
    public function set_cursor(v:Dynamic):Dynamic {
        return cursor = v;
    }
    public function set_displayMode(v:Dynamic):Dynamic {
        return displayMode = v;
    }
    public function set_frameRate(v:Dynamic):Dynamic {
        return frameRate = v;
    }
    @:noCompletion private function set_fullscreen(value:Bool):Bool
    	{
    		return __fullscreen = __backend.setFullscreen(value);
    	}
    @:noCompletion private function set_height(value:Int):Int
    	{
    		resize(__width, value);
    		return __height;
    	}
    @:noCompletion private function set_maxHeight(value:Int):Int
    	{
    		setMaxSize(__maxWidth, value);
    		return __maxHeight;
    	}
    @:noCompletion private function set_maxWidth(value:Int):Int
    	{
    		setMinSize(value, __maxHeight);
    		return __maxWidth;
    	}
    @:noCompletion private inline function set_maximized(value:Bool):Bool
    	{
    		__minimized = false;
    		return __maximized = __backend.setMaximized(value);
    	}
    @:noCompletion private function set_minHeight(value:Int):Int
    	{
    		setMinSize(__minWidth, value);
    		return __minHeight;
    	}
    @:noCompletion private function set_minWidth(value:Int):Int
    	{
    		setMinSize(value, __minHeight);
    		return __minWidth;
    	}
    @:noCompletion private function set_minimized(value:Bool):Bool
    	{
    		__maximized = false;
    		return __minimized = __backend.setMinimized(value);
    	}
    public function set_mouseLock(v:Dynamic):Dynamic {
        return mouseLock = v;
    }
    @:noCompletion private function set_opacity(value:Float):Float
    	{
    		__backend.setOpacity(value);
    		return value;
    	}
    @:noCompletion private function set_resizable(value:Bool):Bool
    	{
    		__resizable = __backend.setResizable(value);
    		return __resizable;
    	}
    @:noCompletion private inline function set_textInputEnabled(value:Bool):Bool
    	{
    		return __backend.setTextInputEnabled(value);
    	}
    @:noCompletion private function set_title(value:String):String
    	{
    		return __title = __backend.setTitle(value);
    	}
    @:noCompletion private function set_visible(value:Bool):Bool
    	{
    		__hidden = !__backend.setVisible(value);
    		return !__hidden;
    	}
    public function set_vsync():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Window.set_vsync");
    }
    @:noCompletion private function set_width(value:Int):Int
    	{
    		resize(value, __height);
    		return __width;
    	}
    @:noCompletion private function set_x(value:Int):Int
    	{
    		move(value, __y);
    		return __x;
    	}
    @:noCompletion private function set_y(value:Int):Int
    	{
    		move(__x, value);
    		return __y;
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
