package flixel.sound;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSoundGroup {
    // ---- 字段（成员表实证，6 个）----
    public var volume:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var pause:Dynamic;
    public var resume:Dynamic;
    public var set_volume:Dynamic;

    public function add(sound:FlxSound):Bool
    	{
    		if (!sounds.contains(sound))
    		{
    			// remove from prev group
    			if (sound.group != null)
    				sound.group.sounds.remove(sound);

    			sounds.push(sound);
    			@:bypassAccessor
    			sound.group = this;
    			sound.updateTransform();
    			return true;
    		}
    		return false;
    	}
    public function new(volume:Float = 1)
    	{
    		this.volume = volume;
    	}
    public function pause():Void
    	{
    		for (sound in sounds)
    			sound.pause();
    	}
    public function remove(sound:FlxSound):Bool
    	{
    		if (sounds.contains(sound))
    		{
    			@:bypassAccessor
    			sound.group = null;
    			sounds.remove(sound);
    			sound.updateTransform();
    			return true;
    		}
    		return false;
    	}
    public function resume():Void
    	{
    		for (sound in sounds)
    			sound.resume();
    	}
    function set_volume(volume:Float):Float
    	{
    		this.volume = volume;
    		for (sound in sounds)
    		{
    			sound.updateTransform();
    		}
    		return volume;
    	}
}
