package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HTML5AudioContext {
    // ---- 字段（成员表实证，35 个）----
    public var canPlayType:Dynamic;
    public var createBuffer:Dynamic;
    public var getAutoplay:Dynamic;
    public var getBuffered:Dynamic;
    public var getCurrentSrc:Dynamic;
    public var getCurrentTime:Dynamic;
    public var getDefaultPlaybackRate:Dynamic;
    public var getDuration:Dynamic;
    public var getEnded:Dynamic;
    public var getError:Dynamic;
    public var getLoop:Dynamic;
    public var getMuted:Dynamic;
    public var getNetworkState:Dynamic;
    public var getPaused:Dynamic;
    public var getPlaybackRate:Dynamic;
    public var getPlayed:Dynamic;
    public var getPreload:Dynamic;
    public var getReadyState:Dynamic;
    public var getSeekable:Dynamic;
    public var getSeeking:Dynamic;
    public var getSrc:Dynamic;
    public var getStartTime:Dynamic;
    public var getVolume:Dynamic;
    public var load:Dynamic;
    public var pause:Dynamic;
    public var play:Dynamic;
    public var setAutoplay:Dynamic;
    public var setCurrentTime:Dynamic;
    public var setDefaultPlaybackRate:Dynamic;
    public var setLoop:Dynamic;
    public var setMuted:Dynamic;
    public var setPlaybackRate:Dynamic;
    public var setPreload:Dynamic;
    public var setSrc:Dynamic;
    public var setVolume:Dynamic;

    public function canPlayType(buffer:AudioBuffer, type:String):String
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.canPlayType(type);
    		}
    		#end

    		return null;
    	}
    public function createBuffer(urlString:String = null):AudioBuffer
    	{
    		#if (js && html5)
    		var buffer = new AudioBuffer();
    		buffer.__srcAudio = new Audio();
    		buffer.__srcAudio.src = urlString;
    		return buffer;
    		#else
    		return null;
    		#end
    	}
    public function getAutoplay(buffer:AudioBuffer):Bool
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.autoplay;
    		}
    		#end

    		return false;
    	}
    public function getBuffered(buffer:AudioBuffer):Dynamic /*TimeRanges*/
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.buffered;
    		}
    		#end

    		return null;
    	}
    public function getCurrentSrc(buffer:AudioBuffer):String
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.currentSrc;
    		}
    		#end

    		return null;
    	}
    public function getCurrentTime(buffer:AudioBuffer):Float
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.currentTime;
    		}
    		#end

    		return 0;
    	}
    public function getDefaultPlaybackRate(buffer:AudioBuffer):Float
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.defaultPlaybackRate;
    		}
    		#end

    		return 1;
    	}
    public function getDuration(buffer:AudioBuffer):Float
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.duration;
    		}
    		#end

    		return 0;
    	}
    public function getEnded(buffer:AudioBuffer):Bool
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.ended;
    		}
    		#end

    		return false;
    	}
    public function getError(buffer:AudioBuffer):Dynamic /*MediaError*/
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.error;
    		}
    		#end

    		return null;
    	}
    public function getLoop(buffer:AudioBuffer):Bool
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.loop;
    		}
    		#end

    		return false;
    	}
    public function getMuted(buffer:AudioBuffer):Bool
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.muted;
    		}
    		#end

    		return false;
    	}
    public function getNetworkState(buffer:AudioBuffer):Int
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.networkState;
    		}
    		#end

    		return 0;
    	}
    public function getPaused(buffer:AudioBuffer):Bool
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.paused;
    		}
    		#end

    		return false;
    	}
    public function getPlaybackRate(buffer:AudioBuffer):Float
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.playbackRate;
    		}
    		#end

    		return 1;
    	}
    public function getPlayed(buffer:AudioBuffer):Dynamic /*TimeRanges*/
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.played;
    		}
    		#end

    		return null;
    	}
    public function getPreload(buffer:AudioBuffer):String
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.preload;
    		}
    		#end

    		return null;
    	}
    public function getReadyState(buffer:AudioBuffer):Int
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.readyState;
    		}
    		#end

    		return 0;
    	}
    public function getSeekable(buffer:AudioBuffer):Dynamic /*TimeRanges*/
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.seekable;
    		}
    		#end

    		return null;
    	}
    public function getSeeking(buffer:AudioBuffer):Bool
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.seeking;
    		}
    		#end

    		return false;
    	}
    public function getSrc(buffer:AudioBuffer):String
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.src;
    		}
    		#end

    		return null;
    	}
    public function getStartTime(buffer:AudioBuffer):Float
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.playbackRate;
    		}
    		#end

    		return 0;
    	}
    public function getVolume(buffer:AudioBuffer):Float
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			return buffer.__srcAudio.volume;
    		}
    		#end

    		return 1;
    	}
    public function load(buffer:AudioBuffer):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.load();
    		}
    		#end
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.media.HTML5AudioContext.new");
    }
    public function pause(buffer:AudioBuffer):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.pause();
    		}
    		#end
    	}
    public function play(buffer:AudioBuffer):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.play();
    		}
    		#end
    	}
    public function setAutoplay(buffer:AudioBuffer, value:Bool):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.autoplay = value;
    		}
    		#end
    	}
    public function setCurrentTime(buffer:AudioBuffer, value:Float):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.currentTime = value;
    		}
    		#end
    	}
    public function setDefaultPlaybackRate(buffer:AudioBuffer, value:Float):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.defaultPlaybackRate = value;
    		}
    		#end
    	}
    public function setLoop(buffer:AudioBuffer, value:Bool):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.loop = value;
    		}
    		#end
    	}
    public function setMuted(buffer:AudioBuffer, value:Bool):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.muted = value;
    		}
    		#end
    	}
    public function setPlaybackRate(buffer:AudioBuffer, value:Float):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.playbackRate = value;
    		}
    		#end
    	}
    public function setPreload(buffer:AudioBuffer, value:String):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.preload = value;
    		}
    		#end
    	}
    public function setSrc(buffer:AudioBuffer, value:String):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.src = value;
    		}
    		#end
    	}
    public function setVolume(buffer:AudioBuffer, value:Float):Void
    	{
    		#if (js && html5)
    		if (buffer.__srcAudio != null)
    		{
    			buffer.__srcAudio.volume = value;
    		}
    		#end
    	}
}
