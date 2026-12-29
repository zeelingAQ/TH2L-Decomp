package flixel.group;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTypedGroup {
    // ---- 字段（成员表实证，43 个）----
    public var maxSize:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var draw:Dynamic;
    public var add:Dynamic;
    public var insert:Dynamic;
    public var recycle:Dynamic;
    public var remove:Dynamic;
    public var replace:Dynamic;
    public var sort:Dynamic;
    public var getFirst:Dynamic;
    public var getFirstHelper:Dynamic;
    public var getLast:Dynamic;
    public var getFirstIndex:Dynamic;
    public var getLastIndex:Dynamic;
    public var any:Dynamic;
    public var every:Dynamic;
    public var getFirstAvailable:Dynamic;
    public var getFirstNull:Dynamic;
    public var getFirstExisting:Dynamic;
    public var getFirstAlive:Dynamic;
    public var getFirstDead:Dynamic;
    public var countLiving:Dynamic;
    public var countDead:Dynamic;
    public var getRandom:Dynamic;
    public var clear:Dynamic;
    public var killMembers:Dynamic;
    public var kill:Dynamic;
    public var reviveMembers:Dynamic;
    public var revive:Dynamic;
    public var iterator:Dynamic;
    public var keyValueIterator:Dynamic;
    public var forEach:Dynamic;
    public var forEachAlive:Dynamic;
    public var forEachDead:Dynamic;
    public var forEachExists:Dynamic;
    public var forEachOfType:Dynamic;
    public var set_maxSize:Dynamic;
    public var get_memberAdded:Dynamic;
    public var get_memberRemoved:Dynamic;
    public var replace:Dynamic;
    public var iterator:Dynamic;
    public var keyValueIterator:Dynamic;

    public function add(basic:T):T
    	{
    		if (basic == null)
    		{
    			FlxG.log.warn("Cannot add a `null` object to a FlxGroup.");
    			return null;
    		}

    		// Don't bother adding an object twice.
    		if (members.indexOf(basic) >= 0)
    			return basic;

    		// First, look for a null entry where we can add the object.
    		final index:Int = getFirstNull();
    		if (index != -1)
    		{
    			members[index] = basic;

    			if (index >= length)
    			{
    				length = index + 1;
    			}

    			onMemberAdd(basic);

    			return basic;
    		}

    		// If the group is full, return the basic
    		if (maxSize > 0 && length >= maxSize)
    			return basic;

    		// If we made it this far, we need to add the basic to the group.
    		members.push(basic);
    		length++;
    		onMemberAdd(basic);

    		return basic;
    	}
    public function any(func:T->Bool):Bool
    	{
    		for (basic in members)
    		{
    			if (basic != null && func(basic))
    				return true;
    		}
    		return false;
    	}
    public function clear():Void
    	{
    		length = 0;

    		if (_memberRemoved != null)
    		{
    			for (member in members)
    				onMemberRemove(member);
    		}

    		FlxArrayUtil.clearArray(members);
    	}
    public function countDead():Int
    	{
    		var count:Int = -1;

    		for (basic in members)
    		{
    			if (basic != null)
    			{
    				if (count < 0)
    					count = 0;
    				if (!basic.alive)
    					count++;
    			}
    		}

    		return count;
    	}
    public function countLiving():Int
    	{
    		var count:Int = -1;

    		for (basic in members)
    		{
    			if (basic != null)
    			{
    				if (count < 0)
    					count = 0;
    				if (basic.exists && basic.alive)
    					count++;
    			}
    		}

    		return count;
    	}
    override public function destroy():Void
    	{
    		super.destroy();

    		FlxDestroyUtil.destroy(_memberAdded);
    		FlxDestroyUtil.destroy(_memberRemoved);

    		if (members != null)
    		{
    			/* Note: basic.destroy() will remove it from it's container, which may be this group.
    			 * So we need to make sure this loop can handle deletions
    			 */
    			var count = length;
    			while (count-- > 0)
    			{
    				final basic = members.shift();
    				if (basic != null)
    					basic.destroy();
    			}

    			members = null;
    		}
    	}
    override public function draw():Void
    	{
    		final oldDefaultCameras = FlxCamera._defaultCameras;
    		if (_cameras != null)
    		{
    			FlxCamera._defaultCameras = _cameras;
    		}

    		for (basic in members)
    		{
    			if (basic != null && basic.exists && basic.visible)
    				basic.draw();
    		}

    		FlxCamera._defaultCameras = oldDefaultCameras;
    	}
    public function every(func:T->Bool):Bool
    	{
    		for (basic in members)
    		{
    			if (basic != null && !func(basic))
    				return false;
    		}
    		return true;
    	}
    public function forEach(func:T->Void, recurse = false)
    	{
    		for (basic in members)
    		{
    			if (basic != null)
    			{
    				if (recurse)
    				{
    					final group = resolveGroup(basic);
    					if (group != null)
    						group.forEach(cast func, recurse);
    				}

    				func(basic);
    			}
    		}
    	}
    public function forEachAlive(func:T->Void, recurse = false)
    	{
    		for (basic in members)
    		{
    			if (basic != null && basic.exists && basic.alive)
    			{
    				if (recurse)
    				{
    					final group = resolveGroup(basic);
    					if (group != null)
    						group.forEachAlive(cast func, recurse);
    				}

    				func(basic);
    			}
    		}
    	}
    public function forEachDead(func:T->Void, recurse = false)
    	{
    		for (basic in members)
    		{
    			if (basic != null && !basic.alive)
    			{
    				if (recurse)
    				{
    					final group = resolveGroup(basic);
    					if (group != null)
    						group.forEachDead(cast func, recurse);
    				}

    				func(basic);
    			}
    		}
    	}
    public function forEachExists(func:T->Void, recurse:Bool = false)
    	{
    		for (basic in members)
    		{
    			if (basic != null && basic.exists)
    			{
    				if (recurse)
    				{
    					final group = resolveGroup(basic);
    					if (group != null)
    						group.forEachExists(cast func, recurse);
    				}

    				func(cast basic);
    			}
    		}
    	}
    public function forEachOfType():Dynamic {
        throw new haxe.Exception("TODO flixel.group.FlxTypedGroup.forEachOfType");
    }
    public function getFirst(func:T->Bool):Null<T>
    	{
    		return getFirstHelper(func);
    	}
    public function getFirstAlive():Null<T>
    	{
    		return getFirstHelper((basic)->basic.exists && basic.alive);
    	}
    public function getFirstAvailable(?objectClass:Class<T>, force = false):Null<T>
    	{
    		for (basic in members)
    		{
    			if (basic != null && !basic.exists && (objectClass == null || Std.isOfType(basic, objectClass)))
    			{
    				if (force && Type.getClassName(Type.getClass(basic)) != Type.getClassName(objectClass))
    				{
    					continue;
    				}
    				return basic;
    			}
    		}

    		return null;
    	}
    public function getFirstDead():Null<T>
    	{
    		return getFirstHelper((basic)->!basic.alive);
    	}
    public function getFirstExisting():Null<T>
    	{
    		return getFirstHelper((basic)->basic.exists);
    	}
    inline function getFirstHelper(func:T->Bool):Null<T>
    	{
    		var result:T = null;
    		for (basic in members)
    		{
    			if (basic != null && func(basic))
    			{
    				result = basic;
    				break;
    			}
    		}
    		return result;
    	}
    public function getFirstIndex(func:T->Bool):Int
    	{
    		var result = -1;
    		for (i=>basic in members)
    		{
    			if (basic != null && func(basic))
    			{
    				result = i;
    				break;
    			}
    		}
    		return result;
    	}
    public function getFirstNull():Int
    	{
    		return members.indexOf(null);
    	}
    public function getLast(func:T->Bool):Null<T>
    	{
    		var result:T = null;
    		var i = members.length;
    		while (i-- > 0)
    		{
    			final basic = members[i];
    			if (basic != null && func(basic))
    			{
    				result = basic;
    				break;
    			}
    		}
    		return result;
    	}
    public function getLastIndex(func:T->Bool):Int
    	{
    		var result = -1;
    		var i = members.length;
    		while (i-- > 0)
    		{
    			final basic = members[i];
    			if (basic != null && func(basic))
    			{
    				result = i;
    				break;
    			}
    		}
    		return result;
    	}
    public function getRandom(startIndex:Int = 0, length:Int = 0)
    	{
    		if (startIndex < 0)
    			startIndex = 0;
    		if (length <= 0)
    			length = this.length;

    		return FlxG.random.getObject(members, startIndex, length);
    	}
    function get_memberAdded():FlxTypedSignal<T->Void>
    	{
    		if (_memberAdded == null)
    			_memberAdded = new FlxTypedSignal<T->Void>();

    		return _memberAdded;
    	}
    function get_memberRemoved():FlxTypedSignal<T->Void>
    	{
    		if (_memberRemoved == null)
    			_memberRemoved = new FlxTypedSignal<T->Void>();

    		return _memberRemoved;
    	}
    public function insert(position:Int, object:T):T
    	{
    		if (object == null)
    		{
    			FlxG.log.warn("Cannot insert a `null` object into a FlxGroup.");
    			return null;
    		}

    		// Don't bother inserting an object twice.
    		if (members.indexOf(object) >= 0)
    			return object;

    		// First, look if the member at position is null, so we can directly assign the object at the position.
    		if (position < length && members[position] == null)
    		{
    			members[position] = object;
    			onMemberAdd(object);

    			return object;
    		}

    		// If the group is full, return the object
    		if (maxSize > 0 && length >= maxSize)
    			return object;

    		// If we made it this far, we need to insert the object into the group at the specified position.
    		members.insert(position, object);
    		length++;
    		onMemberAdd(object);

    		return object;
    	}
    public inline function iterator(?filter:T->Bool):FlxTypedGroupIterator<T>
    	{
    		return new FlxTypedGroupIterator<T>(members, filter);
    	}
    public inline function keyValueIterator()
    	{
    		return members.keyValueIterator();
    	}
    override public function kill():Void
    	{
    		killMembers();

    		super.kill();
    	}
    public function killMembers():Void
    	{
    		for (basic in members)
    		{
    			if (basic != null && basic.exists)
    				basic.kill();
    		}
    	}
    public function new(MaxSize:Int = 0)
    	{
    		super();

    		members = [];
    		maxSize = Std.int(Math.abs(MaxSize));
    		flixelType = GROUP;
    	}
    public function recycle(?objectClass:Class<T>, ?objectFactory:Void->T, force = false, revive = true):T
    	{
    		inline function createObject():T
    		{
    			if (objectFactory != null)
    				return add(objectFactory());

    			if (objectClass != null)
    				return add(Type.createInstance(objectClass, []));

    			return null;
    		}

    		// rotated recycling
    		if (maxSize > 0)
    		{
    			// create new instance
    			if (length < maxSize)
    				return createObject();

    			// get the next member if at capacity
    			final basic = members[_marker++];

    			if (_marker >= maxSize)
    				_marker = 0;

    			if (revive)
    				basic.revive();

    			return cast basic;
    		}

    		// grow-style recycling - grab a basic with exists == false or create a new one
    		final basic = getFirstAvailable(objectClass, force);

    		if (basic != null)
    		{
    			if (revive)
    				basic.revive();
    			return cast basic;
    		}

    		return createObject();
    	}
    public function remove(basic:T, splice = false):T
    	{
    		if (members == null)
    			return null;

    		final index = members.indexOf(basic);

    		if (index < 0)
    			return null;

    		if (splice)
    		{
    			members.splice(index, 1);
    			length--;
    		}
    		else
    			members[index] = null;

    		onMemberRemove(basic);

    		return basic;
    	}
    public function replace(oldObject:T, newObject:T):T
    	{
    		final index = members.indexOf(oldObject);

    		if (index < 0)
    			return null;

    		members[index] = newObject;

    		onMemberRemove(oldObject);
    		onMemberAdd(newObject);

    		return newObject;
    	}
    static function resolveGroup(basic:FlxBasic):FlxTypedGroup<FlxBasic>
    	{
    		if (basic != null)
    		{
    			if (basic.flixelType == GROUP)
    			{
    				return cast basic;
    			}
    			else if (basic.flixelType == SPRITEGROUP)
    			{
    				return cast (cast basic:FlxTypedSpriteGroup<Dynamic>).group;
    			}
    		}
    		return null;
    	}
    static inline function resolveSelectionGroup(basic:FlxBasic)
    	{
    		return resolveGroup(basic);
    	}
    override public function revive():Void
    	{
    		reviveMembers();

    		super.revive();
    	}
    public function reviveMembers():Void
    	{
    		for (basic in members)
    		{
    			if (basic != null && !basic.exists)
    				basic.revive();
    		}
    	}
    function set_maxSize(size:Int):Int
    	{
    		maxSize = Std.int(Math.abs(size));

    		if (_marker >= maxSize)
    			_marker = 0;

    		if (maxSize == 0 || members == null || maxSize >= length)
    			return maxSize;

    		// If the max size has shrunk, we need to get rid of some objects
    		while (length > maxSize)
    		{
    			final basic = members.splice(maxSize - 1, 1)[0];

    			if (basic != null)
    			{
    				onMemberRemove(basic);

    				basic.destroy();
    			}
    			length--;
    		}

    		return maxSize;
    	}
    public inline function sort(func:(Int,T,T)->Int, order = FlxSort.ASCENDING):Void
    	{
    		members.sort(func.bind(order));
    	}
    override public function update(elapsed:Float):Void
    	{
    		for (basic in members)
    		{
    			if (basic != null && basic.exists && basic.active)
    			{
    				basic.update(elapsed);
    			}
    		}
    	}
}
