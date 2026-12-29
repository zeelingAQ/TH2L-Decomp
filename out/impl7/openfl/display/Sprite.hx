package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Sprite {

    public function __bind():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Sprite.__bind");
    }
    public function __getCursor():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Sprite.__getCursor");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Sprite.__hitTest");
    }
    public function __hitTestHitArea():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Sprite.__hitTestHitArea");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Sprite.__hitTestMask");
    }
    public static function fromTimeline(timeline:Timeline):Sprite
    	{
    		var sprite = new Sprite();
    		timeline.initializeSprite(sprite);
    		return sprite;
    	}
    private function get_buttonMode():Bool;
    	private function get_dropTarget():DisplayObject;
    	private function get_graphics():Graphics;
    	private function get_hitArea():Sprite;
    	private function get_soundTransform():SoundTransform;
    	private function get_useHandCursor():Bool;
    	private function set_buttonMode(value:Bool):Bool;
    	private function set_hitArea(value:Sprite):Sprite;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }
    #else
    typedef Sprite = openfl.display.Sprite;
    #end
    private function get_graphics():Graphics;
    	private function get_hitArea():Sprite;
    	private function get_soundTransform():SoundTransform;
    	private function get_useHandCursor():Bool;
    	private function set_buttonMode(value:Bool):Bool;
    	private function set_hitArea(value:Sprite):Sprite;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }
    #else
    typedef Sprite = openfl.display.Sprite;
    #end
    public function get_tabEnabled():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Sprite.get_tabEnabled");
    }
    public function new()
    	{
    		super();

    		__drawableType = SPRITE;
    		__buttonMode = false;
    		useHandCursor = true;

    		if (__pendingBindLibrary != null)
    		{
    			var library = __pendingBindLibrary;
    			var className = __pendingBindClassName;
    			__pendingBindLibrary = null;
    			__pendingBindClassName = null;
    			library.bind(className, this);
    		}
    		else if (__constructor != null)
    		{
    			var method = __constructor;
    			__constructor = null;
    			method(this);
    		}
    	}
    private function set_buttonMode(value:Bool):Bool;
    	private function set_hitArea(value:Sprite):Sprite;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHandCursor(value:Bool):Bool;
    	#end
    }
    #else
    typedef Sprite = openfl.display.Sprite;
    #end
    public function startDrag(lockCenter:Bool = false, bounds:Rectangle = null):Void
    	{
    		if (stage != null)
    		{
    			stage.__startDrag(this, lockCenter, bounds);
    		}
    	}
    public function stopDrag():Void
    	{
    		if (stage != null)
    		{
    			stage.__stopDrag(this);
    		}
    	}
}
