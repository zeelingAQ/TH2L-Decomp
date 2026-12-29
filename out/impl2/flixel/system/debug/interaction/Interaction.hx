package flixel.system.debug.interaction;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Interaction {
    // ---- 字段（成员表实证，37 个）----
    public var handleDebuggerVisibilityChanged:Dynamic;
    public var updateMouse:Dynamic;
    public var handleMouseClick:Dynamic;
    public var belongsToDebugger:Dynamic;
    public var handleMouseInDebugger:Dynamic;
    public var handleKeyEvent:Dynamic;
    public var countToolsWithUIButton:Dynamic;
    public var addTool:Dynamic;
    public var removeTool:Dynamic;
    public var autoResize:Dynamic;
    public var resizeByTotal:Dynamic;
    public var destroy:Dynamic;
    public var isActive:Dynamic;
    public var update:Dynamic;
    public var postDraw:Dynamic;
    public var getDebugGraphics:Dynamic;
    public var drawItemsSelection:Dynamic;
    public var getTool:Dynamic;
    public var toggleVisible:Dynamic;
    public var registerCustomCursor:Dynamic;
    public var updateCustomCursors:Dynamic;
    public var saveSystemCursorInfo:Dynamic;
    public var restoreSystemCursor:Dynamic;
    public var setActiveTool:Dynamic;
    public var setSystemCursorVisibility:Dynamic;
    public var setToolsCursorVisibility:Dynamic;
    public var clearSelection:Dynamic;
    public var keyPressed:Dynamic;
    public var keyJustPressed:Dynamic;
    public var isInUse:Dynamic;
    public var getItemsWithinState:Dynamic;
    public var findItemsWithinState:Dynamic;
    public var addItemsWithinState:Dynamic;
    public var getTopItemWithinState:Dynamic;
    public var findItemsWithinArea:Dynamic;
    public var addItemsWithinArea:Dynamic;
    public var getTopItemWithinArea:Dynamic;

    public function addItemsWithinArea(items:Array<FlxObject>, members:Array<FlxBasic>, area:FlxRect):Void
    	{
    		// we iterate backwards to get the sprites on top first
    		var i = members.length;
    		while (i-- > 0)
    		{
    			final member = members[i];
    			// Ignore invisible or non-existent entities
    			if (member == null || !member.visible || !member.exists)
    				continue;

    			final group = FlxTypedGroup.resolveSelectionGroup(member);
    			if (group != null)
    			{
    				addItemsWithinArea(items, group.members, area);
    			}
    			else if (member is FlxSprite)
    			{
    				final sprite:FlxSprite = cast member;
    				if (isOverSprite(sprite, area))
    					items.push(sprite);
    			}
    			else if (member is FlxObject)
    			{
    				final object:FlxObject = cast member;
    				if (isOverObject(object, area))
    					items.push(object);
    			}
    		}
    	}
    public function addItemsWithinState(items:Array<FlxObject>, state:FlxState, area:FlxRect):Void
    	{
    		addItemsWithinArea(items, state.members, area);
    		if (state.subState != null)
    			addItemsWithinState(items, state.subState, area);
    	}
    public function addTool(tool:Tool):Void
    	{
    		tool.init(this);
    		_tools.push(tool);

    		// If the tool has no button, it is not added to the interaction window
    		var button = tool.button;
    		if (button == null)
    			return;

    		final buttons = countToolsWithUIButton();
    		final row = Math.ceil(buttons / BUTTONS_PER_LINE);
    		final column = (buttons - 1) % BUTTONS_PER_LINE;

    		button.x = PADDING + column * SPACING;
    		button.y = 20 * row;

    		addChild(button);
    		resizeByTotal(buttons);
    	}
    inline function autoResize()
    	{
    		resizeByTotal(countToolsWithUIButton());
    	}
    function belongsToDebugger(object:DisplayObject):Bool
    	{
    		if (object == null)
    			return false;
    		else if ((object is FlxDebugger))
    			return true;
    		return belongsToDebugger(object.parent);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.Interaction.boot");
    }
    public function clearSelection():Void
    	{
    		selectedItems.clear();
    	}
    function countToolsWithUIButton():Int
    	{
    		var count = 0;
    		for (tool in _tools)
    			if (tool.button != null)
    				count++;
    		return count;
    	}
    override public function destroy():Void
    	{
    		FlxG.signals.postDraw.remove(postDraw);
    		FlxG.debugger.visibilityChanged.remove(handleDebuggerVisibilityChanged);

    		FlxG.stage.removeEventListener(MouseEvent.MOUSE_MOVE, updateMouse);
    		FlxG.stage.removeEventListener(MouseEvent.MOUSE_DOWN, handleMouseClick);
    		FlxG.stage.removeEventListener(MouseEvent.MOUSE_UP, handleMouseClick);
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_DOWN, handleKeyEvent);
    		FlxG.stage.removeEventListener(KeyboardEvent.KEY_UP, handleKeyEvent);

    		if (_container != null)
    		{
    			_container.removeEventListener(MouseEvent.MOUSE_OVER, handleMouseInDebugger);
    			_container.removeEventListener(MouseEvent.MOUSE_OUT, handleMouseInDebugger);
    		}

    		if (_customCursor != null)
    		{
    			_customCursor.parent.removeChild(_customCursor);
    			_customCursor = null;
    		}

    		_tools = FlxDestroyUtil.destroyArray(_tools);
    		selectedItems = FlxDestroyUtil.destroy(selectedItems);
    		flixelPointer = FlxDestroyUtil.destroy(flixelPointer);

    		_keysDown = null;
    		_keysUp = null;
    	}
    function drawItemsSelection():Void
    	{
    		var gfx:Graphics = getDebugGraphics();
    		if (gfx == null)
    			return;

    		for (member in selectedItems)
    		{
    			if (member != null && member.scrollFactor != null && member.isOnScreen())
    			{
    				final margin = 0.5;
    				final scroll = FlxG.camera.scroll;
    				// Render a white rectangle centered at the selected item
    				gfx.lineStyle(1.0, 0xFFFFFF, 0.75);
    				gfx.drawRect(member.x - scroll.x - margin, member.y - scroll.y - margin, member.width + margin*2, member.height + margin*2);
    			}
    		}

    		// Draw the debug info to the main camera buffer.
    		if (FlxG.renderBlit)
    			FlxG.camera.buffer.draw(FlxSpriteUtil.flashGfxSprite);
    	}
    public function findItemsWithinArea(items:Array<FlxBasic>, members:Array<FlxBasic>, area:FlxRect):Void
    	{
    		addItemsWithinArea(cast items, members, area);
    	}
    public inline function findItemsWithinState(items:Array<FlxBasic>, state:FlxState, area:FlxRect):Void
    	{
    		addItemsWithinState(cast items, state, area);
    	}
    public function getDebugGraphics():Graphics
    	{
    		if (FlxG.renderBlit)
    		{
    			FlxSpriteUtil.flashGfx.clear();
    			return FlxSpriteUtil.flashGfx;
    		}

    		#if FLX_DEBUG
    		return FlxG.camera.debugLayer.graphics;
    		#end

    		return null;
    	}
    public function getItemsWithinState(state:FlxState, area:FlxRect):Array<FlxObject>
    	{
    		final items = new Array<FlxObject>();

    		addItemsWithinArea(items, state.members, area);
    		if (state.subState != null)
    			addItemsWithinState(items, state.subState, area);

    		return items;
    	}
    public function getTool(className:Class<Tool>):Tool
    	{
    		for (tool in _tools)
    			if (Std.isOfType(tool, className))
    				return tool;
    		return null;
    	}
    public function getTopItemWithinArea(members:Array<FlxBasic>, area:FlxRect):FlxObject
    	{
    		// we iterate backwards to get the sprites on top first
    		var i = members.length;
    		while (i-- > 0)
    		{
    			final member = members[i];
    			// Ignore invisible or non-existent entities
    			if (member == null || !member.visible || !member.exists)
    				continue;

    			final group = FlxTypedGroup.resolveGroup(member);
    			if (group != null)
    			{
    				final result = getTopItemWithinArea(group.members, area);
    				if (result != null)
    					return result;
    			}

    			if (member is FlxSprite)
    			{
    				final sprite:FlxSprite = cast member;
    				if (isOverSprite(sprite, area))
    					return sprite;
    			}
    			else if (member is FlxObject)
    			{
    				final object:FlxObject = cast member;
    				if (isOverObject(object, area))
    					return object;
    			}
    		}
    		return null;
    	}
    public function getTopItemWithinState(state:FlxState, area:FlxRect):FlxObject
    	{
    		if (state.subState != null)
    			return getTopItemWithinState(state.subState, area);

    		return getTopItemWithinArea(state.members, area);
    	}
    function handleDebuggerVisibilityChanged():Void
    	{
    		if (FlxG.debugger.visible)
    		{
    			saveSystemCursorInfo();
    			resetActiveTool();
    		}
    		else
    		{
    			restoreSystemCursor();
    			#if FLX_MOUSE
    			FlxG.mouse.enabled = true;
    			#end
    		}
    	}
    function handleKeyEvent(event:KeyboardEvent):Void
    	{
    		if (event.type == KeyboardEvent.KEY_DOWN)
    			_keysDown.set(event.keyCode, true);
    		else if (event.type == KeyboardEvent.KEY_UP)
    		{
    			_keysDown.set(event.keyCode, false);
    			_keysUp.set(event.keyCode, _turn);
    		}
    	}
    function handleMouseClick(event:MouseEvent):Void
    	{
    		// Did the user click a debugger UI element instead of performing
    		// a click related to a tool?
    		if (event.type == MouseEvent.MOUSE_DOWN && objectBelongsToDebugger(event.target))
    			return;

    		pointerJustPressed = event.type == MouseEvent.MOUSE_DOWN;
    		pointerJustReleased = event.type == MouseEvent.MOUSE_UP;

    		if (pointerJustPressed)
    			pointerPressed = true;
    		else if (pointerJustReleased)
    			pointerPressed = false;
    	}
    function handleMouseInDebugger(event:MouseEvent):Void
    	{
    		// If we are not active, we don't really care about
    		// mouse events in the debugger.
    		if (!isActive())
    			return;

    		if (event.type == MouseEvent.MOUSE_OVER)
    			_debuggerInteraction = true;
    		else if (event.type == MouseEvent.MOUSE_OUT)
    			_debuggerInteraction = false;

    		event.stopPropagation();
    	}
    public function isActive():Bool
    	{
    		return FlxG.debugger.visible && visible;
    	}
    public function isInUse():Bool
    	{
    		return FlxG.debugger.visible && visible && activeTool != null;
    	}
    public function keyJustPressed(key:Int):Bool
    	{
    		var value:Int = _keysUp.get(key) == null ? 0 : _keysUp.get(key);
    		return (_turn - value) == 1;
    	}
    public function keyPressed(key:Int):Bool
    	{
    		return _keysDown.get(key);
    	}
    public function new(container:Sprite)
    	{
    		super("Tools", Icon.interactive, 40, 25, false);
    		reposition(2, 100);
    		_container = container;

    		_customCursor = new Sprite();
    		_customCursor.mouseEnabled = false;
    		_customCursor.mouseChildren = false;
    		_container.addChild(_customCursor);

    		// Add all built-in tools
    		addTool(new Pointer());
    		addTool(new Mover());
    		addTool(new Eraser());
    		addTool(new Transform());
    		addTool(new ToggleBounds());
    		addTool(new LogBitmap());
    		addTool(new TrackObject());

    		FlxG.signals.postDraw.add(postDraw);
    		FlxG.debugger.visibilityChanged.add(handleDebuggerVisibilityChanged);

    		FlxG.stage.addEventListener(MouseEvent.MOUSE_MOVE, updateMouse);
    		FlxG.stage.addEventListener(MouseEvent.MOUSE_DOWN, handleMouseClick);
    		FlxG.stage.addEventListener(MouseEvent.MOUSE_UP, handleMouseClick);
    		FlxG.stage.addEventListener(KeyboardEvent.KEY_DOWN, handleKeyEvent);
    		FlxG.stage.addEventListener(KeyboardEvent.KEY_UP, handleKeyEvent);

    		_container.addEventListener(MouseEvent.MOUSE_OVER, handleMouseInDebugger);
    		_container.addEventListener(MouseEvent.MOUSE_OUT, handleMouseInDebugger);
    	}
    function postDraw():Void
    	{
    		if (!isActive())
    			return;

    		for (tool in _tools)
    			tool.draw();

    		if (shouldDrawItemsSelection)
    			drawItemsSelection();
    	}
    public function registerCustomCursor(name:String, icon:BitmapData, offsetX = 0.0, offsetY = 0.0):Void
    	{
    		if (icon == null)
    			return;

    		#if (FLX_NATIVE_CURSOR && FLX_MOUSE)
    		FlxG.mouse.registerSimpleNativeCursorData(name, icon, new Point(-offsetX, -offsetY));
    		#else
    		var sprite = new Sprite();
    		sprite.x = offsetX;
    		sprite.y = offsetY;
    		sprite.visible = false;
    		sprite.name = name;
    		sprite.addChild(new Bitmap(icon));
    		_customCursor.addChild(sprite);
    		#end
    	}
    public function removeTool(tool)
    	{
    		if (!_tools.contains(tool))
    			return;

    		// If there's no button just remove it
    		if (tool.button == null)
    		{
    			_tools.remove(tool);
    			return;
    		}

    		// if there is a button move all the following buttons
    		var index = _tools.indexOf(tool);
    		var prevX = tool.button.x;
    		var prevY = tool.button.y;

    		_tools.remove(tool);
    		removeChild(tool.button);

    		while (index < _tools.length)
    		{
    			final tool = _tools[index];
    			if (tool.button != null)
    			{
    				// store button pos
    				final tempX = tool.button.x;
    				final tempY = tool.button.y;
    				// set to prev pos
    				tool.button.x = prevX;
    				tool.button.y = prevY;
    				// store prev pos
    				prevX = tempX;
    				prevY = tempY;
    			}
    			index++;
    		}

    		autoResize();
    	}
    inline function resizeByTotal(total:Int)
    	{
    		final spacing = 25;
    		final padding = 10;
    		final rows = Math.ceil(total / BUTTONS_PER_LINE);
    		final columns = Math.min(total, BUTTONS_PER_LINE);
    		resize(spacing * columns + padding, spacing * rows + padding);
    	}
    function restoreSystemCursor():Void
    	{
    		#if FLX_MOUSE
    		FlxG.mouse.useSystemCursor = _wasUsingSystemCursor;
    		FlxG.mouse.visible = _wasMouseVisible;
    		_customCursor.visible = false;
    		#end
    	}
    function saveSystemCursorInfo():Void
    	{
    		#if FLX_MOUSE
    		_wasMouseVisible = FlxG.mouse.visible;
    		_wasUsingSystemCursor = FlxG.mouse.useSystemCursor;
    		#end
    	}
    public function setActiveTool(value:Tool):Void
    	{
    		if (activeTool != null)
    		{
    			activeTool.deactivate();
    			activeTool.button.toggled = true;
    		}

    		// If the requested new tool is the same as the already active one,
    		// we deactive it (toggle behavior).
    		if (activeTool == value)
    			value = null;

    		activeTool = value;

    		resetActiveTool();
    	}
    function setSystemCursorVisibility(status:Bool):Void
    	{
    		#if FLX_MOUSE
    		FlxG.mouse.useSystemCursor = status;
    		#end
    		_customCursor.visible = !status;
    	}
    function setToolsCursorVisibility(status:Bool):Void
    	{
    		#if FLX_MOUSE
    		FlxG.mouse.useSystemCursor = #if FLX_NATIVE_CURSOR status #else false #end;
    		#end
    		_customCursor.visible = status;

    		if (status)
    			return;

    		// Hide any display-list-based custom cursor.
    		// The proper cursor will be marked as visible
    		// in the update loop.
    		for (i in 0..._customCursor.numChildren)
    			_customCursor.getChildAt(i).visible = false;
    	}
    override public function toggleVisible():Void
    	{
    		super.toggleVisible();

    		if (!visible)
    		{
    			// De-select any activate tool
    			setActiveTool(null);
    			restoreSystemCursor();
    		}
    	}
    override public function update():Void
    	{
    		if (!isActive())
    			return;

    		updateCustomCursors();

    		for (tool in _tools)
    			tool.update();

    		pointerJustPressed = false;
    		pointerJustReleased = false;
    		_turn++;
    	}
    public function updateCustomCursors():Void
    	{
    		#if FLX_MOUSE
    		// Do we have an active tool and we are not interacting
    		// with the debugger (e.g. moving the cursor over the
    		// tools bar or the top bar)?
    		if (activeTool != null && !_debuggerInteraction)
    		{
    			// Yes, there is an active tool. Does it has a cursor of its own?
    			if (activeTool.cursor != null)
    			{
    				// Yep. Let's show it then
    				var cursorInUse = activeTool.cursorInUse == "" ? activeTool.getName() : activeTool.cursorInUse;
    				#if FLX_NATIVE_CURSOR
    				// We have lag-free native cursors available, yay!
    				// Activate it then.
    				FlxG.mouse.setNativeCursor(cursorInUse);
    				#else
    				// No fancy native cursors, so we have to emulate it.
    				// Let's make the currently active tool's fake cursor visible
    				for (i in 0..._customCursor.numChildren)
    				{
    					var sprite = _customCursor.getChildAt(i);
    					sprite.visible = sprite.name == cursorInUse;
    				}
    				if (FlxG.mouse.visible)
    					FlxG.mouse.visible = false;
    				#end
    			}
    			else
    			{
    				// No, the current tool has no cursor of its own.
    				// Let's show the system cursor then for navigation
    				FlxG.mouse.useSystemCursor = true;
    			}
    		}
    		else
    		{
    			// No active tool or we are using the debugger.
    			// Let's show the system cursor for navigation.
    			FlxG.mouse.useSystemCursor = true;
    		}
    		#end
    	}
    function updateMouse(event:MouseEvent):Void
    	{
    		#if (neko || js) // openfl/openfl#1305
    		if (event.stageX == null || event.stageY == null)
    			return;
    		#end

    		_customCursor.x = event.stageX;
    		_customCursor.y = event.stageY;

    		#if FLX_MOUSE
    		// Calculate in-game coordinates based on mouse position and camera.
    		_flixelPointer.setRawPositionUnsafe(Std.int(FlxG.game.mouseX), Std.int(FlxG.game.mouseY));

    		// Store Flixel mouse coordinates to speed up all
    		// internal calculations (overlap, etc)
    		flixelPointer.x = _flixelPointer.x;
    		flixelPointer.y = _flixelPointer.y;
    		#end
    	}
}
