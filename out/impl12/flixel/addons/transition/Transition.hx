package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Transition {

    public function createEffect():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.createEffect");
    }
    public function destroy():Void
    	{
    		owner = null;
    		state = null;
    		stack = null;
    		name = null;
    		transitions = null;
    		pools = null;
    	}
    public function get_finishCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.get_finishCallback");
    }
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.new");
    }
    public function setStatus():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.setStatus");
    }
    public function set_finishCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.set_finishCallback");
    }
    public function start(with:Class<FlxFSMState<T>>)
    	{
    		_startState = with;
    		return this;
    	}
}
