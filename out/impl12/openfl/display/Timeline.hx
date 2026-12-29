package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Timeline {

    public function __addFrameScript():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__addFrameScript");
    }
    public function __attachMovieClip():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__attachMovieClip");
    }
    public function __enterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__enterFrame");
    }
    public function __evaluateFrameScripts():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__evaluateFrameScripts");
    }
    public function __getNextFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__getNextFrame");
    }
    public function __goto():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__goto");
    }
    @:noCompletion private function __gotoAndPlay(frame:#if (haxe_ver >= "3.4.2") Any #else Dynamic #end, scene:String = null):Void
    	{
    		__play();
    		__goto(__resolveFrameReference(frame));
    	}
    @:noCompletion private function __gotoAndStop(frame:#if (haxe_ver >= "3.4.2") Any #else Dynamic #end, scene:String = null):Void
    	{
    		__stop();
    		__goto(__resolveFrameReference(frame));
    	}
    @:noCompletion private function __nextFrame():Void
    	{
    		__stop();
    		__goto(__currentFrame + 1);
    	}
    @:noCompletion private function __nextScene():Void
    	{
    		// TODO
    	}
    public function __play():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__play");
    }
    @:noCompletion private function __prevFrame():Void
    	{
    		__stop();
    		__goto(__currentFrame - 1);
    	}
    @:noCompletion private function __prevScene():Void
    	{
    		// TODO
    	}
    public function __resolveFrameReference():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__resolveFrameReference");
    }
    @:noCompletion private function __stop():Void
    	{
    		__isPlaying = false;
    	}
    public function __updateFrameLabel():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__updateFrameLabel");
    }
    public function __updateSymbol():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__updateSymbol");
    }
    @:noCompletion public function attachMovieClip(movieClip:MovieClip):Void {}
    @:noCompletion public function enterFrame(frame:Int):Void {}
    @:noCompletion public function initializeSprite(sprite:Sprite):Void {}
    private function new()
    	{
    		__framesLoaded = 1;
    		__totalFrames = 1;
    		__currentLabels = [];

    		__currentFrame = 1;

    		__lastFrameScriptEval = -1;
    		__lastFrameUpdate = -1;
    	}
}
