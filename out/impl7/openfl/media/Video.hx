package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Video {
    // ---- 字段（成员表实证，2 个）----
    public var videoHeight:Dynamic;
    public var videoWidth:Dynamic;

    private override function __enterFrame(event):Void
    	{
    		__backend.update();
    	}
    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.__getBounds");
    }
    public function __getIndexBuffer():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.__getIndexBuffer");
    }
    public function __getTexture():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.__getTexture");
    }
    public function __getVertexBuffer():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.__getVertexBuffer");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.__hitTest");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.__hitTestMask");
    }
    public function attachNetStream(netStream:NetStream):Void
    	{
    		__stream = netStream;

    		#if (js && html5)
    		if (__stream != null && __stream.__video != null && !__stream.__closed)
    		{
    			__stream.__video.play();
    		}
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.boot");
    }
    public function clear():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.clear");
    }
    public function get_height():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.get_height");
    }
    public function get_videoHeight():Dynamic {
        return videoHeight;
    }
    public function get_videoWidth():Dynamic {
        return videoWidth;
    }
    public function get_width():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.get_width");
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
    public function set_height():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.set_height");
    }
    public function set_width():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Video.set_width");
    }
}
