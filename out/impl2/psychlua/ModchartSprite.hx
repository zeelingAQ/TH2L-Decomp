package psychlua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ModchartSprite {
    // ---- 字段（成员表实证，4 个）----
    public var followPlaybackRate:Dynamic;
    public var set_followPlaybackRate:Dynamic;
    public var playAnim:Dynamic;
    public var addOffset:Dynamic;

    public function addOffset(name:String, x:Float, y:Float)
    	{
    		animOffsets.set(name, [x, y]);
    	}
    public function new(?x:Float = 0, ?y:Float = 0)
    	{
    		super(x, y);
    		antialiasing = ClientPrefs.data.antialiasing;
    	}
    public function playAnim(name:String, forced:Bool = false, ?reverse:Bool = false, ?startFrame:Int = 0)
    	{
    		animation.play(name, forced, reverse, startFrame);

    		var daOffset = animOffsets.get(name);
    		if (animOffsets.exists(name)) offset.set(daOffset[0], daOffset[1]);
    	}
    public function set_followPlaybackRate():Dynamic {
        throw new haxe.Exception("TODO psychlua.ModchartSprite.set_followPlaybackRate");
    }
}
