package flixel.system.debug.interaction.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tool {
    // ---- 字段（成员表实证，13 个）----
    public var init:Dynamic;
    public var update:Dynamic;
    public var draw:Dynamic;
    public var activate:Dynamic;
    public var deactivate:Dynamic;
    public var destroy:Dynamic;
    public var isActive:Dynamic;
    public var setButton:Dynamic;
    public var setCursor:Dynamic;
    public var setCursorInUse:Dynamic;
    public var useDefaultCursor:Dynamic;
    public var onButtonClicked:Dynamic;
    public var getName:Dynamic;

    public function activate():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.activate");
    }
    public function deactivate():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.deactivate");
    }
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.destroy");
    }
    public function draw():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.draw");
    }
    public function getName():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.getName");
    }
    public function init(brain:Interaction):Tool
    	{
    		_brain = brain;
    		return this;
    	}
    public function isActive():Bool
    	{
    		return _brain.activeTool == this && _brain.visible;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.new");
    }
    function onButtonClicked():Void
    	{
    		_brain.setActiveTool(this);
    	}
    function setButton(icon:FlxGraphicAsset):Void
    	{
    		button = new FlxSystemButton(icon.resolveBitmapData(), onButtonClicked, true);
    		button.toggled = true;

    		var tooltipName = _name;
    		if (_shortcut != null)
    			tooltipName += ' ($_shortcut)';
    		Tooltip.add(button, tooltipName);
    	}
    function setCursor(Icon:BitmapData, offsetX = 0.0, offsetY = 0.0):Void
    	{
    		cursor = Icon;
    		_brain.registerCustomCursor(_name, cursor, offsetX, offsetY);
    	}
    function setCursorInUse(customCursorName:String):Void
    	{
    		cursorInUse = customCursorName;
    	}
    public function update():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Tool.update");
    }
    function useDefaultCursor():Void
    	{
    		if (cursorInUse != "")
    			cursorInUse = "";
    	}
}
