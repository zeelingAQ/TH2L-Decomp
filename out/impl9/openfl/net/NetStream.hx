package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NetStream {

    public function __dispatchStatus():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.__dispatchStatus");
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
    public function get_speed():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.get_speed");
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
    public function video_onCanPlay():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onCanPlay");
    }
    public function video_onCanPlayThrough():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onCanPlayThrough");
    }
    public function video_onDurationChanged():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onDurationChanged");
    }
    public function video_onEnd():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onEnd");
    }
    public function video_onError():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onError");
    }
    public function video_onLoadMetaData():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onLoadMetaData");
    }
    public function video_onLoadStart():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onLoadStart");
    }
    public function video_onPause():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onPause");
    }
    public function video_onPlaying():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onPlaying");
    }
    public function video_onSeeking():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onSeeking");
    }
    public function video_onStalled():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onStalled");
    }
    public function video_onTimeUpdate():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onTimeUpdate");
    }
    public function video_onWaiting():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetStream.video_onWaiting");
    }
}
