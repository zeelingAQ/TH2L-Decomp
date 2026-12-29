package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class KeyboardEvent {

    @:noCompletion private override function __init():Void
    	{
    		super.__init();
    		charCode = 0;
    		keyCode = 0;
    		keyLocation = STANDARD;
    		ctrlKey = false;
    		altKey = false;
    		shiftKey = false;

    		#if !openfl_doc_gen
    		controlKey = false;
    		commandKey = false;
    		#end

    		__updateAfterEventFlag = false;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.KeyboardEvent.boot");
    }
    public function clone():KeyboardEvent
    	{
    		var event = new KeyboardEvent(type, bubbles, cancelable, charCode, keyCode, keyLocation, ctrlKey, altKey, shiftKey
    			#if !openfl_doc_gen, controlKey, commandKey #end);

    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		return event;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false, charCodeValue:Int = 0, keyCodeValue:Int = 0,
    			keyLocationValue:KeyLocation = null, ctrlKeyValue:Bool = false, altKeyValue:Bool = false, shiftKeyValue:Bool = false,
    			controlKeyValue:Bool = false, commandKeyValue:Bool = false)
    	{
    		super(type, bubbles, cancelable);

    		charCode = charCodeValue;
    		keyCode = keyCodeValue;
    		keyLocation = keyLocationValue != null ? keyLocationValue : KeyLocation.STANDARD;
    		ctrlKey = ctrlKeyValue;
    		altKey = altKeyValue;
    		shiftKey = shiftKeyValue;

    		#if !openfl_doc_gen
    		controlKey = controlKeyValue;
    		commandKey = commandKeyValue;
    		#end

    		__updateAfterEventFlag = false;
    	}
    public function toString():String
    	{
    		return __formatToString("KeyboardEvent", [
    			"type",
    			"bubbles",
    			"cancelable",
    			"charCode",
    			"keyCode",
    			"keyLocation",
    			"ctrlKey",
    			"altKey",
    			"shiftKey"
    		]);
    	}
    public function updateAfterEvent():Void
    	{
    		__updateAfterEventFlag = true;
    	}
}
