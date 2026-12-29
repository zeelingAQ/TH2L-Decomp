package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SoundTransform {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundTransform.boot");
    }
    public inline function clone():SoundTransform
    	{
    		return new SoundTransform(volume, pan);
    	}
    public function new(vol:Float = 1, panning:Float = 0)
    	{
    		volume = vol;
    		pan = panning;
    		leftToLeft = 0;
    		leftToRight = 0;
    		rightToLeft = 0;
    		rightToRight = 0;
    	}
}
