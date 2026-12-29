package flixel.input.mouse;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMouseEvent {

    public function add():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.add");
    }
    public function destroy():Void
    	{
    		object = null;
    		sprite = null;
    		onMouseDown = null;
    		onMouseUp = null;
    		onMouseClick = null;
    		onMouseDoubleClick = null;
    		onMouseOver = null;
    		onMouseOut = null;
    		onMouseMove = null;
    		onMouseWheel = null;
    		mouseButtons = null;
    	}
    public function isObjectMouseChildren():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.isObjectMouseChildren");
    }
    public function isObjectMouseEnabled():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.isObjectMouseEnabled");
    }
    function new(object:T, onMouseDown:T->Void, onMouseUp:T->Void, onMouseOver:T->Void, onMouseOut:T->Void,
    		mouseChildren:Bool, mouseEnabled:Bool, pixelPerfect:Bool, mouseButtons:Null<Array<FlxMouseButtonID>>)
    	{
    		this.object = object;
    		this.onMouseDown = onMouseDown;
    		this.onMouseUp = onMouseUp;
    		this.onMouseOver = onMouseOver;
    		this.onMouseOut = onMouseOut;
    		this.mouseChildren = mouseChildren;
    		this.mouseEnabled = mouseEnabled;
    		this.pixelPerfect = pixelPerfect;
    		this.mouseButtons = (mouseButtons == null) ? [FlxMouseButtonID.LEFT] : mouseButtons;

    		if ((object is FlxSprite))
    		{
    			sprite = cast object;
    		}
    	}
    public function remove():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.remove");
    }
    public static inline function removeAll():Void
    	{
    		globalManager.removeAll();
    	}
    public static inline function reorder():Void
    	{
    		globalManager.reorder();
    	}
    public function setMouseClickCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseClickCallback");
    }
    public function setMouseDoubleClickCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseDoubleClickCallback");
    }
    public function setMouseDownCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseDownCallback");
    }
    public function setMouseMoveCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseMoveCallback");
    }
    public function setMouseOutCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseOutCallback");
    }
    public function setMouseOverCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseOverCallback");
    }
    public function setMouseUpCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseUpCallback");
    }
    public function setMouseWheelCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setMouseWheelCallback");
    }
    public function setObjectMouseButtons():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setObjectMouseButtons");
    }
    public function setObjectMouseChildren():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setObjectMouseChildren");
    }
    public function setObjectMouseEnabled():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEvent.setObjectMouseEnabled");
    }
}
