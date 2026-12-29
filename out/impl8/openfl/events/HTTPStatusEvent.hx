package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HTTPStatusEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.HTTPStatusEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.HTTPStatusEvent.boot");
    }
    public override function clone():HTTPStatusEvent
    	{
    		var event = new HTTPStatusEvent(type, bubbles, cancelable, status, redirected);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, status:Int = 0, redirected:Bool = false):Void
    	{
    		this.status = status;
    		this.redirected = redirected;

    		super(type, bubbles, cancelable);
    	}
    public override function toString():String
    	{
    		return __formatToString("HTTPStatusEvent", ["type", "bubbles", "cancelable", "status", "redirected"]);
    	}
}
