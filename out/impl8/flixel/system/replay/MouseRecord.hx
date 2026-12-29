package flixel.system.replay;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MouseRecord {

    public function new(x:Int, y:Int, button:FlxInputState, wheel:Int)
    	{
    		this.x = x;
    		this.y = y;
    		this.button = button;
    		this.wheel = wheel;
    	}
}
