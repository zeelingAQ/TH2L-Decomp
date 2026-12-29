package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AudioSource {
    // ---- 字段（成员表实证，3 个）----
    public var length:Dynamic;
    public var loops:Dynamic;
    public var position:Dynamic;

    public function dispose():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.dispose");
    }
    public function get_currentTime():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.get_currentTime");
    }
    public function get_gain():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.get_gain");
    }
    public function get_length():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.get_length");
    }
    public function get_loops():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.get_loops");
    }
    public function get_pitch():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.get_pitch");
    }
    public function get_position():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.get_position");
    }
    public function init():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.init");
    }
    public function new(buffer:AudioBuffer = null, offset:Int = 0, length:Null<Int> = null, loops:Int = 0)
    	{
    		this.buffer = buffer;
    		this.offset = offset;

    		__backend = new AudioSourceBackend(this);

    		if (length != null && length != 0)
    		{
    			this.length = length;
    		}

    		this.loops = loops;

    		if (buffer != null)
    		{
    			init();
    		}
    	}
    public function pause():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.pause");
    }
    public function play():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.play");
    }
    public function set_currentTime():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.set_currentTime");
    }
    public function set_gain():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.set_gain");
    }
    public function set_length():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.set_length");
    }
    public function set_loops():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.set_loops");
    }
    public function set_pitch():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.set_pitch");
    }
    public function set_position():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.set_position");
    }
    public function stop():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioSource.stop");
    }
}
