package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AudioBuffer {

    private static function __getCodec(bytes:Bytes):String
    	{
    		var signature = bytes.getString(0, 4);

    		switch (signature)
    		{
    			case "OggS":
    				return "audio/ogg";
    			case "fLaC":
    				return "audio/flac";
    			case "RIFF" if (bytes.getString(8, 4) == "WAVE"):
    				return "audio/wav";
    			default:
    				switch ([bytes.get(0), bytes.get(1), bytes.get(2)])
    				{
    					case [73, 68, 51] | [255, 251, _] | [255, 250, _] | [255, 243, _]: return "audio/mp3";
    					default:
    				}
    		}

    		Log.error("Unsupported sound format");
    		return null;
    	}
    public function dispose():Void
    	{
    		#if (js && html5 && lime_howlerjs)
    		__srcHowl.unload();
    		#end
    	}
    public static function fromBase64(base64String:String):AudioBuffer
    	{
    		if (base64String == null) return null;

    		#if (js && html5 && lime_howlerjs)
    		// if base64String doesn't contain codec data, add it.
    		if (base64String.indexOf(",") == -1)
    		{
    			base64String = "data:" + __getCodec(Base64.decode(base64String)) + ";base64," + base64String;
    		}

    		var audioBuffer = new AudioBuffer();
    		audioBuffer.src = new Howl({src: [base64String], html5: true, preload: false});
    		return audioBuffer;
    		#elseif (lime_cffi && !macro)
    		#if !cs
    		// if base64String contains codec data, strip it then decode it.
    		var base64StringSplit = base64String.split(",");
    		var base64StringNoEncoding = base64StringSplit[base64StringSplit.length - 1];
    		var bytes:Bytes = Base64.decode(base64StringNoEncoding);
    		var audioBuffer = new AudioBuffer();
    		audioBuffer.data = new UInt8Array(Bytes.alloc(0));

    		return NativeCFFI.lime_audio_load_bytes(bytes, audioBuffer);
    		#else
    		// if base64String contains codec data, strip it then decode it.
    		var base64StringSplit = base64String.split(",");
    		var base64StringNoEncoding = base64StringSplit[base64StringSplit.length - 1];
    		var bytes:Bytes = Base64.decode(base64StringNoEncoding);
    		var data:Dynamic = NativeCFFI.lime_audio_load_bytes(bytes, null);

    		if (data != null)
    		{
    			var audioBuffer = new AudioBuffer();
    			audioBuffer.bitsPerSample = data.bitsPerSample;
    			audioBuffer.channels = data.channels;
    			audioBuffer.data = new UInt8Array(@:privateAccess new Bytes(data.data.length, data.data.b));
    			audioBuffer.sampleRate = data.sampleRate;
    			return audioBuffer;
    		}
    		#end
    		#end

    		return null;
    	}
    public static function fromBytes(bytes:Bytes):AudioBuffer
    	{
    		if (bytes == null) return null;

    		#if (js && html5 && lime_howlerjs)
    		var audioBuffer = new AudioBuffer();
    		audioBuffer.src = new Howl({src: ["data:" + __getCodec(bytes) + ";base64," + Base64.encode(bytes)], html5: true, preload: false});

    		return audioBuffer;
    		#elseif (lime_cffi && !macro)
    		#if !cs
    		var audioBuffer = new AudioBuffer();
    		audioBuffer.data = new UInt8Array(Bytes.alloc(0));

    		return NativeCFFI.lime_audio_load_bytes(bytes, audioBuffer);
    		#else
    		var data:Dynamic = NativeCFFI.lime_audio_load_bytes(bytes, null);

    		if (data != null)
    		{
    			var audioBuffer = new AudioBuffer();
    			audioBuffer.bitsPerSample = data.bitsPerSample;
    			audioBuffer.channels = data.channels;
    			audioBuffer.data = new UInt8Array(@:privateAccess new Bytes(data.data.length, data.data.b));
    			audioBuffer.sampleRate = data.sampleRate;
    			return audioBuffer;
    		}
    		#end
    		#end

    		return null;
    	}
    public static function fromFile(path:String):AudioBuffer
    	{
    		if (path == null) return null;

    		#if (js && html5 && lime_howlerjs)
    		var audioBuffer = new AudioBuffer();

    		#if force_html5_audio
    		audioBuffer.__srcHowl = new Howl({src: [path], html5: true, preload: false});
    		#else
    		audioBuffer.__srcHowl = new Howl({src: [path], preload: false});
    		#end

    		return audioBuffer;
    		#elseif flash
    		switch (Path.extension(path))
    		{
    			case "ogg", "wav":
    				return null;
    			default:
    		}

    		var audioBuffer = new AudioBuffer();
    		audioBuffer.__srcSound = new Sound(new URLRequest(path));
    		return audioBuffer;
    		#elseif (lime_cffi && !macro)
    		#if !cs
    		var audioBuffer = new AudioBuffer();
    		audioBuffer.data = new UInt8Array(Bytes.alloc(0));

    		return NativeCFFI.lime_audio_load_file(path, audioBuffer);
    		#else
    		var data:Dynamic = NativeCFFI.lime_audio_load_file(path, null);

    		if (data != null)
    		{
    			var audioBuffer = new AudioBuffer();
    			audioBuffer.bitsPerSample = data.bitsPerSample;
    			audioBuffer.channels = data.channels;
    			audioBuffer.data = new UInt8Array(@:privateAccess new Bytes(data.data.length, data.data.b));
    			audioBuffer.sampleRate = data.sampleRate;
    			return audioBuffer;
    		}

    		return null;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function fromFiles(paths:Array<String>):AudioBuffer
    	{
    		#if (js && html5 && lime_howlerjs)
    		var audioBuffer = new AudioBuffer();

    		#if force_html5_audio
    		audioBuffer.__srcHowl = new Howl({src: paths, html5: true, preload: false});
    		#else
    		audioBuffer.__srcHowl = new Howl({src: paths, preload: false});
    		#end

    		return audioBuffer;
    		#else
    		var buffer = null;

    		for (path in paths)
    		{
    			buffer = AudioBuffer.fromFile(path);
    			if (buffer != null) break;
    		}

    		return buffer;
    		#end
    	}
    public static function fromVorbisFile(vorbisFile:VorbisFile):AudioBuffer
    	{
    		if (vorbisFile == null) return null;

    		var info = vorbisFile.info();

    		var audioBuffer = new AudioBuffer();
    		audioBuffer.channels = info.channels;
    		audioBuffer.sampleRate = info.rate;
    		audioBuffer.bitsPerSample = 16;
    		audioBuffer.__srcVorbisFile = vorbisFile;

    		return audioBuffer;
    	}
    @:noCompletion private function get_src():Dynamic
    	{
    		#if (js && html5)
    		#if lime_howlerjs
    		return __srcHowl;
    		#else
    		return __srcAudio;
    		#end
    		#elseif flash
    		return __srcSound;
    		#elseif lime_vorbis
    		return __srcVorbisFile;
    		#else
    		return __srcCustom;
    		#end
    	}
    public static function loadFromFile(path:String):Future<AudioBuffer>
    	{
    		#if (flash || (js && html5))
    		var promise = new Promise<AudioBuffer>();

    		var audioBuffer = AudioBuffer.fromFile(path);

    		if (audioBuffer != null)
    		{
    			#if flash
    			audioBuffer.__srcSound.addEventListener(flash.events.Event.COMPLETE, function(event)
    			{
    				promise.complete(audioBuffer);
    			});

    			audioBuffer.__srcSound.addEventListener(flash.events.ProgressEvent.PROGRESS, function(event)
    			{
    				promise.progress(Std.int(event.bytesLoaded), Std.int(event.bytesTotal));
    			});

    			audioBuffer.__srcSound.addEventListener(flash.events.IOErrorEvent.IO_ERROR, promise.error);
    			#elseif (js && html5 && lime_howlerjs)
    			if (audioBuffer != null)
    			{
    				audioBuffer.__srcHowl.on("load", function()
    				{
    					promise.complete(audioBuffer);
    				});

    				audioBuffer.__srcHowl.on("loaderror", function(id, msg)
    				{
    					promise.error(msg);
    				});

    				audioBuffer.__srcHowl.load();
    			}
    			#else
    			promise.complete(audioBuffer);
    			#end
    		}
    		else
    		{
    			promise.error(null);
    		}

    		return promise.future;
    		#else
    		// TODO: Streaming

    		var request = new HTTPRequest<AudioBuffer>();
    		return request.load(path).then(function(buffer)
    		{
    			if (buffer != null)
    			{
    				return Future.withValue(buffer);
    			}
    			else
    			{
    				return cast Future.withError("");
    			}
    		});
    		#end
    	}
    public static function loadFromFiles(paths:Array<String>):Future<AudioBuffer>
    	{
    		var promise = new Promise<AudioBuffer>();

    		#if (js && html5 && lime_howlerjs)
    		var audioBuffer = AudioBuffer.fromFiles(paths);

    		if (audioBuffer != null)
    		{
    			audioBuffer.__srcHowl.on("load", function()
    			{
    				promise.complete(audioBuffer);
    			});

    			audioBuffer.__srcHowl.on("loaderror", function()
    			{
    				promise.error(null);
    			});

    			audioBuffer.__srcHowl.load();
    		}
    		else
    		{
    			promise.error(null);
    		}
    		#else
    		promise.completeWith(new Future<AudioBuffer>(function() return fromFiles(paths), true));
    		#end

    		return promise.future;
    	}
    public function new() {
        throw new haxe.Exception("TODO lime.media.AudioBuffer.new");
    }
    @:noCompletion private function set_src(value:Dynamic):Dynamic
    	{
    		#if (js && html5)
    		#if lime_howlerjs
    		return __srcHowl = value;
    		#else
    		return __srcAudio = value;
    		#end
    		#elseif flash
    		return __srcSound = value;
    		#elseif lime_vorbis
    		return __srcVorbisFile = value;
    		#else
    		return __srcCustom = value;
    		#end
    	}
}
