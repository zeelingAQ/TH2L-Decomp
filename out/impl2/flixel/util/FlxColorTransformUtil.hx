package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxColorTransformUtil {
    // ---- 字段（成员表实证，6 个）----
    public var setMultipliers:Dynamic;
    public var setOffsets:Dynamic;
    public var hasRGBMultipliers:Dynamic;
    public var hasRGBAMultipliers:Dynamic;
    public var hasRGBOffsets:Dynamic;
    public var hasRGBAOffsets:Dynamic;

    public static function hasRGBAMultipliers(transform:ColorTransform):Bool
    	{
    		return hasRGBMultipliers(transform) || transform.alphaMultiplier != 1;
    	}
    public static function hasRGBAOffsets(transform:ColorTransform):Bool
    	{
    		return hasRGBOffsets(transform) || transform.alphaOffset != 0;
    	}
    public static function hasRGBMultipliers(transform:ColorTransform):Bool
    	{
    		return transform.redMultiplier != 1 || transform.greenMultiplier != 1 || transform.blueMultiplier != 1;
    	}
    public static function hasRGBOffsets(transform:ColorTransform):Bool
    	{
    		return transform.redOffset != 0 || transform.greenOffset != 0 || transform.blueOffset != 0;
    	}
    public function setMultipliers():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxColorTransformUtil.setMultipliers");
    }
    public function setOffsets():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxColorTransformUtil.setOffsets");
    }
}
