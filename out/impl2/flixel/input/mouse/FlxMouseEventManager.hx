package flixel.input.mouse;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMouseEventManager {
    // ---- 字段（成员表实证，51 个）----
    public var add:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var destroy:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var destroy:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var addEvent:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var reorder:Dynamic;
    public var setMouseDownCallback:Dynamic;
    public var setMouseUpCallback:Dynamic;
    public var setMouseClickCallback:Dynamic;
    public var setMouseDoubleClickCallback:Dynamic;
    public var setMouseOverCallback:Dynamic;
    public var setMouseOutCallback:Dynamic;
    public var setMouseMoveCallback:Dynamic;
    public var setMouseWheelCallback:Dynamic;
    public var setObjectMouseEnabled:Dynamic;
    public var isObjectMouseEnabled:Dynamic;
    public var setObjectMouseChildren:Dynamic;
    public var isObjectMouseChildren:Dynamic;
    public var setObjectMouseButtons:Dynamic;
    public var traverseFlxGroup:Dynamic;
    public var get:Dynamic;
    public var sortByMouseChildren:Dynamic;
    public var clearRegistry:Dynamic;
    public var checkOverlap:Dynamic;
    public var checkOverlapWithPoint:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var removeAll:Dynamic;
    public var reorder:Dynamic;
    public var setMouseDownCallback:Dynamic;
    public var setMouseUpCallback:Dynamic;
    public var setMouseClickCallback:Dynamic;
    public var setMouseDoubleClickCallback:Dynamic;
    public var setMouseOverCallback:Dynamic;
    public var setMouseOutCallback:Dynamic;
    public var setMouseMoveCallback:Dynamic;
    public var setMouseWheelCallback:Dynamic;
    public var setObjectMouseEnabled:Dynamic;
    public var isObjectMouseEnabled:Dynamic;
    public var setObjectMouseChildren:Dynamic;
    public var isObjectMouseChildren:Dynamic;
    public var setObjectMouseButtons:Dynamic;

    public function add():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.add");
    }
    public function addEvent():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.addEvent");
    }
    public function checkOverlap():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.checkOverlap");
    }
    public function checkOverlapWithPoint():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.checkOverlapWithPoint");
    }
    function clearRegistry():Void
    	{
    		_overList = null;
    		_downList = null;
    		_clickList = null;
    		_list = FlxDestroyUtil.destroyArray(_list);
    	}
    override public function destroy():Void
    	{
    		clearRegistry();
    		_point = FlxDestroyUtil.put(_point);
    		FlxG.signals.preStateSwitch.remove(removeAll);
    		super.destroy();
    	}
    public function get():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.get");
    }
    public function isObjectMouseChildren():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.isObjectMouseChildren");
    }
    public function isObjectMouseEnabled():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.isObjectMouseEnabled");
    }
    public function new()
    	{
    		super();

    		if (_list != null)
    		{
    			clearRegistry();
    		}
    		_list = new Array<FlxMouseEvent<FlxObject>>();
    		_overList = new Array<FlxMouseEvent<FlxObject>>();
    		_downList = new Array<FlxMouseEvent<FlxObject>>();
    		_clickList = new Array<FlxMouseEvent<FlxObject>>();

    		FlxG.signals.preStateSwitch.add(removeAll);
    	}
    public function remove():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.remove");
    }
    public function removeAll():Void
    	{
    		if (_list != null)
    		{
    			for (event in _list)
    			{
    				event.destroy();
    			}
    		}

    		_list.splice(0, _list.length);
    		_overList = [];
    		_downList = [];
    		_clickList = [];
    	}
    public function reorder():Void
    	{
    		var orderedObjects = new Array<FlxMouseEvent<FlxObject>>();

    		traverseFlxGroup(FlxG.state, orderedObjects);

    		orderedObjects.reverse();
    		_list = orderedObjects;

    		ArraySort.sort(_list, sortByMouseChildren); // stable sort preserves the order of registers with the same mouseChildren status
    	}
    public function setMouseClickCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseClickCallback");
    }
    public function setMouseDoubleClickCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseDoubleClickCallback");
    }
    public function setMouseDownCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseDownCallback");
    }
    public function setMouseMoveCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseMoveCallback");
    }
    public function setMouseOutCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseOutCallback");
    }
    public function setMouseOverCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseOverCallback");
    }
    public function setMouseUpCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseUpCallback");
    }
    public function setMouseWheelCallback():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setMouseWheelCallback");
    }
    public function setObjectMouseButtons():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setObjectMouseButtons");
    }
    public function setObjectMouseChildren():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setObjectMouseChildren");
    }
    public function setObjectMouseEnabled():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseEventManager.setObjectMouseEnabled");
    }
    function sortByMouseChildren(event1:FlxMouseEvent<FlxObject>, event2:FlxMouseEvent<FlxObject>):Int
    	{
    		if (event1.mouseChildren == event2.mouseChildren)
    		{
    			return 0;
    		}

    		if (!event1.mouseChildren)
    		{
    			return -1;
    		}

    		return 1;
    	}
    function traverseFlxGroup(group:FlxTypedGroup<Dynamic>, orderedObjects:Array<FlxMouseEvent<Dynamic>>):Void
    	{
    		for (basic in group.members)
    		{
    			var group = FlxTypedGroup.resolveGroup(basic);
    			if (group != null)
    			{
    				traverseFlxGroup(group, orderedObjects);
    			}
    			if ((basic is FlxObject))
    			{
    				var event = get(cast basic);

    				if (event != null)
    				{
    					orderedObjects.push(event);
    				}
    			}
    		}
    	}
    override public function update(elapsed:Float):Void
    	{
    		super.update(elapsed);

    		var currentOverObjects = new Array<FlxMouseEvent<FlxObject>>();

    		for (event in _list)
    		{
    			if (!event.object.alive || !event.object.exists || !event.object.visible || !event.mouseEnabled)
    			{
    				continue;
    			}

    			if (checkOverlap(event))
    			{
    				currentOverObjects.push(event);

    				if (!event.mouseChildren)
    				{
    					break;
    				}
    			}
    		}

    		// MouseOut - Look for objects that lost mouse over.
    		for (over in _overList)
    		{
    			if (over.onMouseOut != null)
    			{
    				// slightly different logic here - objects whose exists or visible
    				// property has been set to false should also receive a mouse out!
    				if (!over.object.exists || !over.object.visible || get(over.object, currentOverObjects) == null)
    				{
    					over.onMouseOut(over.object);
    				}
    			}
    		}

    		// MouseOver - Look for new objects with mouse over.
    		for (current in currentOverObjects)
    		{
    			if (current.onMouseOver != null)
    			{
    				if (current.object.exists && current.object.visible && get(current.object, _overList) == null)
    				{
    					current.onMouseOver(current.object);
    				}
    			}
    		}

    		#if FLX_MOUSE
    		// If mouse input is not enabled globally, prevent all tracked objects from responding to
    		// down/click/doubleclick/up events until mouse input is re-enabled.
    		if (!FlxG.mouse.enabled)
    			return;

    		// MouseMove - Look for objects with mouse over that have mouseMove callbacks
    		if (FlxG.mouse.justMoved)
    		{
    			for (current in currentOverObjects)
    			{
    				if (current.onMouseMove != null && current.object.exists && current.object.visible)
    				{
    					current.onMouseMove(current.object);
    				}
    			}
    		}

    		// MouseDown - Look for objects with mouse over when user presses mouse button.
    		for (current in currentOverObjects)
    		{
    			if (current.onMouseDown != null && current.object.exists && current.object.visible)
    			{
    				for (buttonID in current.mouseButtons)
    				{
    					if (FlxMouseButton.getByID(buttonID).justPressed)
    					{
    						current.onMouseDown(current.object);
    					}
    				}
    			}
    		}

    		// MouseClick/MouseDoubleClick - Look for objects with mouse down first.
    		if (FlxG.mouse.justPressed)
    		{
    			for (current in currentOverObjects)
    			{
    				if ((current.onMouseClick != null || current.onMouseDoubleClick != null)
    					&& current.object.exists
    					&& current.object.visible)
    				{
    					_downList.push(current);
    				}
    			}
    		}

    		// MouseUp - Look for objects with mouse over when user releases mouse button.
    		for (current in currentOverObjects)
    		{
    			if (current.onMouseUp != null && current.object.exists && current.object.visible)
    			{
    				for (buttonID in current.mouseButtons)
    				{
    					if (FlxMouseButton.getByID(buttonID).justReleased)
    					{
    						current.onMouseUp(current.object);
    					}
    				}
    			}
    		}

    		// MouseClick - Look for objects that had mouse down and now have mouse over when the user releases the mouse button.
    		// DoubleClick - Look for objects that were recently clicked and have just been clicked again.
    		if (_clickList.length > 0 && FlxG.game.ticks - mouseClickedTime > maxDoubleClickDelay)
    		{
    			_clickList = [];
    		}

    		if (FlxG.mouse.justReleased)
    		{
    			mouseClickedTime = FlxG.game.ticks;

    			var previousClickedObjects = _clickList;

    			if (_clickList.length > 0)
    			{
    				_clickList = [];
    			}

    			for (down in _downList)
    			{
    				if (down.object != null
    					&& down.object.exists
    					&& down.object.visible
    					&& get(down.object, currentOverObjects) != null)
    				{
    					if (down.onMouseClick != null)
    					{
    						down.onMouseClick(down.object);
    					}

    					if (down.onMouseDoubleClick != null)
    					{
    						if (get(down.object, previousClickedObjects) != null)
    						{
    							down.onMouseDoubleClick(down.object);
    						}
    						else
    						{
    							_clickList.push(down);
    						}
    					}
    				}
    			}
    		}

    		if (_downList.length > 0 && !FlxG.mouse.pressed)
    		{
    			// if the user just released the mouse OR if the user released the mouse while the window was tabbed out
    			_downList = [];
    		}

    		// MouseWheel - Look for objects with mouse over when user spins the mouse wheel.
    		if (FlxG.mouse.wheel != 0)
    		{
    			for (current in currentOverObjects)
    			{
    				if (current.onMouseWheel != null && current.object.exists && current.object.visible)
    				{
    					current.onMouseWheel(current.object);
    				}
    			}
    		}
    		#end

    		_overList = currentOverObjects;
    	}
}
