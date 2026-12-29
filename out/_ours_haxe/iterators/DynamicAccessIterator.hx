package haxe.iterators;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DynamicAccessIterator {

    public inline function hasNext():Bool {
    		return index < keys.length;
    	}
    public inline function new(access:DynamicAccess<T>) {
    		this.access = access;
    		this.keys = access.keys();
    		index = 0;
    	}
    public inline function next():T {
    		return access[keys[index++]];
    	}
    }
}
