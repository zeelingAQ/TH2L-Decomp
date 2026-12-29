package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GameInputEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.GameInputEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.GameInputEvent.boot");
    }
    public override function clone():GameInputEvent
    	{
    		var event = new GameInputEvent(type, bubbles, cancelable, device);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = true, cancelable:Bool = false, device:GameInputDevice = null)
    	{
    		super(type, bubbles, cancelable);

    		this.device = device;
    	}
    public override function toString():String
    	{
    		return __formatToString("GameInputEvent", ["type", "bubbles", "cancelable", "device"]);
    	}
}
