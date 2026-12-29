package hxvlc.openfl;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Video {

    private override function __enterFrame(event):Void
    	{
    		__backend.update();
    	}
    public function audioFlush():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.audioFlush");
    }
    public function audioPause():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.audioPause");
    }
    public function audioPlay():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.audioPlay");
    }
    public function audioSetVolume():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.audioSetVolume");
    }
    public function audioSetup():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.audioSetup");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.boot");
    }
    public function dispose():Void
    	{
    		__backend.dispose();

    		if (bitmapData != null)
    		{
    			bitmapData.dispose();

    			@:nullSafety(Off)
    			bitmapData = null;
    		}
    	}
    public function eventManagerCallbacks():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.eventManagerCallbacks");
    }
    public function getMeta(e_meta:Int):Null<String>
    	{
    		return __backend.getMeta(e_meta);
    	}
    public function get_canPause():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_canPause");
    }
    public function get_channel():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_channel");
    }
    public function get_chapter():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_chapter");
    }
    public function get_chapterCount():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_chapterCount");
    }
    public function get_delay():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_delay");
    }
    private function get_duration():Int64
    	{
    		return __backend.getDuration();
    	}
    private function get_isPlaying():Bool
    	{
    		return __backend.getIsPlaying();
    	}
    private function get_isSeekable():Bool
    	{
    		return __backend.getIsSeekable();
    	}
    private function get_length():Int64
    	{
    		return __backend.getLength();
    	}
    private function get_mrl():Null<String>
    	{
    		return __backend.getMrl();
    	}
    private function get_position():Single
    	#else
    	private function get_position():Float
    	#end
    	{
    		return __backend.getPosition();
    	}
    private function get_rate():Single
    	#else
    	private function get_rate():Float
    	#end
    	{
    		return __backend.getRate();
    	}
    public function get_role():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_role");
    }
    private function get_time():Int64
    	{
    		return __backend.getTime();
    	}
    public function get_track():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_track");
    }
    public function get_trackCount():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_trackCount");
    }
    private function get_volume():Float
    	{
    		return __backend.getVolume();
    	}
    public function get_willPlay():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.get_willPlay");
    }
    public function load(location:Location, ?options:Array<String>):Bool
    	{
    		return __backend.load(location, options);
    	}
    public function loadFromSubItem(index:Int, ?options:Array<String>):Bool
    	{
    		return __backend.loadFromSubItem(index, options);
    	}
    public function mediaOpen():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.mediaOpen");
    }
    public function mediaRead():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.mediaRead");
    }
    public function mediaSeek():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.mediaSeek");
    }
    public function new(?instance:#if cpp Instance #else Dynamic #end, smoothing:Bool = true):Void
    	{
    		super(new BitmapData(1, 1, true, 0x000000), NEVER, smoothing);

    		#if cpp
    		__backend = new LibVLCVideo(this, instance);
    		#else
    		__backend = new HTML5Video(this, instance);
    		#end
    	}
    public function nextChapter():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.nextChapter");
    }
    public function parseStop():Void
    	{
    		__backend.parseStop();
    	}
    public function parseWithOptions(parse_flag:Int, timeout:Int):Bool
    	{
    		return __backend.parseWithOptions(parse_flag, timeout);
    	}
    public function pause():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.pause");
    }
    public function play():Bool
    	{
    		return __backend.play();
    	}
    public function previousChapter():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.previousChapter");
    }
    public function resume():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.resume");
    }
    public function saveMeta():Bool
    	{
    		return __backend.saveMeta();
    	}
    public function setMeta(e_meta:Int, value:String):Void
    	{
    		__backend.setMeta(e_meta, value);
    	}
    private override function set_bitmapData(value:BitmapData):BitmapData
    	{
    		__bitmapData = value;
    		__setRenderDirty();
    		return __bitmapData;
    	}
    public function set_channel():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.set_channel");
    }
    public function set_chapter():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.set_chapter");
    }
    public function set_delay():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.set_delay");
    }
    private function set_position(value:Single):Single
    	#else
    	private function set_position(value:Float):Float
    	#end
    	{
    		return __backend.setPosition(value);
    	}
    private function set_rate(value:Single):Single
    	#else
    	private function set_rate(value:Float):Float
    	#end
    	{
    		return __backend.setRate(value);
    	}
    public function set_role():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.set_role");
    }
    private function set_time(value:Int64):Int64
    	{
    		return __backend.setTime(value);
    	}
    public function set_track():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.set_track");
    }
    private function set_volume(value:Float):Float
    	{
    		return __backend.setVolume(value);
    	}
    public function stop():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.stop");
    }
    public function togglePaused():Void
    	{
    		__backend.togglePaused();
    	}
    public function videoDisplay():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.videoDisplay");
    }
    public function videoFormatSetup():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.videoFormatSetup");
    }
    public function videoLock():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.videoLock");
    }
    public function videoUnlock():Dynamic {
        throw new haxe.Exception("TODO hxvlc.openfl.Video.videoUnlock");
    }
}
