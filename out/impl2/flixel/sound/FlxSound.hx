package flixel.sound;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSound {
    // ---- 字段（成员表实证，48 个）----
    public var pan:Dynamic;
    public var volume:Dynamic;
    public var group:Dynamic;
    public var reset:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var kill:Dynamic;
    public var loadEmbedded:Dynamic;
    public var loadStream:Dynamic;
    public var init:Dynamic;
    public var proximity:Dynamic;
    public var play:Dynamic;
    public var resume:Dynamic;
    public var pause:Dynamic;
    public var stop:Dynamic;
    public var fadeOut:Dynamic;
    public var fadeIn:Dynamic;
    public var volumeTween:Dynamic;
    public var getActualVolume:Dynamic;
    public var setPosition:Dynamic;
    public var updateTransform:Dynamic;
    public var startSound:Dynamic;
    public var stopped:Dynamic;
    public var cleanup:Dynamic;
    public var gotID3:Dynamic;
    public var onFocus:Dynamic;
    public var onFocusLost:Dynamic;
    public var set_group:Dynamic;
    public var get_playing:Dynamic;
    public var get_volume:Dynamic;
    public var set_volume:Dynamic;
    public var get_pitch:Dynamic;
    public var set_pitch:Dynamic;
    public var get_pan:Dynamic;
    public var set_pan:Dynamic;
    public var get_time:Dynamic;
    public var set_time:Dynamic;
    public var get_length:Dynamic;
    public var toString:Dynamic;
    public var volume:Dynamic;
    public var play:Dynamic;
    public var pause:Dynamic;
    public var resume:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var onFocusLost:Dynamic;
    public var onFocus:Dynamic;
    public var set_volume:Dynamic;

    function cleanup(destroySound:Bool, resetPosition:Bool = true):Void
    	{
    		if (destroySound)
    		{
    			reset();
    			return;
    		}

    		if (_channel != null)
    		{
    			_channel.removeEventListener(Event.SOUND_COMPLETE, stopped);
    			_channel.stop();
    			_channel = null;
    		}

    		active = false;

    		if (resetPosition)
    		{
    			_time = 0;
    			_paused = false;
    			loopCount = 0;
    		}
    	}
    override public function destroy():Void
    	{
    		// Prevents double destroy
    		if (group != null)
    			group.remove(this);

    		_transform = null;
    		exists = false;
    		active = false;
    		_target = null;
    		name = null;
    		artist = null;

    		if (_channel != null)
    		{
    			_channel.removeEventListener(Event.SOUND_COMPLETE, stopped);
    			_channel.stop();
    			_channel = null;
    		}

    		if (_sound != null)
    		{
    			_sound.removeEventListener(Event.ID3, gotID3);
    			_sound = null;
    		}

    		if (fadeTween != null)
    		{
    			fadeTween.cancel();
    			fadeTween = null;
    		}

    		onComplete = null;

    		super.destroy();
    	}
    public inline function fadeIn(Duration:Float = 1, From:Float = 0, To:Float = 1, ?onComplete:FlxTween->Void):FlxSound
    	{
    		if (!playing)
    			play();

    		if (fadeTween != null)
    			fadeTween.cancel();

    		fadeTween = FlxTween.num(From, To, Duration, {onComplete: onComplete}, volumeTween);
    		return this;
    	}
    public inline function fadeOut(Duration:Float = 1, ?To:Float = 0, ?onComplete:FlxTween->Void):FlxSound
    	{
    		if (fadeTween != null)
    			fadeTween.cancel();
    		fadeTween = FlxTween.num(volume, To, Duration, {onComplete: onComplete}, volumeTween);

    		return this;
    	}
    public inline function getActualVolume():Float
    	{
    		return _volume * _volumeAdjust;
    	}
    public function get_length():Dynamic {
        throw new haxe.Exception("TODO flixel.sound.FlxSound.get_length");
    }
    inline function get_pan():Float
    	{
    		return _transform.pan;
    	}
    public function get_pitch():Dynamic {
        throw new haxe.Exception("TODO flixel.sound.FlxSound.get_pitch");
    }
    inline function get_playing():Bool
    	{
    		return _channel != null;
    	}
    inline function get_time():Float
    	{
    		return (playing) ? _channel.position : _time;
    	}
    public function get_volume():Dynamic {
        throw new haxe.Exception("TODO flixel.sound.FlxSound.get_volume");
    }
    function gotID3(e:Event):Void
    	{
    		cast (e.target, IEventDispatcher).removeEventListener(Event.ID3, gotID3);

    		if (e.target == _sound)
    		{
    			name = _sound.id3.songName;
    			artist = _sound.id3.artist;
    		}
    	}
    function init(looped:Bool, autoDestroy:Bool, onComplete:Null<()->Void>):FlxSound
    	{
    		this.looped = looped;
    		this.autoDestroy = autoDestroy;
    		this.onComplete = onComplete;
    		updateTransform();
    		exists = true;
    		#if FLX_PITCH
    		pitch = 1;
    		#end
    		return this;
    	}
    override public function kill():Void
    	{
    		super.kill();
    		cleanup(false);
    	}
    public function loadEmbedded(embeddedSound:FlxSoundAsset, looped = false, autoDestroy = false, ?onComplete:()->Void):FlxSound
    	{
    		if (embeddedSound == null)
    			return this;

    		return loadHelper(embeddedSound, true).init(looped, autoDestroy, onComplete);
    	}
    public function loadStream(soundURL:String, looped = false, autoDestroy = false, ?onComplete:()->Void, ?onLoad:()->Void):FlxSound
    	{
    		return loadFromUrlHelper(soundURL, onLoad).init(looped, autoDestroy, onComplete);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.sound.FlxSound.new");
    }
    function onFocus():Void
    	{
    		if (_resumeOnFocus)
    		{
    			_resumeOnFocus = false;
    			resume();
    		}
    	}
    function onFocusLost():Void
    	{
    		_resumeOnFocus = !_paused;
    		pause();
    	}
    public function pause():FlxSound
    	{
    		if (!playing)
    			return this;

    		_time = _channel.position;
    		_paused = true;
    		cleanup(false, false);
    		return this;
    	}
    public function play(forceRestart = false, startTime = 0.0, ?endTime:Float):FlxSound
    	{
    		if (!exists)
    			return this;

    		if (forceRestart)
    			cleanup(false, true);
    		else if (playing) // Already playing sound
    			return this;

    		if (_paused)
    			resume();
    		else
    		{
    			loopCount = 0;
    			startSound(startTime);
    		}

    		this.endTime = endTime;
    		return this;
    	}
    public function proximity(X:Float, Y:Float, TargetObject:FlxObject, Radius:Float, Pan:Bool = true):FlxSound
    	{
    		x = X;
    		y = Y;
    		_target = TargetObject;
    		_radius = Radius;
    		_proximityPan = Pan;
    		updateProximity();
    		return this;
    	}
    function reset():Void
    	{
    		destroy();

    		x = 0;
    		y = 0;

    		_time = 0;
    		_paused = false;
    		_volume = 1.0;
    		_volumeAdjust = 1.0;
    		looped = false;
    		loopTime = 0.0;
    		loopCount = 0;
    		loopUntil = -1;
    		endTime = 0.0;
    		_target = null;
    		_radius = 0;
    		_proximityPan = false;
    		visible = false;
    		amplitude = 0;
    		amplitudeLeft = 0;
    		amplitudeRight = 0;
    		autoDestroy = false;

    		if (_transform == null)
    			_transform = new SoundTransform();
    		_transform.pan = 0;
    	}
    public function resume():FlxSound
    	{
    		if (_paused)
    			startSound(_time);
    		return this;
    	}
    public inline function setPosition(X:Float = 0, Y:Float = 0):Void
    	{
    		x = X;
    		y = Y;
    		updateProximity();
    	}
    function set_group(value:FlxSoundGroup):FlxSoundGroup
    	{
    		if (value != null)
    		{
    			// add to new group, also removes from prev and calls updateTransform
    			value.add(this);
    		}
    		else
    		{
    			// remove from prev group, also calls updateTransform
    			group.remove(this);
    		}
    		return value;
    	}
    inline function set_pan(pan:Float):Float
    	{
    		_transform.pan = pan;
    		updateTransform();
    		return pan;
    	}
    function set_pitch(v:Float):Float
    	{
    		if (_channel != null)
    		{
    			#if (openfl < "9.3.2")
    			@:privateAccess
    			if (_channel.__source != null)
    				_channel.__source.pitch = v;
    			#else
    			@:privateAccess
    			if (_channel.__audioSource != null)
    				_channel.__audioSource.pitch = v;
    			#end
    		}

    		return _pitch = v;
    	}
    function set_time(time:Float):Float
    	{
    		if (playing)
    		{
    			cleanup(false, true);
    			startSound(time);
    		}
    		return _time = time;
    	}
    function set_volume(Volume:Float):Float
    	{
    		_volume = FlxMath.bound(Volume, 0, 1);
    		updateTransform();
    		return Volume;
    	}
    function startSound(StartTime:Float):Void
    	{
    		if (_sound == null)
    			return;

    		_time = StartTime;
    		_paused = false;
    		_channel = _sound.play(_time, 0, _transform);
    		if (_channel != null)
    		{
    			#if FLX_PITCH
    			pitch = _pitch;
    			#end
    			_channel.addEventListener(Event.SOUND_COMPLETE, stopped);
    			active = true;
    		}
    		else
    		{
    			exists = false;
    			active = false;
    		}
    	}
    public inline function stop():FlxSound
    	{
    		cleanup(autoDestroy, true);
    		return this;
    	}
    function stopped(?_):Void
    	{
    		if (onComplete != null)
    			onComplete();

    		if (looped && (loopUntil == -1 || loopCount < loopUntil))
    		{
    			loopCount++;

    			cleanup(false, false);
    			startSound(loopTime);
    		}
    		else
    		{
    			_time = 0; // Remove this line in 7.0.0
    			cleanup(autoDestroy, false);
    		}
    	}
    override public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("playing", playing),
    			LabelValuePair.weak("time", time),
    			LabelValuePair.weak("length", length),
    			LabelValuePair.weak("volume", volume)
    		]);
    	}
    override public function update(elapsed:Float):Void
    	{
    		if (!playing)
    			return;

    		_time = _channel.position;

    		updateProximity();

    		if (endTime != null && _time >= endTime)
    			stopped();
    	}
    function updateTransform():Void
    	{
    		_transform.volume = calcTransformVolume();

    		if (_channel != null)
    			_channel.soundTransform = _transform;

    		if (_transform.volume > 0)
    		{
    			if (_channel != null)
    			{
    				amplitudeLeft = _channel.leftPeak * volume;
    				amplitudeRight = _channel.rightPeak * volume;
    				amplitude = (amplitudeLeft + amplitudeRight) * 0.5;
    			}
    		}
    		else
    		{
    			amplitudeLeft = 0;
    			amplitudeRight = 0;
    			amplitude = 0;
    		}
    	}
    public function volumeTween():Dynamic {
        throw new haxe.Exception("TODO flixel.sound.FlxSound.volumeTween");
    }
}
