package flixel.system.debug.interaction.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Eraser {
    // ---- 字段（成员表实证，6 个）----
    public var init:Dynamic;
    public var update:Dynamic;
    public var activate:Dynamic;
    public var doDeletion:Dynamic;
    public var findAndDelete:Dynamic;
    public var removeFromMemory:Dynamic;

    override public function activate():Void
    	{
    		doDeletion(_brain.keyPressed(Keyboard.SHIFT));

    		// No need to stay active
    		_brain.setActiveTool(null);
    	}
    function doDeletion(remove:Bool):Void
    	{
    		var selectedItems = _brain.selectedItems;
    		if (selectedItems != null)
    		{
    			findAndDelete(selectedItems, remove);
    			selectedItems.clear();
    		}
    	}
    function findAndDelete(items:FlxTypedGroup<FlxObject>, remove:Bool = false):Void
    	{
    		for (member in items)
    		{
    			if (member == null)
    				continue;

    			if ((member is FlxTypedGroup))
    			{
    				// TODO: walk in the group, removing all members.
    			}
    			else
    			{
    				member.kill();
    				if (remove)
    					removeFromMemory(member, FlxG.state);
    			}
    		}
    	}
    override public function init(Brain:Interaction):Tool
    	{
    		super.init(Brain);
    		_name = "Eraser";
    		return this;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Eraser.new");
    }
    function removeFromMemory(item:FlxBasic, parentGroup:FlxGroup):Void
    	{
    		for (member in parentGroup.members)
    		{
    			if (member == null)
    				continue;

    			if ((member is FlxTypedGroup))
    				removeFromMemory(item, cast member);
    			else if (member == item)
    				parentGroup.remove(member);
    		}
    	}
    override public function update():Void
    	{
    		if (_brain.keyJustPressed(Keyboard.DELETE))
    			doDeletion(_brain.keyPressed(Keyboard.SHIFT));
    	}
}
