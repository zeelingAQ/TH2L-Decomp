package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ErrorEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.ErrorEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.ErrorEvent.boot");
    }
    public override function clone():ErrorEvent
    	{
    		var event = new ErrorEvent(type, bubbles, cancelable, text, errorID);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, text:String = "", id:Int = 0):Void
    	{
    		super(type, bubbles, cancelable, text);
    		errorID = id;
    	}
    public override function toString():String
    	{
    		return __formatToString("ErrorEvent", ["type", "bubbles", "cancelable", "text", "errorID"]);
    	}
}
