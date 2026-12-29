package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Event {

    public function formatToString(className:String, args:haxe.Rest<String>):String
    	{
    		return __formatToString(className, args);
    	}
    @:noCompletion private function __init():Void
    	{
    		// type = null;
    		target = null;
    		currentTarget = null;
    		bubbles = false;
    		cancelable = false;
    		eventPhase = AT_TARGET;
    		__isCanceled = false;
    		__isCanceledNow = false;
    		__preventDefault = false;
    		__dispatching = false;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.boot");
    }
    public function clone():Event
    	{
    		var event = new Event(type, bubbles, cancelable);
    		event.eventPhase = eventPhase;
    		event.target = target;
    		event.currentTarget = currentTarget;
    		return event;
    	}
    public function formatToString(className:String, args:haxe.Rest<String>):String
    	{
    		return __formatToString(className, args);
    	}
    public function isDefaultPrevented():Bool
    	{
    		return __preventDefault;
    	}
    public function new()
    	{
    		#if !macro
    		canceled = false;
    		__listeners = new Array();
    		__priorities = new Array<Int>();
    		__repeat = new Array<Bool>();
    		#end
    	}
    public function preventDefault():Void
    	{
    		if (cancelable)
    		{
    			__preventDefault = true;
    		}
    	}
    public function stopImmediatePropagation():Void
    	{
    		__isCanceled = true;
    		__isCanceledNow = true;
    	}
    public function stopPropagation():Void
    	{
    		__isCanceled = true;
    	}
    public function toString():String {
    				return formatToString("PingEvent", "type", "bubbles", "cancelable", "eventPhase", "URL");
    			}
}
