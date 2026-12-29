package flixel.animation;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAnimation {
    // ---- 字段（成员表实证，19 个）----
    public var frameRate:Dynamic;
    public var curFrame:Dynamic;
    public var destroy:Dynamic;
    public var play:Dynamic;
    public var restart:Dynamic;
    public var stop:Dynamic;
    public var reset:Dynamic;
    public var finish:Dynamic;
    public var pause:Dynamic;
    public var resume:Dynamic;
    public var reverse:Dynamic;
    public var update:Dynamic;
    public var getCurrentFrameDuration:Dynamic;
    public var clone:Dynamic;
    public var set_frameRate:Dynamic;
    public var set_curFrame:Dynamic;
    public var get_numFrames:Dynamic;
    public var get_delay:Dynamic;
    public var set_delay:Dynamic;

    override public function clone(newParent:FlxAnimationController):FlxAnimation
    	{
    		return new FlxAnimation(newParent, name, frames, frameRate, looped, flipX, flipY);
    	}
    override public function destroy():Void
    	{
    		frames = null;
    		name = null;
    		super.destroy();
    	}
    public function finish():Void
    	{
    		stop();
    		curFrame = reversed ? 0 : (numFrames - 1);
    	}
    function getCurrentFrameDuration()
    	{
    		final curframeDuration = parent.getFrameDuration(frames[curFrame]);
    		return curframeDuration > 0 ? curframeDuration : frameDuration;
    	}
    public function get_delay():Dynamic {
        throw new haxe.Exception("TODO flixel.animation.FlxAnimation.get_delay");
    }
    inline function get_numFrames():Int
    	{
    		return frames.length;
    	}
    public function new(parent:FlxAnimationController, name:String, frames:Array<Int>, frameRate = 0.0, looped = true, flipX = false, flipY = false)
    	{
    		super(parent, name);

    		this.frameRate = frameRate;
    		this.frames = frames;
    		this.looped = looped;
    		this.flipX = flipX;
    		this.flipY = flipY;
    	}
    public function pause():Dynamic {
        throw new haxe.Exception("TODO flixel.animation.FlxAnimation.pause");
    }
    public function play(Force:Bool = false, Reversed:Bool = false, Frame:Int = 0):Void
    	{
    		if (!Force && !finished && reversed == Reversed)
    		{
    			paused = false;
    			return;
    		}

    		reversed = Reversed;
    		paused = false;
    		_frameTimer = 0;
    		finished = frameDuration == 0;

    		var maxFrameIndex:Int = numFrames - 1;
    		if (Frame < 0)
    			curFrame = FlxG.random.int(0, maxFrameIndex);
    		else
    		{
    			if (Frame > maxFrameIndex)
    				Frame = maxFrameIndex;
    			if (reversed)
    				Frame = (maxFrameIndex - Frame);
    			curFrame = Frame;
    		}

    		if (finished)
    			parent.fireFinishCallback(name);
    	}
    public function reset():Void
    	{
    		stop();
    		curFrame = reversed ? (numFrames - 1) : 0;
    	}
    public function restart():Void
    	{
    		play(true, reversed);
    	}
    public inline function resume():Void
    	{
    		paused = false;
    	}
    public function reverse():Void
    	{
    		reversed = !reversed;
    		if (finished)
    			play(false, reversed);
    	}
    function set_curFrame(frame:Int):Int
    	{
    		var maxFrameIndex:Int = numFrames - 1;
    		var tempFrame:Int = (reversed) ? (maxFrameIndex - frame) : frame;

    		if (tempFrame >= 0)
    		{
    			if (!looped && tempFrame > maxFrameIndex)
    			{
    				finished = true;
    				curFrame = reversed ? 0 : maxFrameIndex;
    			}
    			else
    			{
    				curFrame = frame;
    			}
    		}
    		else
    			curFrame = FlxG.random.int(0, maxFrameIndex);

    		curIndex = frames[curFrame];

    		if (finished && parent != null)
    			parent.fireFinishCallback(name);

    		return frame;
    	}
    public function set_delay():Dynamic {
        throw new haxe.Exception("TODO flixel.animation.FlxAnimation.set_delay");
    }
    function set_frameRate(value:Float):Float
    	{
    		frameRate = value;
    		frameDuration = (value > 0 ? 1.0 / value : 0);
    		return value;
    	}
    public function stop():Void
    	{
    		finished = true;
    		paused = true;
    	}
    override public function update(elapsed:Float):Void
    	{
    		var curFrameDuration = getCurrentFrameDuration();
    		if (curFrameDuration == 0 || finished || paused)
    			return;

    		_frameTimer += elapsed * timeScale;
    		while (_frameTimer > curFrameDuration && !finished)
    		{
    			_frameTimer -= curFrameDuration;
    			if (reversed)
    			{
    				if (looped && curFrame == loopPoint)
    				{
    					curFrame = numFrames - 1;
    					parent.fireLoopCallback(name);
    				}
    				else
    				{
    					curFrame--;
    				}
    			}
    			else
    			{
    				if (looped && curFrame == numFrames - 1)
    				{
    					curFrame = loopPoint;
    					parent.fireLoopCallback(name);
    				}
    				else
    				{
    					curFrame++;
    				}
    			}

    			// prevents null ref when the sprite is destroyed on finishCallback (#2782)
    			if (finished)
    				break;

    			curFrameDuration = getCurrentFrameDuration();
    		}
    	}
}
