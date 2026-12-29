package flixel.system.debug.watch;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Watch {

    public function new(closable = false)
    	{
    		super(WatchEntry.new, "Watch", Icon.watch, true, null, closable);
    	}
}
