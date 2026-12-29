package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FrameScript {

    public function new(script:MovieClip->Void, frame:Int)
    	{
    		this.script = script;
    		this.frame = frame;
    	}
}
