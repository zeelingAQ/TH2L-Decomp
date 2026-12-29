package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeWindowDisplayStateEvent {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.NativeWindowDisplayStateEvent.boot");
    }
    public override function clone():NativeWindowDisplayStateEvent
    	{
    		var event = new NativeWindowDisplayStateEvent(type, bubbles, cancelable, beforeDisplayState, afterDisplayState);

    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, beforeDisplayState:NativeWindowDisplayState = null,
    			afterDisplayState:NativeWindowDisplayState = null)
    	{
    		super(type, bubbles, cancelable);
    		this.beforeDisplayState = beforeDisplayState;
    		this.afterDisplayState = afterDisplayState;
    	}
    public override function toString():String
    	{
    		return __formatToString("NativeWindowDisplayStateEvent", ["type", "bubbles", "cancelable", "beforeDisplayState", "afterDisplayState"]);
    	}
}
