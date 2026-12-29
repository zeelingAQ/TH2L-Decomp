package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EventDispatcher {

    @:noCompletion private function __addListenerByPriority(list:Array<Listener>, listener:Listener):Void
    	{
    		var numElements:Int = list.length;
    		var addAtPosition:Int = numElements;

    		for (i in 0...numElements)
    		{
    			if (list[i].priority < listener.priority)
    			{
    				addAtPosition = i;

    				break;
    			}
    		}

    		list.insert(addAtPosition, listener);
    	}
    public function dispatchEvent(event:Event):Bool
    	{
    		if (event.__dispatching)
    		{
    			// if the event is already dispatching, it may still need to be
    			// passed to more of the original listeners. to redispatch without
    			// affecting the state of the event object that is passed those
    			// remaining original listeners, we need to create a clone that has
    			// its own distinct state.
    			event = event.__cloneToRedispatch();
    		}
    		event.__dispatching = true;

    		if (__targetDispatcher != null)
    		{
    			event.target = __targetDispatcher;
    		}
    		else
    		{
    			event.target = this;
    		}

    		var result = __dispatchEvent(event);
    		event.__dispatching = false;
    		return result;
    	}
    @:noCompletion private function __removeAllListeners():Void
    	{
    		__eventMap = null;
    		__iterators = null;
    	}
    public function hasEventListener(type:String):Bool
    	{
    		if (__eventMap == null) return false;

    		return __eventMap.exists(type);
    	}
    public function dispatchEvent(event:Event):Bool
    	{
    		if (event.__dispatching)
    		{
    			// if the event is already dispatching, it may still need to be
    			// passed to more of the original listeners. to redispatch without
    			// affecting the state of the event object that is passed those
    			// remaining original listeners, we need to create a clone that has
    			// its own distinct state.
    			event = event.__cloneToRedispatch();
    		}
    		event.__dispatching = true;

    		if (__targetDispatcher != null)
    		{
    			event.target = __targetDispatcher;
    		}
    		else
    		{
    			event.target = this;
    		}

    		var result = __dispatchEvent(event);
    		event.__dispatching = false;
    		return result;
    	}
    public function hasEventListener(type:String):Bool
    	{
    		if (__eventMap == null) return false;

    		return __eventMap.exists(type);
    	}
    public function new(target:IEventDispatcher = null):Void
    	{
    		if (target != null)
    		{
    			__targetDispatcher = target;
    		}
    	}
    public function removeEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.events.EventDispatcher.removeEventListener");
    }
    public function toString():String
    	{
    		var full = Type.getClassName(Type.getClass(this));
    		var short = full.split(".").pop();
    		return "[object " + short + "]";
    	}
    public function willTrigger(type:String):Bool
    	{
    		return hasEventListener(type);
    	}
}
