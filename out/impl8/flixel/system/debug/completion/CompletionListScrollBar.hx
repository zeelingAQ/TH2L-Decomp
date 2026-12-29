package flixel.system.debug.completion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CompletionListScrollBar {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.completion.CompletionListScrollBar.boot");
    }
    public function new(x:Int, y:Int, width:Int, height:Int)
    	{
    		super();

    		this.x = x;
    		this.y = y;

    		addChild(new Bitmap(new BitmapData(width, height, true, BG_COLOR)));
    		handle = new Bitmap(new BitmapData(width, 1, true, HANDLE_COLOR));
    		addChild(handle);
    	}
    public function updateHandle(lower:Int, items:Int, entries:Int)
    	{
    		handle.scaleY = Math.min((height / items) * entries, height);
    		handle.y = (height / items) * lower;
    		handle.y = FlxMath.bound(handle.y, 0, height - handle.scaleY);
    	}
}
