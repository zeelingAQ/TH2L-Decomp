package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FullScreenEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.FullScreenEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.FullScreenEvent.boot");
    }
    public override function clone():FullScreenEvent
    	{
    		var event = new FullScreenEvent(type, bubbles, cancelable, fullScreen, interactive);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, fullScreen:Bool = false, interactive:Bool = false)
    	{
    		// TODO: What is the "activating" value supposed to be?

    		super(type, bubbles, cancelable);

    		this.fullScreen = fullScreen;
    		this.interactive = interactive;
    	}
    public override function toString():String
    	{
    		return __formatToString("FullscreenEvent", ["type", "bubbles", "cancelable", "fullscreen", "interactive"]);
    	}
}
