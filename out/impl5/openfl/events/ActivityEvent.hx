package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ActivityEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.ActivityEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.ActivityEvent.boot");
    }
    public override function clone():ActivityEvent
    	{
    		var event = new ActivityEvent(type, bubbles, cancelable, activating);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, activating:Bool = false)
    	{
    		super(type, bubbles, cancelable);

    		this.activating = activating;
    	}
    public override function toString():String
    	{
    		return __formatToString("ActivityEvent", ["type", "bubbles", "cancelable", "activating"]);
    	}
}
