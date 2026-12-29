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
    public function __gotoAndPlay():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__gotoAndPlay");
    }
    public function __gotoAndStop():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__gotoAndStop");
    }
    public function __nextFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__nextFrame");
    }
    public function __nextScene():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__nextScene");
    }
    public function __play():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__play");
    }
    public function __prevFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__prevFrame");
    }
    public function __prevScene():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__prevScene");
    }
    public function __resolveFrameReference():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__resolveFrameReference");
    }
    public function __stop():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__stop");
    }
    public function __updateFrameLabel():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__updateFrameLabel");
    }
    public function __updateSymbol():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.__updateSymbol");
    }
    public function attachMovieClip():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.attachMovieClip");
    }
    public function enterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.enterFrame");
    }
    public function initializeSprite():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Timeline.initializeSprite");
    }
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
