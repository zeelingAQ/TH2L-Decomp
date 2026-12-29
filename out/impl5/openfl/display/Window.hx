package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Window {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Window.boot");
    }
    public function close():Void
    	{
    		destroy();
    		#if FLX_DEBUG
    		FlxG.game.debugger.removeWindow(this);
    		#end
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
}
