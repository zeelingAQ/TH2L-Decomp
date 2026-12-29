package flixel.group;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTypedGroupIterator {

    public inline function hasNext():Bool
    	{
    		while (_cursor < _length && (_groupMembers[_cursor] == null || _filter != null && !_filter(_groupMembers[_cursor])))
    		{
    			_cursor++;
    		}
    		return _cursor < _length;
    	}
    public function new(MaxSize:Int = 0)
    	{
    		super();

    		members = [];
    		maxSize = Std.int(Math.abs(MaxSize));
    		flixelType = GROUP;
    	}
    public inline function next()
    	{
    		return hasNext() ? _groupMembers[_cursor++] : null;
    	}
}
