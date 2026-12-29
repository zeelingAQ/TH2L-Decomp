package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class UncaughtErrorEvent {

    @:noCompletion private override function __init():Void
    	{
    		super.__init();
    		bubbles = true;
    		cancelable = true;
    		error = null;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.UncaughtErrorEvent.boot");
    }
    public function clone():UncaughtErrorEvent
    	{
    		var event = new UncaughtErrorEvent(type, bubbles, cancelable, error);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = true, cancelable:Bool = true, error:Dynamic = null)
    	{
    		super(type, bubbles, cancelable);

    		this.error = error;
    	}
    public function toString():String
    	{
    		return __formatToString("UncaughtErrorEvent", ["type", "bubbles", "cancelable", "error"]);
    	}
}
