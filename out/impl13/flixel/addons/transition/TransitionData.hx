package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TransitionData {

    public function destroy():Void
    	{
    		tileData = null;
    		direction = null;
    		tweenOptions = null;
    		region = null;
    		direction = null;
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionData.new");
    }
}
