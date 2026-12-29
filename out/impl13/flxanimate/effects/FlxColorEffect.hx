package flxanimate.effects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxColorEffect {

    @:noCompletion function __create()
    	{
    		if (renderDirty) {
    			process();
    			renderDirty = false;
    		}

    		return c_Transform;
    	}
    public function new()
    	{
    		c_Transform = new ColorTransform();

    		process();
    	}
    public function process():Dynamic {
        throw new haxe.Exception("TODO flxanimate.effects.FlxColorEffect.process");
    }
}
