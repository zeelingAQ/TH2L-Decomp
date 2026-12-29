package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxLabel {

    public function fireCallbacks()
    	{
    		for (callback in callbacks)
    		{
    			callback();
    		}
    	}
    public function new(name:String, frame:Int)
    	{
    		this.name = name;
    		this.frame = frame;
    		callbacks = [];
    	}
    public function removeCallbacks():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxLabel.removeCallbacks");
    }
    public function toString():String
    	{
    		return '(frame: $frame || callbacks: $callbacks)';
    	}
}
