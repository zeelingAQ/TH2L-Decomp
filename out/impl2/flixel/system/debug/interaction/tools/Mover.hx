package flixel.system.debug.interaction.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Mover {
    // ---- 字段（成员表实证，5 个）----
    public var init:Dynamic;
    public var update:Dynamic;
    public var stopDragging:Dynamic;
    public var startDragging:Dynamic;
    public var doDragging:Dynamic;

    function doDragging():Void
    	{
    		var dx:Float = _brain.flixelPointer.x - _lastCursorPosition.x;
    		var dy:Float = _brain.flixelPointer.y - _lastCursorPosition.y;

    		for (member in _brain.selectedItems.members)
    		{
    			if (!(member is FlxObject))
    				continue;

    			var object:FlxObject = cast member;
    			if (object != null)
    			{
    				object.x += dx;
    				object.y += dy;
    			}
    		}
    	}
    override public function init(brain:Interaction):Tool
    	{
    		super.init(brain);
    		_lastCursorPosition = new FlxPoint(brain.flixelPointer.x, brain.flixelPointer.x);

    		_name = "Mover";
    		_shortcut = brain.macKeyboard ? "⌘" : "Ctrl";
    		setButton(Icon.mover);
    		setCursor(Icon.mover, -5, -5);

    		return this;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Mover.new");
    }
    function startDragging():Void
    	{
    		if (_dragging)
    			return;

    		_dragging = true;

    		// If we are not active, it means things are being moved around using
    		// the mover's shortcut key. If the pointer is the active tool, it should
    		// not do any selection of items while things are being moved/dragged.
    		if (!isActive() && (_brain.activeTool is Pointer))
    			(cast _brain.activeTool : Pointer).cancelSelection();
    	}
    public function stopDragging():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Mover.stopDragging");
    }
    override public function update():Void
    	{
    		final key = _brain.macKeyboard ? Keyboard.COMMAND : Keyboard.CONTROL;
    		// Is the tool active or its hotkey pressed?
    		if (!isActive() && !_brain.keyPressed(key) && !_dragging)
    			return;

    		if (_brain.pointerPressed && !_dragging)
    			startDragging();
    		else if (_brain.pointerPressed && _dragging)
    			doDragging();
    		else if (_brain.pointerJustReleased)
    			stopDragging();

    		_lastCursorPosition.x = _brain.flixelPointer.x;
    		_lastCursorPosition.y = _brain.flixelPointer.y;
    	}
}
