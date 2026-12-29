package openfl.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Sound {
    // ---- 字段（成员表实证，12 个）----
    public var close:Dynamic;
    public var load:Dynamic;
    public var loadCompressedDataFromByteArray:Dynamic;
    public var loadPCMFromByteArray:Dynamic;
    public var play:Dynamic;
    public var get_sampleRate:Dynamic;
    public var get_id3:Dynamic;
    public var get_length:Dynamic;
    public var fromAudioBuffer:Dynamic;
    public var fromFile:Dynamic;
    public var loadFromFile:Dynamic;
    public var loadFromFiles:Dynamic;

    public function close():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.close");
    }
    public function fromAudioBuffer():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.fromAudioBuffer");
    }
    public function fromFile():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.fromFile");
    }
    public function get_id3():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.get_id3");
    }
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
    public function get_sampleRate():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.get_sampleRate");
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
    public function loadCompressedDataFromByteArray():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.loadCompressedDataFromByteArray");
    }
    public function loadFromFile():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.loadFromFile");
    }
    public function loadFromFiles():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.loadFromFiles");
    }
    public function loadPCMFromByteArray():Dynamic {
        throw new haxe.Exception("TODO openfl.media.Sound.loadPCMFromByteArray");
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
