package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SoundMixer {

    public function __registerSoundChannel():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundMixer.__registerSoundChannel");
    }
    public function __unregisterSoundChannel():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundMixer.__unregisterSoundChannel");
    }
    public static function areSoundsInaccessible():Bool
    	{
    		return false;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundMixer.boot");
    }
    public function get_soundTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundMixer.get_soundTransform");
    }
    public function set_soundTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundMixer.set_soundTransform");
    }
    public static function stopAll():Void
    	{
    		var i = __soundChannels.length;
    		while (i > 0)
    		{
    			i--;
    			__soundChannels[i].stop();
    		}
    	}
}
