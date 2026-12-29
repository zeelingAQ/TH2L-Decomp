package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DataEvent {

    @:noCompletion private override function __init():Void
    	{
    		super.__init();
    		data = "";
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.DataEvent.boot");
    }
    public function clone():DataEvent
    	{
    		var event = new DataEvent(type, bubbles, cancelable, data);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, data:String = "")
    	{
    		super(type, bubbles, cancelable);

    		this.data = data;
    	}
    public function toString():String
    	{
    		return __formatToString("DataEvent", ["type", "bubbles", "cancelable", "data"]);
    	}
}
