package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Event {

    public function __formatToString():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.__formatToString");
    }
    public function __init():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.__init");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.boot");
    }
    public function clone():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.clone");
    }
    public function formatToString():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.formatToString");
    }
    public function isDefaultPrevented():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.isDefaultPrevented");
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
    public function preventDefault():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.preventDefault");
    }
    public function stopImmediatePropagation():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.stopImmediatePropagation");
    }
    public function stopPropagation():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.stopPropagation");
    }
    public function toString():Dynamic {
        throw new haxe.Exception("TODO openfl.events.Event.toString");
    }
}
