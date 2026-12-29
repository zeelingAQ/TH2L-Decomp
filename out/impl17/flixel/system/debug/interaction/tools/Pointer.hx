package flixel.system.debug.interaction.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Pointer {

    function calculateSelectionArea():Void
    	{
    		_selectionArea.x = _selectionStartPoint.x;
    		_selectionArea.y = _selectionStartPoint.y;
    		_selectionArea.width = _selectionEndPoint.x - _selectionArea.x;
    		_selectionArea.height = _selectionEndPoint.y - _selectionArea.y;

    		if (_selectionArea.width < 0)
    		{
    			_selectionArea.width *= -1;
    			_selectionArea.x = _selectionArea.x - _selectionArea.width;
    		}

    		if (_selectionArea.height < 0)
    		{
    			_selectionArea.height *= -1;
    			_selectionArea.y = _selectionArea.y - _selectionArea.height;
    		}
    	}
    public function cancelSelection()
    	{
    		state = IDLE;
    	}
    override public function draw():Void
    	{
    		var gfx:Graphics = _brain.getDebugGraphics();
    		if (gfx == null)
    			return;

    		switch state
    		{
    			case IDLE | PRESS(_, _):
    			case DRAG(startX, startY):
    				final rect = FlxRect.get();
    				setAbsRect(rect, startX, startY, _brain.flixelPointer.x, _brain.flixelPointer.y);
    				// Render the selection rectangle
    				gfx.lineStyle(0.9, 0xbb0000);
    				gfx.drawRect(FlxG.camera.scroll.x + rect.x, FlxG.camera.scroll.y + rect.y, rect.width, rect.height);
    				rect.put();
    		}

    		// Render everything into the camera buffer
    		if (FlxG.renderBlit)
    			FlxG.camera.buffer.draw(FlxSpriteUtil.flashGfxSprite);
    	}
    override public function init(brain:Interaction):Tool
    	{
    		this.init(brain);

    		_name = "Pointer";
    		setButton(Icon.cross);
    		setCursor(Icon.cross, -5, -5);

    		return this;
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Pointer.new");
    }
    public function startSelection():Void
    	{
    		_selectionHappening = true;
    		_selectionCancelled = false;
    		_selectionStartPoint.set(_brain.flixelPointer.x, _brain.flixelPointer.y);
    		_itemsInSelectionArea.clearArray();
    		updateConsoleSelection();
    	}
    public function stopSelection(findItems:Bool = true):Void
    	{
    		if (!_selectionHappening)
    			return;

    		_selectionEndPoint.set(_brain.flixelPointer.x, _brain.flixelPointer.y);
    		calculateSelectionArea();

    		if (findItems)
    		{
    			_brain.findItemsWithinState(_itemsInSelectionArea, FlxG.state, _selectionArea);
    			updateConsoleSelection();
    		}

    		// Clear everything
    		_selectionHappening = false;
    		_selectionArea.set(0, 0, 0, 0);
    	}
    public function stopSelectionAndFindItems():Array<FlxObject>
    	{
    		if (!_selectionHappening)
    			throw "stopSelectionAndFindItems called when not selecting";

    		_selectionEndPoint.set(_brain.flixelPointer.x, _brain.flixelPointer.y);
    		calculateSelectionArea();

    		var items:Array<FlxObject> = null;
    		if (_selectionArea.width != 0 || _selectionArea.height != 0)
    		{
    			items = _brain.getItemsWithinState(FlxG.state, _selectionArea);
    		}
    		else
    		{
    			// if not using the selection rect then select the top-most item
    			final topItem = _brain.getTopItemWithinState(FlxG.state, _selectionArea);
    			if (topItem != null)
    				items = [topItem];
    		}

    		updateConsoleSelection(items);

    		// Clear everything
    		stopSelection();

    		return items;
    	}
    override public function update():Void
    	{
    		// If the tool is active, update the custom cursor cursor
    		if (!isActive())
    			return;

    		switch state
    		{
    			case IDLE:

    				if (_brain.pointerJustPressed)
    					state = PRESS(_brain.flixelPointer.x, _brain.flixelPointer.y);

    			case PRESS(startX, startY):
    				if (_brain.pointerJustReleased)
    				{
    					final selection = FlxRect.get(startX, startY);
    					final topItem = _brain.getTopItemWithinState(FlxG.state, selection);
    					updateSelected(TOP(topItem));
    					selection.put();

    					state = IDLE;
    				}
    				else if (_brain.flixelPointer.x != startX || _brain.flixelPointer.y != startY)
    					state = DRAG(startX, startY);

    			case DRAG(startX, startY):
    				if (_brain.pointerJustReleased)
    				{
    					final selection = FlxRect.get(startX, startY);
    					setAbsRect(selection, startX, startY, _brain.flixelPointer.x, _brain.flixelPointer.y);
    					final items = _brain.getItemsWithinState(FlxG.state, selection);
    					updateSelected(ALL(items));
    					selection.put();

    					state = IDLE;
    				}
    		}
    	}
    function updateConsoleSelection()
    	{
    		FlxG.console.registerObject("selection", switch (_itemsInSelectionArea.length)
    		{
    			case 0: null;
    			case 1: _itemsInSelectionArea[0];
    			case _: _itemsInSelectionArea;
    		});
    	}
    function updateSelectedItems(items:Array<FlxObject>, drewRect:Bool):Void
    	{
    		// We add things to the selection list if the user is pressing the "add-new-item" key
    		final adding = _brain.keyPressed(Keyboard.SHIFT);
    		final removing = _brain.keyPressed(Keyboard.ALTERNATE) && !adding;

    		// If we are not selectively adding items, just clear
    		// the brain's list of selected items.
    		if (!adding && !removing)
    			_brain.clearSelection();

    		if (items == null || items.length == 0)
    			return;

    		final prevSelectedItems = _brain.selectedItems;
    		if (adding && !drewRect && items.length == 1)
    		{
    			final item = items[0];
    			// if they click a single item, toggle it from the selection
    			if (prevSelectedItems.members.contains(item))
    				prevSelectedItems.remove(item);
    			else
    				prevSelectedItems.add(item);
    		}
    		else if (removing)
    		{
    			for (item in items)
    				prevSelectedItems.remove(item);
    		}
    		else
    		{
    			// add them all
    			for (item in items)
    				prevSelectedItems.add(item);
    		}
    	}
}
