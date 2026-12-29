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
    private static function get_soundTransform():SoundTransform;
    	#if air
    	private static function get_audioPlaybackMode():String;
    	private static function get_useSpeakerphoneForVoice():Bool;
    	#end
    	private static function set_bufferTime(value:Int):Int;
    	private static function set_soundTransform(value:SoundTransform):SoundTransform;
    	#if air
    	private static function set_audioPlaybackMode(value:String):String;
    	private static function set_useSpeakerphoneForVoice(value:Bool):Bool;
    	#end
    	#end
    }
    #else
    typedef SoundMixer = openfl.media.SoundMixer;
    #end
    private static function set_soundTransform(value:SoundTransform):SoundTransform;
    	#if air
    	private static function set_audioPlaybackMode(value:String):String;
    	private static function set_useSpeakerphoneForVoice(value:Bool):Bool;
    	#end
    	#end
    }
    #else
    typedef SoundMixer = openfl.media.SoundMixer;
    #end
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
