package flixel.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxQuadTree {
    // ---- 字段（成员表实证，8 个）----
    public var reset:Dynamic;
    public var destroy:Dynamic;
    public var load:Dynamic;
    public var add:Dynamic;
    public var addObject:Dynamic;
    public var addToList:Dynamic;
    public var execute:Dynamic;
    public var overlapNode:Dynamic;

    public function add(objectOrGroup:FlxBasic, list:Int):Void
    	{
    		_list = list;

    		var group = FlxTypedGroup.resolveGroup(objectOrGroup);
    		if (group != null)
    		{
    			var i:Int = 0;
    			var basic:FlxBasic;
    			var members:Array<FlxBasic> = group.members;
    			var l:Int = group.length;
    			while (i < l)
    			{
    				basic = members[i++];
    				if (basic != null && basic.exists)
    				{
    					group = FlxTypedGroup.resolveGroup(basic);
    					if (group != null)
    					{
    						add(group, list);
    					}
    					else if (basic is FlxObject)
    					{
    						_object = cast basic;
    						if (_object.exists && _object.allowCollisions != NONE)
    						{
    							_objectLeftEdge = _object.x;
    							_objectTopEdge = _object.y;
    							_objectRightEdge = _object.x + _object.width;
    							_objectBottomEdge = _object.y + _object.height;
    							addObject();
    						}
    					}
    				}
    			}
    		}
    		else if (objectOrGroup is FlxObject)
    		{
    			_object = cast objectOrGroup;
    			if (_object.exists && _object.allowCollisions != NONE)
    			{
    				_objectLeftEdge = _object.x;
    				_objectTopEdge = _object.y;
    				_objectRightEdge = _object.x + _object.width;
    				_objectBottomEdge = _object.y + _object.height;
    				addObject();
    			}
    		}
    	}
    function addObject():Void
    	{
    		// If this quad (not its children) lies entirely inside this object, add it here
    		if (!_canSubdivide
    			|| (_leftEdge >= _objectLeftEdge && _rightEdge <= _objectRightEdge && _topEdge >= _objectTopEdge && _bottomEdge <= _objectBottomEdge))
    		{
    			addToList();
    			return;
    		}

    		// See if the selected object fits completely inside any of the quadrants
    		if ((_objectLeftEdge > _leftEdge) && (_objectRightEdge < _midpointX))
    		{
    			if ((_objectTopEdge > _topEdge) && (_objectBottomEdge < _midpointY))
    			{
    				if (_northWestTree == null)
    				{
    					_northWestTree = FlxQuadTree.recycle(_leftEdge, _topEdge, _halfWidth, _halfHeight, this);
    				}
    				_northWestTree.addObject();
    				return;
    			}
    			if ((_objectTopEdge > _midpointY) && (_objectBottomEdge < _bottomEdge))
    			{
    				if (_southWestTree == null)
    				{
    					_southWestTree = FlxQuadTree.recycle(_leftEdge, _midpointY, _halfWidth, _halfHeight, this);
    				}
    				_southWestTree.addObject();
    				return;
    			}
    		}
    		if ((_objectLeftEdge > _midpointX) && (_objectRightEdge < _rightEdge))
    		{
    			if ((_objectTopEdge > _topEdge) && (_objectBottomEdge < _midpointY))
    			{
    				if (_northEastTree == null)
    				{
    					_northEastTree = FlxQuadTree.recycle(_midpointX, _topEdge, _halfWidth, _halfHeight, this);
    				}
    				_northEastTree.addObject();
    				return;
    			}
    			if ((_objectTopEdge > _midpointY) && (_objectBottomEdge < _bottomEdge))
    			{
    				if (_southEastTree == null)
    				{
    					_southEastTree = FlxQuadTree.recycle(_midpointX, _midpointY, _halfWidth, _halfHeight, this);
    				}
    				_southEastTree.addObject();
    				return;
    			}
    		}

    		// If it wasn't completely contained we have to check out the partial overlaps
    		if ((_objectRightEdge > _leftEdge) && (_objectLeftEdge < _midpointX) && (_objectBottomEdge > _topEdge) && (_objectTopEdge < _midpointY))
    		{
    			if (_northWestTree == null)
    			{
    				_northWestTree = FlxQuadTree.recycle(_leftEdge, _topEdge, _halfWidth, _halfHeight, this);
    			}
    			_northWestTree.addObject();
    		}
    		if ((_objectRightEdge > _midpointX) && (_objectLeftEdge < _rightEdge) && (_objectBottomEdge > _topEdge) && (_objectTopEdge < _midpointY))
    		{
    			if (_northEastTree == null)
    			{
    				_northEastTree = FlxQuadTree.recycle(_midpointX, _topEdge, _halfWidth, _halfHeight, this);
    			}
    			_northEastTree.addObject();
    		}
    		if ((_objectRightEdge > _midpointX) && (_objectLeftEdge < _rightEdge) && (_objectBottomEdge > _midpointY) && (_objectTopEdge < _bottomEdge))
    		{
    			if (_southEastTree == null)
    			{
    				_southEastTree = FlxQuadTree.recycle(_midpointX, _midpointY, _halfWidth, _halfHeight, this);
    			}
    			_southEastTree.addObject();
    		}
    		if ((_objectRightEdge > _leftEdge) && (_objectLeftEdge < _midpointX) && (_objectBottomEdge > _midpointY) && (_objectTopEdge < _bottomEdge))
    		{
    			if (_southWestTree == null)
    			{
    				_southWestTree = FlxQuadTree.recycle(_leftEdge, _midpointY, _halfWidth, _halfHeight, this);
    			}
    			_southWestTree.addObject();
    		}
    	}
    function addToList():Void
    	{
    		var ot:FlxLinkedList;
    		if (_list == A_LIST)
    		{
    			if (_tailA.object != null)
    			{
    				ot = _tailA;
    				_tailA = FlxLinkedList.recycle();
    				ot.next = _tailA;
    			}
    			_tailA.object = _object;
    		}
    		else
    		{
    			if (_tailB.object != null)
    			{
    				ot = _tailB;
    				_tailB = FlxLinkedList.recycle();
    				ot.next = _tailB;
    			}
    			_tailB.object = _object;
    		}
    		if (!_canSubdivide)
    		{
    			return;
    		}
    		if (_northWestTree != null)
    		{
    			_northWestTree.addToList();
    		}
    		if (_northEastTree != null)
    		{
    			_northEastTree.addToList();
    		}
    		if (_southEastTree != null)
    		{
    			_southEastTree.addToList();
    		}
    		if (_southWestTree != null)
    		{
    			_southWestTree.addToList();
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxQuadTree.boot");
    }
    public static function clearCache():Void
    	{
    		// null out next pointers to help out garbage collector
    		while (_cachedTreesHead != null)
    		{
    			var node = _cachedTreesHead;
    			_cachedTreesHead = _cachedTreesHead.next;
    			node.next = null;
    		}
    		_NUM_CACHED_QUAD_TREES = 0;
    	}
    override public function destroy():Void
    	{
    		_headA = FlxDestroyUtil.destroy(_headA);
    		_headB = FlxDestroyUtil.destroy(_headB);

    		_tailA = FlxDestroyUtil.destroy(_tailA);
    		_tailB = FlxDestroyUtil.destroy(_tailB);

    		_northWestTree = FlxDestroyUtil.destroy(_northWestTree);
    		_northEastTree = FlxDestroyUtil.destroy(_northEastTree);

    		_southWestTree = FlxDestroyUtil.destroy(_southWestTree);
    		_southEastTree = FlxDestroyUtil.destroy(_southEastTree);

    		_object = null;
    		_processingCallback = null;
    		_notifyCallback = null;

    		exists = false;

    		// Deposit this tree into the linked list for reusal.
    		next = _cachedTreesHead;
    		_cachedTreesHead = this;
    		_NUM_CACHED_QUAD_TREES++;

    		super.destroy();
    	}
    public function execute():Bool
    	{
    		var overlapProcessed:Bool = false;

    		if (_headA.object != null)
    		{
    			var iterator = _headA;
    			while (iterator != null)
    			{
    				_object = iterator.object;
    				if (_useBothLists)
    				{
    					_iterator = _headB;
    				}
    				else
    				{
    					_iterator = iterator.next;
    				}
    				if (_object != null && _object.exists && _object.allowCollisions != NONE && _iterator != null && _iterator.object != null && overlapNode())
    				{
    					overlapProcessed = true;
    				}
    				iterator = iterator.next;
    			}
    		}

    		// Advance through the tree by calling overlap on each child
    		if ((_northWestTree != null) && _northWestTree.execute())
    		{
    			overlapProcessed = true;
    		}
    		if ((_northEastTree != null) && _northEastTree.execute())
    		{
    			overlapProcessed = true;
    		}
    		if ((_southEastTree != null) && _southEastTree.execute())
    		{
    			overlapProcessed = true;
    		}
    		if ((_southWestTree != null) && _southWestTree.execute())
    		{
    			overlapProcessed = true;
    		}

    		return overlapProcessed;
    	}
    public function load(ObjectOrGroup1:FlxBasic, ?ObjectOrGroup2:FlxBasic, ?NotifyCallback:FlxObject->FlxObject->Void,
    			?ProcessCallback:FlxObject->FlxObject->Bool):Void
    	{
    		add(ObjectOrGroup1, A_LIST);
    		if (ObjectOrGroup2 != null)
    		{
    			add(ObjectOrGroup2, B_LIST);
    			_useBothLists = true;
    		}
    		else
    		{
    			_useBothLists = false;
    		}
    		_notifyCallback = NotifyCallback;
    		_processingCallback = ProcessCallback;
    	}
    function new(X:Float, Y:Float, Width:Float, Height:Float, ?Parent:FlxQuadTree)
    	{
    		super();
    		set(X, Y, Width, Height);
    		reset(X, Y, Width, Height, Parent);
    	}
    function overlapNode():Bool
    	{
    		// Calculate bulk hull for _object
    		_objectHullX = (_object.x < _object.last.x) ? _object.x : _object.last.x;
    		_objectHullY = (_object.y < _object.last.y) ? _object.y : _object.last.y;
    		_objectHullWidth = _object.x - _object.last.x;
    		_objectHullWidth = _object.width + ((_objectHullWidth > 0) ? _objectHullWidth : -_objectHullWidth);
    		_objectHullHeight = _object.y - _object.last.y;
    		_objectHullHeight = _object.height + ((_objectHullHeight > 0) ? _objectHullHeight : -_objectHullHeight);

    		// Walk the list and check for overlaps
    		var overlapProcessed:Bool = false;
    		var checkObject:FlxObject;

    		while (_iterator != null)
    		{
    			checkObject = _iterator.object;
    			if (_object == checkObject || !checkObject.exists || checkObject.allowCollisions == NONE)
    			{
    				_iterator = _iterator.next;
    				continue;
    			}

    			// Calculate bulk hull for checkObject
    			_checkObjectHullX = (checkObject.x < checkObject.last.x) ? checkObject.x : checkObject.last.x;
    			_checkObjectHullY = (checkObject.y < checkObject.last.y) ? checkObject.y : checkObject.last.y;
    			_checkObjectHullWidth = checkObject.x - checkObject.last.x;
    			_checkObjectHullWidth = checkObject.width + ((_checkObjectHullWidth > 0) ? _checkObjectHullWidth : -_checkObjectHullWidth);
    			_checkObjectHullHeight = checkObject.y - checkObject.last.y;
    			_checkObjectHullHeight = checkObject.height + ((_checkObjectHullHeight > 0) ? _checkObjectHullHeight : -_checkObjectHullHeight);

    			// Check for intersection of the two hulls
    			if ((_objectHullX + _objectHullWidth > _checkObjectHullX)
    				&& (_objectHullX < _checkObjectHullX + _checkObjectHullWidth)
    				&& (_objectHullY + _objectHullHeight > _checkObjectHullY)
    				&& (_objectHullY < _checkObjectHullY + _checkObjectHullHeight))
    			{
    				// Execute callback functions if they exist
    				if (_processingCallback == null || _processingCallback(_object, checkObject))
    				{
    					overlapProcessed = true;
    					if (_notifyCallback != null)
    					{
    						_notifyCallback(_object, checkObject);
    					}
    				}
    			}
    			if (_iterator != null)
    			{
    				_iterator = _iterator.next;
    			}
    		}

    		return overlapProcessed;
    	}
    public static function recycle(X:Float, Y:Float, Width:Float, Height:Float, ?Parent:FlxQuadTree):FlxQuadTree
    	{
    		if (_cachedTreesHead != null)
    		{
    			var cachedTree:FlxQuadTree = _cachedTreesHead;
    			_cachedTreesHead = _cachedTreesHead.next;
    			_NUM_CACHED_QUAD_TREES--;

    			cachedTree.reset(X, Y, Width, Height, Parent);
    			return cachedTree;
    		}
    		else
    			return new FlxQuadTree(X, Y, Width, Height, Parent);
    	}
    public function reset(X:Float, Y:Float, Width:Float, Height:Float, ?Parent:FlxQuadTree):Void
    	{
    		exists = true;

    		set(X, Y, Width, Height);

    		_headA = _tailA = FlxLinkedList.recycle();
    		_headB = _tailB = FlxLinkedList.recycle();

    		// Copy the parent's children (if there are any)
    		if (Parent != null)
    		{
    			var iterator:FlxLinkedList;
    			var ot:FlxLinkedList;
    			if (Parent._headA.object != null)
    			{
    				iterator = Parent._headA;
    				while (iterator != null)
    				{
    					if (_tailA.object != null)
    					{
    						ot = _tailA;
    						_tailA = FlxLinkedList.recycle();
    						ot.next = _tailA;
    					}
    					_tailA.object = iterator.object;
    					iterator = iterator.next;
    				}
    			}
    			if (Parent._headB.object != null)
    			{
    				iterator = Parent._headB;
    				while (iterator != null)
    				{
    					if (_tailB.object != null)
    					{
    						ot = _tailB;
    						_tailB = FlxLinkedList.recycle();
    						ot.next = _tailB;
    					}
    					_tailB.object = iterator.object;
    					iterator = iterator.next;
    				}
    			}
    		}
    		else
    		{
    			_min = Math.floor((width + height) / (2 * divisions));
    		}
    		_canSubdivide = (width > _min) || (height > _min);

    		// Set up comparison/sort helpers
    		_northWestTree = null;
    		_northEastTree = null;
    		_southEastTree = null;
    		_southWestTree = null;
    		_leftEdge = x;
    		_rightEdge = x + width;
    		_halfWidth = width / 2;
    		_midpointX = _leftEdge + _halfWidth;
    		_topEdge = y;
    		_bottomEdge = y + height;
    		_halfHeight = height / 2;
    		_midpointY = _topEdge + _halfHeight;
    	}
}
