package flixel.util.helpers;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxRange {

    public inline function equals(OtherFlxRange:FlxRange<T>):Bool
    	{
    		return start == OtherFlxRange.start && end == OtherFlxRange.end;
    	}
    public function new(start:T, ?end:T)
    	{
    		this.start = start;
    		this.end = end == null ? start : end;
    	}
    public function set(start:T, ?end:T):FlxRange<T>
    	{
    		this.start = start;
    		this.end = end == null ? start : end;

    		return this;
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([LabelValuePair.weak("start", start), LabelValuePair.weak("end", end)]);
    	}
}
