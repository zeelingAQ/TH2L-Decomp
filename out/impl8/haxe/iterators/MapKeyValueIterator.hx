package haxe.iterators;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MapKeyValueIterator {

    public inline function hasNext():Bool {
    		return keys.hasNext();
    	}
    public inline function new(map:haxe.Constraints.IMap<K, V>) {
    		this.map = map;
    		this.keys = map.keys();
    	}
    public inline function next():{key:K, value:V} {
    		var key = keys.next();
    		return {value: @:nullSafety(Off) (map.get(key) : V), key: key};
    	}
    }
}
