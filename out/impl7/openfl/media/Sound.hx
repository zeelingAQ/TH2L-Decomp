package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Sound {

    public function close():Void
    	{
    		#if lime
    		if (__buffer != null)
    		{
    			SoundMixer.__unregisterSoundChannelByBuffer(__buffer);
    			__buffer.dispose();
    			__buffer = null;
    		}
    		#end
    	}
    public static function fromAudioBuffer(buffer:AudioBuffer):Sound
    	{
    		var sound = new Sound();
    		sound.__buffer = buffer;
    		return sound;
    	}
    public static function fromFile(path:String):Sound
    	{
    		#if lime
    		var buffer = AudioBuffer.fromFile(path);
    		if (buffer == null)
    		{
    			throw new IOError("Error loading sound from file: " + path);
    		}
    		return fromAudioBuffer(buffer);
    		#else
    		return null;
    		#end
    	}
    private function get_id3():ID3Info;
    	private function get_isBuffering():Bool;
    	private function get_isURLInaccessible():Bool;
    	private function get_length():Float;
    	private function get_url():String;
    	#end
    }
    #else
    typedef Sound = openfl.media.Sound;
    #end
    override function get_length() : Float{
    		if (disposed) return 0.0;

    		var pos : cpp.UInt32 = 0;
    		var res = data.getLength( Cpp.addr(pos), FmodTimeUnit.FTM_MS );
    		if ( res != FMOD_OK ){
    			#if debug
    			//trace("impossible to retrieve sound len");
    			#end
    		}
    		var posF = 1.0 * pos / 1000.0;
    		return posF;
    	}
    private function get_sampleRate():Int
    	{
    		return Std.int(__webAudioContext.sampleRate);
    	}
    public static function load( path:String, streaming=false,blocking=true ) : Snd {
    		var s : Sound = loadSound(path, streaming, blocking);
    		if ( s == null) {
    			#if !prod
    			trace("no such file " + path);
    			#end
    			return null;
    		}
    		return new Snd( s,  s.name);
    	}
    public function loadCompressedDataFromByteArray(bytes:ByteArray, bytesLength:Int):Void
    	{
    		if (bytes == null || bytesLength <= 0)
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    			return;
    		}

    		if (bytes.position > 0 || bytes.length > bytesLength)
    		{
    			var copy = new ByteArray(bytesLength);
    			copy.writeBytes(bytes, bytes.position, bytesLength);
    			bytes = copy;
    		}

    		#if lime
    		__buffer = AudioBuffer.fromBytes(bytes);

    		if (__buffer == null)
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    		}
    		else
    		{
    			#if openfl_pool_events
    			var openEvent = Event.__pool.get();
    			openEvent.type = Event.OPEN;
    			#else
    			var openEvent = new Event(Event.OPEN);
    			#end

    			dispatchEvent(openEvent);

    			#if openfl_pool_events
    			Event.__pool.release(openEvent);
    			#end

    			#if openfl_pool_events
    			var progressEvent = ProgressEvent.__pool.get();
    			progressEvent.type = ProgressEvent.PROGRESS;
    			progressEvent.bytesLoaded = bytes.length;
    			progressEvent.bytesTotal = bytes.length;
    			#else
    			var progressEvent = new ProgressEvent(ProgressEvent.PROGRESS, false, false, bytes.length, bytes.length);
    			#end

    			dispatchEvent(progressEvent);

    			#if openfl_pool_events
    			ProgressEvent.__pool.release(progressEvent);
    			#end

    			#if openfl_pool_events
    			var completeEvent = Event.__pool.get();
    			completeEvent.type = Event.COMPLETE;
    			#else
    			var completeEvent = new Event(Event.COMPLETE);
    			#end

    			dispatchEvent(completeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(completeEvent);
    			#end
    		}
    		#else
    		dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    		#end
    	}
    public static function loadFromFile(path:String):Future<Sound>
    	{
    		#if lime
    		return AudioBuffer.loadFromFile(path).then(function(audioBuffer)
    		{
    			return Future.withValue(fromAudioBuffer(audioBuffer));
    		});
    		#else
    		return cast Future.withError("Cannot load audio file");
    		#end
    	}
    public static function loadFromFiles(paths:Array<String>):Future<Sound>
    	{
    		#if lime
    		return AudioBuffer.loadFromFiles(paths).then(function(audioBuffer)
    		{
    			return Future.withValue(fromAudioBuffer(audioBuffer));
    		});
    		#else
    		return cast Future.withError("Cannot load audio files");
    		#end
    	}
    public function loadPCMFromByteArray(bytes:ByteArray, samples:Int, format:String = "float", stereo:Bool = true, sampleRate:Float = 44100):Void
    	{
    		if (bytes == null)
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    			return;
    		}

    		var bitsPerSample = (format == "float" ? 32 : 16); // "short"
    		var channels = (stereo ? 2 : 1);
    		var bytesLength = Std.int(samples * channels * (bitsPerSample / 8));

    		if (bytes.position > 0 || bytes.length > bytesLength)
    		{
    			var copy = new ByteArray(bytesLength);
    			copy.writeBytes(bytes, bytes.position, bytesLength);
    			bytes = copy;
    		}

    		#if lime
    		var audioBuffer = new AudioBuffer();
    		audioBuffer.bitsPerSample = bitsPerSample;
    		audioBuffer.channels = channels;
    		audioBuffer.data = new UInt8Array(bytes);
    		audioBuffer.sampleRate = Std.int(sampleRate);

    		__buffer = audioBuffer;

    		#if openfl_pool_events
    		var openEvent = Event.__pool.get();
    		openEvent.type = Event.OPEN;
    		#else
    		var openEvent = new Event(Event.OPEN);
    		#end

    		dispatchEvent(openEvent);

    		#if openfl_pool_events
    		Event.__pool.release(openEvent);
    		#end

    		#if openfl_pool_events
    		var progressEvent = ProgressEvent.__pool.get();
    		progressEvent.type = ProgressEvent.PROGRESS;
    		progressEvent.bytesLoaded = bytes.length;
    		progressEvent.bytesTotal = bytes.length;
    		#else
    		var progressEvent = new ProgressEvent(ProgressEvent.PROGRESS, false, false, bytes.length, bytes.length);
    		#end

    		dispatchEvent(progressEvent);

    		#if openfl_pool_events
    		ProgressEvent.__pool.release(progressEvent);
    		#end

    		#if openfl_pool_events
    		var completeEvent = Event.__pool.get();
    		completeEvent.type = Event.COMPLETE;
    		#else
    		var completeEvent = new Event(Event.COMPLETE);
    		#end

    		dispatchEvent(completeEvent);

    		#if openfl_pool_events
    		Event.__pool.release(completeEvent);
    		#end
    		#else
    		dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    		#end
    	}
    inline function new( ?name:String = null ){
    		if ( name == null )
    			this.name = C.EMPTY_STRING;
    		else 
    			this.name = name;
    	}
    public function play( ?offsetMs : Float = 0.0, ?nbLoops:Int = 1, ?volume:Float = 1.0 ) : Channel {
    		return null;
    	}
}
