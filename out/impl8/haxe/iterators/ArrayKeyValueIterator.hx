package haxe.iterators;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ArrayKeyValueIterator {

    public inline function hasNext():Bool {
    		return current < array.length;
    	}
    public inline function new(array:Array<T>) {
    		this.array = array;
    	}
    public inline function next():{key:Int,value:T} {
    		return {value:array[current], key:current++};
    	}
    }
}
