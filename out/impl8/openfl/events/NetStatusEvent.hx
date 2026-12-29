package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NetStatusEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.NetStatusEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.NetStatusEvent.boot");
    }
    public override function clone():NetStatusEvent
    	{
    		var event = new NetStatusEvent(type, bubbles, cancelable, info);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, info:Dynamic = null):Void
    	{
    		this.info = info;

    		super(type, bubbles, cancelable);
    	}
    public override function toString():String
    	{
    		return __formatToString("NetStatusEvent", ["type", "bubbles", "cancelable", "info"]);
    	}
}
