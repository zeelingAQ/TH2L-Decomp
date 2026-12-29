package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class IntMap {

    public inline function clear():Void {
    		h.clear();
    	}

    	public inline function size():Int {
    		return h.length;
    	}
    }
    public function copy():IntMap<T> {
    		var copied = new IntMap();
    		for (key in keys())
    			copied.set(key, get(key));
    		return copied;
    	}
    public inline function exists(key:Int):Bool {
    		return h.hasKey(key);
    	}
    public inline function get(key:Int):Null<T> {
    		return h.get(key, null);
    	}
    public function iterator():Iterator<T> {
    		return h.values().iter();
    	}
    public inline function keyValueIterator():KeyValueIterator<Int, T> {
    		return new haxe.iterators.MapKeyValueIterator(this);
    	}
    public function keys():Iterator<Int> {
    		return h.keys().iter();
    	}
    public function new():Void {
    		h = new Dict();
    	}
    public function remove(key:Int):Bool {
    		if (!h.hasKey(key))
    			return false;
    		Syntax.delete(Syntax.arrayAccess(h, key));
    		return true;
    	}
    public function set(key:Int, value:T):Void {
    		h.set(key, value);
    	}
    public function toString():String {
    		var s = new StringBuf();
    		s.add("[");
    		var it = keys();
    		for (i in it) {
    			s.add(i);
    			s.add(" => ");
    			s.add(Std.string(get(i)));
    			if (it.hasNext())
    				s.add(", ");
    		}
    		s.add("]");
    		return s.toString();
    	}
}
