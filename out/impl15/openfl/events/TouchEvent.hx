package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TouchEvent {

    @:noCompletion private static function __create(type:String, /*event:lime.ui.TouchEvent,*/ touch:Dynamic /*js.html.Touch*/, stageX:Float, stageY:Float,
    			local:Point, target:InteractiveObject):TouchEvent
    	{
    		var evt = new TouchEvent(type, true, false, 0, true, local.x, local.y, 1, 1, 1);
    		evt.stageX = stageX;
    		evt.stageY = stageY;
    		evt.target = target;

    		return evt;
    	}
    @:noCompletion private override function __init():Void
    	{
    		super.__init();
    		bubbles = true;
    		touchPointID = 0;
    		isPrimaryTouchPoint = false;
    		localX = 0;
    		localY = 0;
    		sizeX = 0;
    		sizeY = 0;
    		pressure = 0;
    		relatedObject = null;
    		ctrlKey = false;
    		altKey = false;
    		shiftKey = false;
    		commandKey = false;
    		controlKey = false;

    		stageX = Math.NaN;
    		stageY = Math.NaN;

    		__updateAfterEventFlag = false;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.TouchEvent.boot");
    }
    public function clone():TouchEvent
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
    public function toString():String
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
