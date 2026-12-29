package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AudioSource {
    // ---- 字段（成员表实证，3 个）----
    public var length:Dynamic;
    public var loops:Dynamic;
    public var position:Dynamic;

    public function dispose():Void
    	{
    		__backend.dispose();
    	}
    @:noCompletion private function get_currentTime():Int
    	{
    		return __backend.getCurrentTime();
    	}
    @:noCompletion private function get_gain():Float
    	{
    		return __backend.getGain();
    	}
    public function get_length():Dynamic {
        return length;
    }
    public function get_loops():Dynamic {
        return loops;
    }
    @:noCompletion private function get_pitch():Float
    	{
    		return __backend.getPitch();
    	}
    public function get_position():Dynamic {
        return position;
    }
    @:noCompletion private function init():Void
    	{
    		__backend.init();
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
    public function pause():Void
    	{
    		__backend.pause();
    	}
    public function play():Void
    	{
    		__backend.play();
    	}
    @:noCompletion private function set_currentTime(value:Int):Int
    	{
    		return __backend.setCurrentTime(value);
    	}
    @:noCompletion private function set_gain(value:Float):Float
    	{
    		return __backend.setGain(value);
    	}
    public function set_length(v:Dynamic):Dynamic {
        return length = v;
    }
    public function set_loops(v:Dynamic):Dynamic {
        return loops = v;
    }
    @:noCompletion private function set_pitch(value:Float):Float
    	{
    		return __backend.setPitch(value);
    	}
    public function set_position(v:Dynamic):Dynamic {
        return position = v;
    }
    public function stop():Void
    	{
    		__backend.stop();
    	}
}
