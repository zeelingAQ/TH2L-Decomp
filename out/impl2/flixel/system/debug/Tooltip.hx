package flixel.system.debug;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tooltip {
    // ---- 字段（成员表实证，3 个）----
    public var init:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;

    public static function add(element:Sprite, text:String):TooltipOverlay
    	{
    		var tooltip = new TooltipOverlay(element, text);

    		_container.addChild(tooltip);
    		_tooltips.push(tooltip);
    		return tooltip;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.Tooltip.boot");
    }
    public static function init(container:Sprite):Void
    	{
    		_container = container;
    	}
    public static function remove(element:Sprite):Bool
    	{
    		var removed:Bool = false;

    		for (i in 0..._tooltips.length)
    		{
    			if (_tooltips[i] != null && _tooltips[i].owner == element)
    			{
    				var tooltip:TooltipOverlay = _tooltips.splice(i, 1)[0];
    				tooltip.destroy();
    				removed = true;
    				break;
    			}
    		}

    		return removed;
    	}
}
