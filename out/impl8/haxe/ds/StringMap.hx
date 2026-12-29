package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class StringMap {

    public inline function clear():Void {
    		h.clear();
    	}

    	public inline function size():Int {
    		return h.length;
    	}
    }
    public function copy():StringMap<T> {
    		var copied = new StringMap();
    		for (key in keys())
    			copied.set(key, get(key));
    		return copied;
    	}
    public inline function exists(key:String):Bool {
    		return h.hasKey(key);
    	}
    public inline function get(key:String):Null<T> {
    		return h.get(key, null);
    	}
    public function iterator():Iterator<T> {
    		return h.values().iter();
    	}
    public inline function keyValueIterator():KeyValueIterator<String, T> {
    		return new haxe.iterators.MapKeyValueIterator(this);
    	}
    public function keys():Iterator<String> {
    		return h.keys().iter();
    	}
    public function new():Void {
    		h = new Dict();
    	}
    public function remove(key:String):Bool {
    		var has = h.hasKey(key);
    		if (has)
    			h.remove(key);
    		return has;
    	}
    public inline function set(key:String, value:T):Void {
    		h.set(key, value);
    	}
    public function toString():String {
    		var s = new StringBuf();
}
