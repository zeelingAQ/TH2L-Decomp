package haxe.ds;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ObjectMap {

    public inline function clear():Void {
    		h.clear();
    	}

    	public inline function size():Int {
    		return h.length;
    	}
    }
    public function copy():ObjectMap<K, V> {
    		var copied = new ObjectMap();
    		for (key in keys())
    			copied.set(key, get(key));
    		return copied;
    	}
    public inline function exists(key:K):Bool {
    		return h.hasKey(key);
    	}
    public inline function get(key:K):Null<V> {
    		return h.get(key, null);
    	}
    public function iterator():Iterator<V> {
    		return h.values().iter();
    	}
    public inline function keyValueIterator():KeyValueIterator<K, V> {
    		return new haxe.iterators.MapKeyValueIterator(this);
    	}
    public function keys():Iterator<K> {
    		return h.keys().iter();
    	}
    public function new():Void {
    		h = new Dict();
    	}
    public function remove(key:K):Bool {
    		var r = h.hasKey(key);
    		if (r)
    			h.remove(key);
    		return r;
    	}
    public function set(key:K, value:V):Void {
    		h.set(key, value);
    	}
    public function toString():String {
    		var s = new StringBuf();
    		s.add("[");
    		var it = keys();
    		for (i in it) {
    			s.add(Std.string(i));
    			s.add(" => ");
    			s.add(Std.string(get(i)));
    			if (it.hasNext())
    				s.add(", ");
    		}
    		s.add("]");
    		return s.toString();
    	}
}
