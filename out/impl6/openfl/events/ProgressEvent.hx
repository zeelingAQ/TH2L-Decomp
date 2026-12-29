package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ProgressEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.ProgressEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.ProgressEvent.boot");
    }
    public override function clone():ProgressEvent
    	{
    		var event = new ProgressEvent(type, bubbles, cancelable, bytesLoaded, bytesTotal);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, bytesLoaded:Float = 0, bytesTotal:Float = 0)
    	{
    		super(type, bubbles, cancelable);

    		this.bytesLoaded = bytesLoaded;
    		this.bytesTotal = bytesTotal;
    	}
    public override function toString():String
    	{
    		return __formatToString("ProgressEvent", ["type", "bubbles", "cancelable", "bytesLoaded", "bytesTotal"]);
    	}
}
