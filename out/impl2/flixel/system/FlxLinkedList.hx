package flixel.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxLinkedList {
    // ---- 字段（成员表实证，4 个）----
    public var recycle:Dynamic;
    public var clearCache:Dynamic;
    public var recycle:Dynamic;
    public var clearCache:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxLinkedList.boot");
    }
    public static function clearCache():Void
    	{
    		// null out next pointers to help out garbage collector
    		while (_cachedListsHead != null)
    		{
    			var node = _cachedListsHead;
    			_cachedListsHead = _cachedListsHead.next;
    			node.object = null;
    			node.next = null;
    		}
    		_NUM_CACHED_FLX_LIST = 0;
    	}
    public function destroy():Void
    	{
    		// ensure we haven't been destroyed already
    		if (!exists)
    			return;

    		object = null;
    		if (next != null)
    		{
    			next.destroy();
    		}
    		exists = false;

    		// Deposit this list into the linked list for reusal.
    		next = _cachedListsHead;
    		_cachedListsHead = this;
    		_NUM_CACHED_FLX_LIST++;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.system.FlxLinkedList.new");
    }
    public static function recycle():FlxLinkedList
    	{
    		if (_cachedListsHead != null)
    		{
    			var cachedList:FlxLinkedList = _cachedListsHead;
    			_cachedListsHead = _cachedListsHead.next;
    			_NUM_CACHED_FLX_LIST--;

    			cachedList.exists = true;
    			cachedList.next = null;
    			return cachedList;
    		}
    		else
    			return new FlxLinkedList();
    	}
}
