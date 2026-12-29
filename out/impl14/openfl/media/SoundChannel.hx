package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SoundChannel {

    @:noCompletion private function __dispose():Void
    	{
    		if (!__isValid) return;

    		#if lime
    		__audioSource.onComplete.remove(audioSource_onComplete);
    		__audioSource.dispose();
    		__audioSource = null;
    		#end
    		__isValid = false;
    	}
    @:noCompletion private function __initAudioSource(audioSource:#if lime AudioSource #else Dynamic #end):Void
    	{
    		#if lime
    		__audioSource = audioSource;
    		if (__audioSource == null)
    		{
    			return;
    		}

    		__audioSource.onComplete.add(audioSource_onComplete);
    		__isValid = true;

    		__audioSource.play();
    		#end
    	}
    @:noCompletion private function __startSampleData():Void
    	{
    		#if (js && html5)
    		var webAudioContext = __sound.__webAudioContext;
    		if (webAudioContext != null)
    		{
    			__sampleDataEvent = new SampleDataEvent(SampleDataEvent.SAMPLE_DATA);
    			__sound.dispatchEvent(__sampleDataEvent);
    			var bufferSize = __sampleDataEvent.getBufferSize();
    			if (bufferSize == 0)
    			{
    				// ensure that listeners can be added to the SoundChannel
    				// before dispatching this event
    				openfl.Lib.setTimeout(function():Void
    				{
    					stop();

    					#if openfl_pool_events
    					var soundCompleteEvent = Event.__pool.get();
    					soundCompleteEvent.type = Event.SOUND_COMPLETE;
    					#else
    					var soundCompleteEvent = new Event(Event.SOUND_COMPLETE);
    					#end

    					dispatchEvent(soundCompleteEvent);

    					#if openfl_pool_events
    					Event.__pool.release(soundCompleteEvent);
    					#end
    				}, 1);
    			}
    			else
    			{
    				__processor = webAudioContext.createScriptProcessor(bufferSize, 0, 2);
    				__processor.connect(webAudioContext.destination);
    				__processor.onaudioprocess = onSample;
    				#if (haxe_ver >= 4.2)
    				webAudioContext.resume();
    				#else
    				Reflect.callMethod(webAudioContext, Reflect.field(webAudioContext, "resume"), []);
    				#end
    			}
    		}
    		#end
    		#if lime_openal
    		var alAudioContext = __sound.__alAudioContext;
    		if (alAudioContext != null)
    		{
    			__sampleDataEvent = new SampleDataEvent(SampleDataEvent.SAMPLE_DATA);
    			__sound.dispatchEvent(__sampleDataEvent);
    			var bufferSize = __sampleDataEvent.getBufferSize();
    			if (bufferSize == 0)
    			{
    				// ensure that listeners can be added to the SoundChannel
    				// before dispatching this event
    				openfl.Lib.setTimeout(function():Void
    				{
    					stop();

    					#if openfl_pool_events
    					var soundCompleteEvent = Event.__pool.get();
    					soundCompleteEvent.type = Event.SOUND_COMPLETE;
    					#else
    					var soundCompleteEvent = new Event(Event.SOUND_COMPLETE);
    					#end

    					dispatchEvent(soundCompleteEvent);

    					#if openfl_pool_events
    					Event.__pool.release(soundCompleteEvent);
    					#end
    				}, 1);
    			}
    			else
    			{
    				bufferSize = 0;
    				__alSource = alAudioContext.createSource();
    				alAudioContext.sourcef(__alSource, AL.GAIN, 1);
    				alAudioContext.source3f(__alSource, AL.POSITION, 0, 0, 0);
    				alAudioContext.sourcef(__alSource, AL.PITCH, 1.0);

    				__alBuffers = alAudioContext.genBuffers(__numberOfBuffers);
    				__outputBuffer = new ByteArray();
    				__bufferView = new lime.utils.Int16Array(__outputBuffer);

    				for (a in 0...__numberOfBuffers)
    				{
    					if (bufferSize == 0)
    					{
    						bufferSize = __sampleDataEvent.getBufferSize();
    						__sampleDataEvent.getSamples(__outputBuffer);
    						alAudioContext.bufferData(__alBuffers[a], AL.FORMAT_STEREO16, __bufferView, bufferSize * 4, 44100);
    					}
    					else
    					{
    						__sound.dispatchEvent(__sampleDataEvent);
    						__sampleDataEvent.getSamples(__outputBuffer);
    						alAudioContext.bufferData(__alBuffers[a], AL.FORMAT_STEREO16, __bufferView, bufferSize * 4, 44100);
    					}
    				}

    				alAudioContext.sourceQueueBuffers(__alSource, __numberOfBuffers, __alBuffers);

    				alAudioContext.sourcePlay(__alSource);
    				lime.app.Application.current.onUpdate.add(watchBuffers);
    			}
    		}
    		#end
    	}
    @:noCompletion private function __updateTransform():Void
    	{
    		this.soundTransform = soundTransform;
    	}
    @:noCompletion private function audioSource_onComplete():Void
    	{
    		SoundMixer.__unregisterSoundChannel(this);

    		__dispose();

    		#if openfl_pool_events
    		var soundCompleteEvent = Event.__pool.get();
    		soundCompleteEvent.type = Event.SOUND_COMPLETE;
    		#else
    		var soundCompleteEvent = new Event(Event.SOUND_COMPLETE);
    		#end

    		dispatchEvent(soundCompleteEvent);

    		#if openfl_pool_events
    		Event.__pool.release(soundCompleteEvent);
    		#end
    	}
    private function get_position():Float;
    	private function get_rightPeak():Float;
    	private function get_soundTransform():SoundTransform;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	#end
    }
    #else
    typedef SoundChannel = openfl.media.SoundChannel;
    #end
    private function get_soundTransform():SoundTransform;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	#end
    }
    #else
    typedef SoundChannel = openfl.media.SoundChannel;
    #end
    public function new();
    	public function stop():Void;
    @:noCompletion private function set_position(value:Float):Float
    	{
    		if (!__isValid) return 0;

    		#if lime
    		__audioSource.currentTime = Std.int(value) - __audioSource.offset;
    		#end
    		return value;
    	}
    private function set_soundTransform(value:SoundTransform):SoundTransform;
    	#end
    }
    #else
    typedef SoundChannel = openfl.media.SoundChannel;
    #end
    public function stop():Void
    	{
    		SoundMixer.__unregisterSoundChannel(this);

    		if (!__isValid) return;

    		#if (js && html5)
    		if (__processor != null)
    		{
    			__processor.disconnect();
    			__processor.onaudioprocess = null;
    			__processor = null;
    		}
    		#end

    		#if lime_openal
    		if (__alSource != null)
    		{
    			lime.app.Application.current.onUpdate.remove(watchBuffers);
    			var alAudioContext = __sound.__alAudioContext;
    			alAudioContext.sourceStop(__alSource);
    			alAudioContext.deleteSource(__alSource);
    			alAudioContext.deleteBuffers(__alBuffers);
    			__emptyBuffers = null;
    			__alSource = null;
    		}
    		#end

    		#if lime
    		__audioSource.stop();
    		#end
    		__dispose();
    	}
    private function watchBuffers(i:Int):Void
    	{
    		var alAudioContext = __sound.__alAudioContext;
    		var hasSampleData = true;

    		if (alAudioContext != null)
    		{
    			var bufferState = alAudioContext.getSourcei(__alSource, AL.BUFFERS_PROCESSED);
    			if (bufferState > 0)
    			{
    				__emptyBuffers = alAudioContext.sourceUnqueueBuffers(__alSource, bufferState);
    				for (a in 0...__emptyBuffers.length)
    				{
    					__sampleDataEvent.data.length = 0;
    					__sound.dispatchEvent(__sampleDataEvent);
    					if (__sampleDataEvent.data.length == 0)
    					{
    						hasSampleData = false;
    					}
    					else
    					{
    						__sampleDataEvent.getSamples(__outputBuffer);
    						alAudioContext.bufferData(__emptyBuffers[a], AL.FORMAT_STEREO16, __bufferView, __sampleDataEvent.getBufferSize() * 4, 44100);
    						alAudioContext.sourceQueueBuffer(__alSource, __emptyBuffers[a]);
    					}
    				}

    				if (hasSampleData && alAudioContext.getSourcei(__alSource, AL.SOURCE_STATE) != AL.PLAYING)
    				{
    					alAudioContext.sourcePlay(__alSource);
    				}
    			}
    		}
    		if (!hasSampleData)
    		{
    			stop();

    			#if openfl_pool_events
    			var soundCompleteEvent = Event.__pool.get();
    			soundCompleteEvent.type = Event.SOUND_COMPLETE;
    			#else
    			var soundCompleteEvent = new Event(Event.SOUND_COMPLETE);
    			#end

    			dispatchEvent(soundCompleteEvent);

    			#if openfl_pool_events
    			Event.__pool.release(soundCompleteEvent);
    			#end
    		}
    	}
}
