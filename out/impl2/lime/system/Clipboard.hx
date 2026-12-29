package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Clipboard {
    // ---- 字段（成员表实证，3 个）----
    public var __update:Dynamic;
    public var get_text:Dynamic;
    public var set_text:Dynamic;

    private static function __update():Void
    	{
    		var cacheText = _text;
    		_text = null;

    		#if (lime_cffi && !macro)
    		#if hl
    		var utf = NativeCFFI.lime_clipboard_get_text();
    		if (utf != null)
    		{
    			_text = @:privateAccess String.fromUTF8(utf);
    		}
    		#else
    		_text = NativeCFFI.lime_clipboard_get_text();
    		#end
    		#elseif flash
    		if (FlashClipboard.generalClipboard.hasFormat(TEXT_FORMAT))
    		{
    			_text = FlashClipboard.generalClipboard.getData(TEXT_FORMAT);
    		}
    		#end

    		if (_text != cacheText)
    		{
    			onUpdate.dispatch();
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.system.Clipboard.boot");
    }
    private static function get_text():String
    	{
    		// Native clipboard (except Xorg) calls __update when clipboard changes.

    		#if (flash || js || html5)
    		__update();
    		#elseif linux
    		// Xorg won't call __update until we call set_text at least once.
    		// Details: SDL_x11clipboard.c calls X11_XSetSelectionOwner,
    		// registering this app to receive clipboard events.
    		if (_text == null)
    		{
    			__update();

    			// Call set_text while changing as little as possible. (Rich text
    			// formatting will unavoidably be lost.)
    			set_text(_text);
    		}
    		#end

    		return _text;
    	}
    private static function set_text(value:String):String
    	{
    		var cacheText = _text;
    		_text = value;

    		#if (lime_cffi && !macro)
    		NativeCFFI.lime_clipboard_set_text(value);
    		#elseif flash
    		FlashClipboard.generalClipboard.setData(TEXT_FORMAT, value);
    		#elseif (js && html5)
    		var window = Application.current.window;
    		if (window != null)
    		{
    			window.__backend.setClipboard(value);
    		}
    		#end

    		if (_text != cacheText)
    		{
    			onUpdate.dispatch();
    		}

    		return value;
    	}
}
