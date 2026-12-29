package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TouchEvent {

    public function __create():Dynamic {
        throw new haxe.Exception("TODO openfl.events.TouchEvent.__create");
    }
    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.TouchEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.TouchEvent.boot");
    }
    public override function clone():TouchEvent
    	{
    		var event = new TouchEvent(type, bubbles, cancelable, touchPointID, isPrimaryTouchPoint, localX, localY, sizeX, sizeY, pressure, relatedObject,
    			ctrlKey, altKey, shiftKey, commandKey, controlKey);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = true, cancelable:Bool = false, touchPointID:Int = 0, isPrimaryTouchPoint:Bool = false, localX:Float = 0,
    			localY:Float = 0, sizeX:Float = 0, sizeY:Float = 0, pressure:Float = 0, relatedObject:InteractiveObject = null, ctrlKey:Bool = false,
    			altKey:Bool = false, shiftKey:Bool = false, commandKey:Bool = false, controlKey:Bool = false, timestamp:Float = 0, touchIntent:String = null,
    			samples:ByteArray = null, isTouchPointCanceled:Bool = false)
    	{
    		super(type, bubbles, cancelable);

    		this.touchPointID = touchPointID;
    		this.isPrimaryTouchPoint = isPrimaryTouchPoint;
    		this.localX = localX;
    		this.localY = localY;
    		this.sizeX = sizeX;
    		this.sizeY = sizeY;
    		this.pressure = pressure;
    		this.relatedObject = relatedObject;
    		this.ctrlKey = ctrlKey;
    		this.altKey = altKey;
    		this.shiftKey = shiftKey;
    		this.commandKey = commandKey;
    		this.controlKey = controlKey;

    		stageX = Math.NaN;
    		stageY = Math.NaN;

    		__updateAfterEventFlag = false;
    	}
    public override function toString():String
    	{
    		return __formatToString("TouchEvent", [
    			"type",
    			"bubbles",
    			"cancelable",
    			"touchPointID",
    			"isPrimaryTouchPoint",
    			"localX",
    			"localY",
    			"sizeX",
    			"sizeY",
    			"pressure",
    			"relatedObject",
    			"ctrlKey",
    			"altKey",
    			"shiftKey",
    			"commandKey",
    			"controlKey"
    		]);
    	}
    public function updateAfterEvent():Void
    	{
    		__updateAfterEventFlag = true;
    	}
}
