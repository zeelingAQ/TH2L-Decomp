package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class IOErrorEvent {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.IOErrorEvent.boot");
    }
    public override function clone():IOErrorEvent
    	{
    		var event = new IOErrorEvent(type, bubbles, cancelable, text, errorID);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = true, cancelable:Bool = false, text:String = "", id:Int = 0)
    	{
    		super(type, bubbles, cancelable, text, id);
    	}
    public override function toString():String
    	{
    		return __formatToString("IOErrorEvent", ["type", "bubbles", "cancelable", "text", "errorID"]);
    	}
}
