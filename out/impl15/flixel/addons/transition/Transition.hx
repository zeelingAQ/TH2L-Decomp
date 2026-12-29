package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Transition {

    function createEffect(data:TransitionData):TransitionEffect
    	{
    		switch (data.type)
    		{
    			case TransitionType.TILES:
    				return new TransitionTiles(data);
    			case TransitionType.FADE:
    				return new TransitionFade(data);
    			case TransitionType.NONE:
    				throw "Unexpected TransitionType: NONE";
    		}
    	}
    public override function destroy():Void
    	{
    		super.destroy();

    		finishCallback = null;

    		_effect = FlxDestroyUtil.destroy(_effect);
    	}
    public function get_finishCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.get_finishCallback");
    }
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.new");
    }
    public function setStatus(newStatus:TransitionStatus):Void
    	{
    		_effect.setStatus(newStatus);
    	}
    public function set_finishCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.Transition.set_finishCallback");
    }
    public function start(newStatus:TransitionStatus):Void
    	{
    		_effect.start(newStatus);
    	}
}
