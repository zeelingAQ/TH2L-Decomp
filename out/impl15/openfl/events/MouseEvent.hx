package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MouseEvent {

    @:noCompletion private static function __create(type:String, button:Int, clickCount:Int, stageX:Float, stageY:Float, local:Point,
    			target:InteractiveObject, delta:Int = 0):MouseEvent
    	{
    		var event = new MouseEvent(type, true, false, local.x, local.y, null, __ctrlKey, __altKey, __shiftKey, __buttonDown, delta, __commandKey,
    			__controlKey, clickCount);
    		event.stageX = stageX;
    		event.stageY = stageY;
    		event.target = target;

    		return event;
    	}
    @:noCompletion private override function __init():Void
    	{
    		super.__init();
    		bubbles = true;
    		shiftKey = false;
    		altKey = false;
    		ctrlKey = false;
    		relatedObject = null;
    		delta = 0;
    		localX = 0;
    		localY = 0;
    		buttonDown = false;
    		commandKey = false;
    		controlKey = false;
    		clickCount = 0;

    		isRelatedObjectInaccessible = false;
    		stageX = Math.NaN;
    		stageY = Math.NaN;

    		__updateAfterEventFlag = false;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.MouseEvent.boot");
    }
    public function clone():MouseEvent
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
    public function toString():String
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
