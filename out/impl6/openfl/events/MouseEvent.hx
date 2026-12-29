package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MouseEvent {

    public function __create():Dynamic {
        throw new haxe.Exception("TODO openfl.events.MouseEvent.__create");
    }
    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.MouseEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.MouseEvent.boot");
    }
    public override function clone():MouseEvent
    	{
    		var event = new MouseEvent(type, bubbles, cancelable, localX, localY, relatedObject, ctrlKey, altKey, shiftKey, buttonDown, delta, commandKey,
    			controlKey, clickCount);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = true, cancelable:Bool = false, localX:Float = 0, localY:Float = 0, relatedObject:InteractiveObject = null,
    			ctrlKey:Bool = false, altKey:Bool = false, shiftKey:Bool = false, buttonDown:Bool = false, delta:Int = 0, commandKey:Bool = false,
    			controlKey:Bool = false, clickCount:Int = 0)
    	{
    		super(type, bubbles, cancelable);

    		this.shiftKey = shiftKey;
    		this.altKey = altKey;
    		this.ctrlKey = ctrlKey;
    		this.bubbles = bubbles;
    		this.relatedObject = relatedObject;
    		this.delta = delta;
    		this.localX = localX;
    		this.localY = localY;
    		this.buttonDown = buttonDown;
    		this.commandKey = commandKey;
    		this.controlKey = controlKey;
    		this.clickCount = clickCount;

    		isRelatedObjectInaccessible = false;
    		stageX = Math.NaN;
    		stageY = Math.NaN;

    		__updateAfterEventFlag = false;
    	}
    public override function toString():String
    	{
    		return __formatToString("MouseEvent", [
    			"type",
    			"bubbles",
    			"cancelable",
    			"localX",
    			"localY",
    			"relatedObject",
    			"ctrlKey",
    			"altKey",
    			"shiftKey",
    			"buttonDown",
    			"delta"
    		]);
    	}
    public function updateAfterEvent():Void
    	{
    		__updateAfterEventFlag = true;
    	}
}
