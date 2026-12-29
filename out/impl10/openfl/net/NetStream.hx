package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NetStream {

    @:noCompletion private function __dispatchStatus(code:String):Void
    	{
    		var event = new NetStatusEvent(NetStatusEvent.NET_STATUS, false, false, {code: code});
    		__connection.dispatchEvent(event);
    		dispatchEvent(event);
    	}
    public function __playStatus():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.__playStatus");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.boot");
    }
    public function close():Void
    	{
    		#if (js && html5)
    		if (__video == null) return;

    		__closed = true;
    		__video.pause();
    		__video.src = "";
    		time = 0;
    		#end
    	}
    public function dispose():Void
    	{
    		#if (js && html5)
    		close();
    		__video = null;
    		#end
    	}
    private function get_soundTransform():SoundTransform;
    	private function get_time():Float;
    	private function get_useHardwareDecoder():Bool;
    	private function get_useJitterBuffer():Bool;
    	private function get_videoCodec():UInt;
    	private function get_videoReliable():Bool;
    	private function get_videoSampleAccess():Bool;
    	private function get_videoStreamSettings():flash.media.VideoStreamSettings;
    	private function set_audioReliable(value:Bool):Bool;
    	private function set_audioSampleAccess(value:Bool):Bool;
    	private function set_backBufferTime(value:Float):Float;
    	private function set_bufferTime(value:Float):Float;
    	private function set_bufferTimeMax(value:Float):Float;
    	private function set_checkPolicyFile(value:Bool):Bool;
    	private function set_client(value:Dynamic):Dynamic;
    	private function set_dataReliable(value:Bool):Bool;
    	private function set_inBufferSeek(value:Bool):Bool;
    	private function set_maxPauseBufferTime(value:Float):Float;
    	private function set_multicastAvailabilitySendToAll(value:Bool):Bool;
    	private function set_multicastAvailabilityUpdatePeriod(value:Float):Float;
    	private function set_multicastFetchPeriod(value:Float):Float;
    	private function set_multicastPushNeighborLimit(value:Float):Float;
    	private function set_multicastRelayMarginDuration(value:Float):Float;
    	private function set_multicastWindowDuration(value:Float):Float;
    	private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHardwareDecoder(value:Bool):Bool;
    	private function set_useJitterBuffer(value:Bool):Bool;
    	private function set_videoReliable(value:Bool):Bool;
    	private function set_videoSampleAccess(value:Bool):Bool;
    	private function set_videoStreamSettings(value:flash.media.VideoStreamSettings):flash.media.VideoStreamSettings;
    	#end
    }
    #else
    typedef NetStream = openfl.net.NetStream;
    #end
    @:noCompletion private function get_speed():Float
    	{
    		#if (js && html5)
    		return __video != null ? __video.playbackRate : 1;
    		#else
    		return 1;
    		#end
    	}
    public function new(connection:NetConnection, peerID:String = null):Void
    	{
    		super();

    		__connection = connection;
    		__soundTransform = new SoundTransform();

    		#if (js && html5)
    		__video = cast Browser.document.createElement("video");

    		__video.setAttribute("playsinline", "");
    		__video.setAttribute("webkit-playsinline", "");
    		__video.setAttribute("crossorigin", "anonymous");

    		__video.addEventListener("error", video_onError, false);
    		__video.addEventListener("waiting", video_onWaiting, false);
    		__video.addEventListener("ended", video_onEnd, false);
    		__video.addEventListener("pause", video_onPause, false);
    		__video.addEventListener("seeking", video_onSeeking, false);
    		__video.addEventListener("playing", video_onPlaying, false);
    		__video.addEventListener("timeupdate", video_onTimeUpdate, false);
    		__video.addEventListener("loadstart", video_onLoadStart, false);
    		__video.addEventListener("stalled", video_onStalled, false);
    		__video.addEventListener("durationchange", video_onDurationChange, false);
    		__video.addEventListener("canplay", video_onCanPlay, false);
    		__video.addEventListener("canplaythrough", video_onCanPlayThrough, false);
    		__video.addEventListener("loadedmetadata", video_onLoadMetaData, false);
    		#end
    	}
    public function pause():Void
    	{
    		#if (js && html5)
    		if (__video != null) __video.pause();
    		#end
    	}
    public function play(url:#if (openfl_html5 && !openfl_doc_gen) Dynamic #else String #end, p1 = null, p2 = null, p3 = null, p4 = null, p5 = null):Void
    	{
    		#if (js && html5)
    		if (__video == null) return;

    		__video.volume = SoundMixer.__soundTransform.volume * __soundTransform.volume;
    		if ((url is String))
    		{
    			__video.src = url;
    		}
    		else
    		{
    			__video.srcObject = cast url;
    		}
    		__video.play();
    		#end
    	}
    public function requestVideoStatus():Void
    	{
    		#if (js && html5)
    		if (__video == null) return;

    		if (__timer == null)
    		{
    			__timer = new Timer(1);
    		}

    		__timer.run = function()
    		{
    			if (__video.paused)
    			{
    				__playStatus("NetStream.Play.pause");
    			}
    			else
    			{
    				__playStatus("NetStream.Play.playing");
    			}

    			__timer.stop();
    		};
    		#end
    	}
    public function resume():Void
    	{
    		#if (js && html5)
    		if (__video != null) __video.play();
    		#end
    	}
    public function seek(time:Float):Void
    	{
    		#if (js && html5)
    		if (__video == null) return;

    		if (time < 0)
    		{
    			time = 0;
    		}
    		else if (time > __video.duration)
    		{
    			time = __video.duration;
    		}

    		__dispatchStatus("NetStream.SeekStart.Notify");
    		__video.currentTime = time;
    		#end
    	}
    private function set_soundTransform(value:SoundTransform):SoundTransform;
    	private function set_useHardwareDecoder(value:Bool):Bool;
    	private function set_useJitterBuffer(value:Bool):Bool;
    	private function set_videoReliable(value:Bool):Bool;
    	private function set_videoSampleAccess(value:Bool):Bool;
    	private function set_videoStreamSettings(value:flash.media.VideoStreamSettings):flash.media.VideoStreamSettings;
    	#end
    }
    #else
    typedef NetStream = openfl.net.NetStream;
    #end
    public function set_speed():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.set_speed");
    }
    public function togglePause():Void
    	{
    		#if (js && html5)
    		if (__video == null) return;

    		if (__video.paused)
    		{
    			__video.play();
    		}
    		else
    		{
    			__video.pause();
    		}
    		#end
    	}
    @:noCompletion private function video_onCanPlay(event:Dynamic):Void
    	{
    		__playStatus("NetStream.Play.canplay");
    	}
    @:noCompletion private function video_onCanPlayThrough(event:Dynamic):Void
    	{
    		__playStatus("NetStream.Play.canplaythrough");
    	}
    public function video_onDurationChanged():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onDurationChanged");
    }
    @:noCompletion private function video_onEnd(event:Dynamic):Void
    	{
    		__dispatchStatus("NetStream.Play.Stop");
    		__dispatchStatus("NetStream.Play.Complete");
    		__playStatus("NetStream.Play.Complete");
    	}
    @:noCompletion private function video_onError(event:Dynamic):Void
    	{
    		__dispatchStatus("NetStream.Play.Stop");
    		__playStatus("NetStream.Play.error");
    	}
    public function video_onLoadMetaData():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onLoadMetaData");
    }
    @:noCompletion private function video_onLoadStart(event:Dynamic):Void
    	{
    		__playStatus("NetStream.Play.loadstart");
    	}
    @:noCompletion private function video_onPause(event:Dynamic):Void
    	{
    		__playStatus("NetStream.Play.pause");
    	}
    @:noCompletion private function video_onPlaying(event:Dynamic):Void
    	{
    		__dispatchStatus("NetStream.Play.Start");
    		__playStatus("NetStream.Play.playing");
    	}
    public function video_onSeeking():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onSeeking");
    }
    @:noCompletion private function video_onStalled(event:Dynamic):Void
    	{
    		__playStatus("NetStream.Play.stalled");
    	}
    public function video_onTimeUpdate():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onTimeUpdate");
    }
    @:noCompletion private function video_onWaiting(event:Dynamic):Void
    	{
    		__playStatus("NetStream.Play.waiting");
    	}
}
