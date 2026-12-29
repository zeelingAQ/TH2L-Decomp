package flixel.system.debug.completion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CompletionListEntry {
    // ---- 字段（成员表实证，4 个）----
    public var selected:Dynamic;
    public var initBitmapDatas:Dynamic;
    public var setItem:Dynamic;
    public var set_selected:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.completion.CompletionListEntry.boot");
    }
    function initBitmapDatas()
    	{
    		if (normalBitmapData == null)
    			normalBitmapData = new BitmapData(WIDTH, HEIGHT, true, COLOR_NORMAL);
    		if (highlightBitmapData == null)
    			highlightBitmapData = new BitmapData(WIDTH, HEIGHT, true, COLOR_HIGHLIGHT);
    	}
    public function new()
    	{
    		super();

    		initBitmapDatas();

    		addChild(background = new Bitmap());
    		background.bitmapData = normalBitmapData;

    		label = DebuggerUtil.createTextField();
    		label.x = GUTTER;
    		addChild(label);
    	}
    public function setItem(item:String)
    	{
    		label.text = item;
    		if (label.width > WIDTH)
    		{
    			label.width = WIDTH;
    			label.autoSize = TextFieldAutoSize.NONE;
    		}
    	}
    function set_selected(selected:Bool):Bool
    	{
    		if (selected == this.selected)
    			return selected;

    		background.bitmapData = selected ? highlightBitmapData : normalBitmapData;

    		return this.selected = selected;
    	}
}
