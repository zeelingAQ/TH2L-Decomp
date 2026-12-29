package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeWindowBoundsEvent {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.NativeWindowBoundsEvent.boot");
    }
    public override function clone():NativeWindowBoundsEvent
    	{
    		var event = new NativeWindowBoundsEvent(type, bubbles, cancelable, beforeBounds, afterBounds);

    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, beforeBounds:Rectangle = null, afterBounds:Rectangle = null)
    	{
    		super(type, bubbles, cancelable);
    		this.beforeBounds = beforeBounds;
    		this.afterBounds = afterBounds;
    	}
    public override function toString():String
    	{
    		return __formatToString("NativeWindowBoundsEvent", ["type", "bubbles", "cancelable", "beforeBounds", "afterBounds"]);
    	}
}
