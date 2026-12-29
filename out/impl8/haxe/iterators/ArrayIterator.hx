package haxe.iterators;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ArrayIterator {

    public function hasNext() {
    		return current < array.length;
    	}
    public function new(array:Array<T>) {
    		this.array = array;
    	}
    public function next() {
    		return array[current++];
    	}
}
