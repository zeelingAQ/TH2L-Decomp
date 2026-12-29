package flixel.path;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPathDrawData {

    public function new (?nodes, ?target, speed = 100.0)
    	{
    		this.speed = speed;
    		super(nodes, target);
    	}
}
