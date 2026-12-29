package lime.app;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Event {
    // ---- 字段（成员表实证，159 个）----
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var has:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var add:Dynamic;
    public var cancel:Dynamic;
    public var has:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;

    public function add(listener:T, once:Bool = false, priority:Int = 0):Void
    	{
    		#if !macro
    		for (i in 0...__priorities.length)
    		{
    			if (priority > __priorities[i])
    			{
    				__listeners.insert(i, cast listener);
    				__priorities.insert(i, priority);
    				__repeat.insert(i, !once);
    				return;
    			}
    		}

    		__listeners.push(cast listener);
    		__priorities.push(priority);
    		__repeat.push(!once);
    		#end
    	}
    public function cancel():Dynamic {
        throw new haxe.Exception("TODO lime.app.Event.cancel");
    }
    public function has(listener:T):Bool
    	{
    		#if !macro
    		for (l in __listeners)
    		{
    			if (Reflect.compareMethods(l, listener)) return true;
    		}
    		#end

    		return false;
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
    public function remove(listener:T):Void
    	{
    		#if !macro
    		var i = __listeners.length;

    		while (--i >= 0)
    		{
    			if (Reflect.compareMethods(__listeners[i], listener))
    			{
    				__listeners.splice(i, 1);
    				__priorities.splice(i, 1);
    				__repeat.splice(i, 1);
    			}
    		}
    		#end
    	}
    public function removeAll():Void
    	{
    		#if !macro
    		var len = __listeners.length;

    		__listeners.splice(0, len);
    		__priorities.splice(0, len);
    		__repeat.splice(0, len);
    		#end
    	}
}
