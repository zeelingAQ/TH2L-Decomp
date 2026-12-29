package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class RenderEvent {

    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.RenderEvent.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.RenderEvent.boot");
    }
    public override function clone():RenderEvent
    	{
    		var event = new RenderEvent(type, bubbles, cancelable, objectMatrix.clone(), #if flash null #else objectColorTransform.__clone() #end, allowSmoothing);
    		#if !flash
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		#end
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, objectMatrix:Matrix = null, objectColorTransform:ColorTransform = null,
    			allowSmoothing:Bool = true):Void
    	{
    		super(type, bubbles, cancelable);

    		this.objectMatrix = objectMatrix;
    		this.objectColorTransform = objectColorTransform;
    		this.allowSmoothing = allowSmoothing;
    	}
    public override function toString():String
    	{
    		return __formatToString("RenderEvent", ["type", "bubbles", "cancelable"]);
    	}
}
