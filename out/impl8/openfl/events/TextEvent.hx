package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TextEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.TextEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.TextEvent.boot");
    }
    public override function clone():TextEvent
    	{
    		var event = new TextEvent(type, bubbles, cancelable, text);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, text:String = "")
    	{
    		super(type, bubbles, cancelable);

    		this.text = text;
    	}
    public override function toString():String
    	{
    		return __formatToString("TextEvent", ["type", "bubbles", "cancelable", "text"]);
    	}
}
