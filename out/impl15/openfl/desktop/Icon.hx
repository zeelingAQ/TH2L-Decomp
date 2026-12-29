package openfl.desktop;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Icon {

    public function new(path:String, size:Int = 0, priority:Int = 0)
    	{
    		this.path = path;
    		this.size = height = width = size;
    		this.priority = priority;
    	}
}
