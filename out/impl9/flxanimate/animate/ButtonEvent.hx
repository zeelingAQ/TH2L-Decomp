package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ButtonEvent {

    public inline function destroy():Void
    	{
    		callback = null;

    		#if FLX_SOUND_SYSTEM
    		sound.destroy();
    		#end
    	}
    public inline function fire():Void
    	{
    		if (callback != null)
    			callback();

    		#if FLX_SOUND_SYSTEM
    		if (sound != null)
    			sound.play(true);
    		#end
    	}
    public function new(?Callback:Void->Void, ?sound:FlxSound)
    	{
    		callback = Callback;

    		#if FLX_SOUND_SYSTEM
    		this.sound = sound;
    		#end
    	}
}
