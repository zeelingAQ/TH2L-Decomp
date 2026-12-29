package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FocusEvent {

    @:noCompletion private override function __init():Void
    	{
    		super.__init();
    		keyCode = 0;
    		shiftKey = false;
    		relatedObject = null;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.FocusEvent.boot");
    }
    public function clone():FocusEvent
    	{
    		var event = new FocusEvent(type, bubbles, cancelable, relatedObject, shiftKey, keyCode);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, relatedObject:InteractiveObject = null, shiftKey:Bool = false,
    			keyCode:Int = 0)
    	{
    		super(type, bubbles, cancelable);

    		this.keyCode = keyCode;
    		this.shiftKey = shiftKey;
    		this.relatedObject = relatedObject;
    	}
    public function toString():String
    	{
    		return __formatToString("FocusEvent", ["type", "bubbles", "cancelable", "relatedObject", "shiftKey", "keyCode"]);
    	}
}
