package flxanimate.effects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTint {
    // ---- 字段（成员表实证，2 个）----
    public var tint:Dynamic;
    public var multiplier:Dynamic;

    public function new(tint:FlxColor, multiplier:Float)
    	{
    		this.multiplier = multiplier;
    		this.tint = tint;

    		super();
    	}
    override public function process()
    	{
    		var cMultiplier = 1 - multiplier;
    		c_Transform.redMultiplier = cMultiplier;
    		c_Transform.redOffset = Math.round(tint.red * multiplier);
    		c_Transform.greenMultiplier = cMultiplier;
    		c_Transform.greenOffset = Math.round(tint.green * multiplier);
    		c_Transform.blueMultiplier = cMultiplier;
    		c_Transform.blueOffset = Math.round(tint.blue * multiplier);
    	}
    public function set_multiplier(v:Dynamic):Dynamic {
        return multiplier = v;
    }
    public function set_tint(v:Dynamic):Dynamic {
        return tint = v;
    }
}
