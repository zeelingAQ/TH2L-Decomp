package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SoundChannel {

    public function __dispose():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.__dispose");
    }
    public function __initAudioSource():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.__initAudioSource");
    }
    public function __startSampleData():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.__startSampleData");
    }
    public function __updateTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.__updateTransform");
    }
    public function audioSource_onComplete():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.audioSource_onComplete");
    }
    public function get_position():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.get_position");
    }
    public function get_soundTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.get_soundTransform");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.new");
    }
    public function set_position():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.set_position");
    }
    public function set_soundTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.media.SoundChannel.set_soundTransform");
    }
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
