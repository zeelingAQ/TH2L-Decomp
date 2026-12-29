package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxColorTransformUtil {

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
    public static function setMultipliers(transform:ColorTransform, red:Float, green:Float, blue:Float, alpha:Float):ColorTransform
    	{
    		transform.redMultiplier = red;
    		transform.greenMultiplier = green;
    		transform.blueMultiplier = blue;
    		transform.alphaMultiplier = alpha;

    		return transform;
    	}
    public static function setOffsets(transform:ColorTransform, red:Int, green:Int, blue:Int, alpha:Int):ColorTransform
    	{
    		transform.redOffset = red;
    		transform.greenOffset = green;
    		transform.blueOffset = blue;
    		transform.alphaOffset = alpha;

    		return transform;
    	}
}
