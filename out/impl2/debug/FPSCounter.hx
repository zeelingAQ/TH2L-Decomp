package debug;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FPSCounter {
    // ---- 字段（成员表实证，4 个）----
    public var makeField:Dynamic;
    public var layoutFields:Dynamic;
    public var __enterFrame:Dynamic;
    public var get_memoryMegas:Dynamic;

    public function __default_updateText():Dynamic {
        throw new haxe.Exception("TODO debug.FPSCounter.__default_updateText");
    }
    private override function __enterFrame(deltaTime:Float):Void
    	{
    		final now:Float = haxe.Timer.stamp() * 1000;
    		times.push(now);
    		while (times[0] < now - 1000) times.shift();
    		// prevents the overlay from updating every frame, why would you need to anyways @crowplexus
    		if (deltaTimeout < 50) {
    			deltaTimeout += deltaTime;
    			return;
    		}

    		currentFPS = times.length < FlxG.updateFramerate ? times.length : FlxG.updateFramerate;		
    		updateText();
    		deltaTimeout = 0.0;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO debug.FPSCounter.boot");
    }
    public function get_memoryMegas():Dynamic {
        throw new haxe.Exception("TODO debug.FPSCounter.get_memoryMegas");
    }
    public function layoutFields():Dynamic {
        throw new haxe.Exception("TODO debug.FPSCounter.layoutFields");
    }
    public function makeField():Dynamic {
        throw new haxe.Exception("TODO debug.FPSCounter.makeField");
    }
    public function new(x:Float = 10, y:Float = 10, color:Int = 0x000000)
    	{
    		super();

    		this.x = x;
    		this.y = y;

    		currentFPS = 0;
    		selectable = false;
    		mouseEnabled = false;
    		defaultTextFormat = new TextFormat("_sans", 14, color);
    		autoSize = LEFT;
    		multiline = true;
    		text = "FPS: ";

    		times = [];
    	}
}
