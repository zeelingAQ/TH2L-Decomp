package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ObjectPool {
    // ---- 字段（成员表实证，10 个）----
    public var add:Dynamic;
    public var clear:Dynamic;
    public var get:Dynamic;
    public var release:Dynamic;
    public var remove:Dynamic;
    public var __addInactive:Dynamic;
    public var __getInactive:Dynamic;
    public var __removeInactive:Dynamic;
    public var get_size:Dynamic;
    public var set_size:Dynamic;

    public function __addInactive():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.__addInactive");
    }
    public function __default_clean():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.__default_clean");
    }
    public function __default_create():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.__default_create");
    }
    public function __getInactive():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.__getInactive");
    }
    public function __removeInactive():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.__removeInactive");
    }
    public function add(object:T):Void
    	{
    		if (!__pool.exists(object))
    		{
    			__pool.set(object, false);
    			clean(object);
    			__addInactive(object);
    		}
    	}
    public function clear():Void
    	{
    		__pool = cast new ObjectMap();

    		activeObjects = 0;
    		inactiveObjects = 0;

    		__inactiveObject0 = null;
    		__inactiveObject1 = null;
    		__inactiveObjectList.clear();
    	}
    public function get():T
    	{
    		var object = null;

    		if (inactiveObjects > 0)
    		{
    			object = __getInactive();
    		}
    		else if (__size == null || activeObjects < __size)
    		{
    			object = create();

    			if (object != null)
    			{
    				__pool.set(object, true);
    				activeObjects++;
    			}
    		}

    		return object;
    	}
    public function get_size():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.get_size");
    }
    public function new(create:Void->T = null, clean:T->Void = null, size:Null<Int> = null)
    	{
    		__pool = cast new ObjectMap();

    		activeObjects = 0;
    		inactiveObjects = 0;

    		__inactiveObject0 = null;
    		__inactiveObject1 = null;
    		__inactiveObjectList = new List<T>();

    		if (create != null)
    		{
    			this.create = create;
    		}
    		if (clean != null)
    		{
    			this.clean = clean;
    		}
    		if (size != null)
    		{
    			this.size = size;
    		}
    	}
    public function release(object:T):Void
    	{
    		#if debug
    		if (!__pool.exists(object))
    		{
    			Log.error("Object is not a member of the pool");
    		}
    		else if (!__pool.get(object))
    		{
    			Log.error("Object has already been released");
    		}
    		#end

    		activeObjects--;

    		if (__size == null || activeObjects + inactiveObjects < __size)
    		{
    			clean(object);
    			__addInactive(object);
    		}
    		else
    		{
    			__pool.remove(object);
    		}
    	}
    public function remove(object:T):Void
    	{
    		if (__pool.exists(object))
    		{
    			__pool.remove(object);

    			if (__inactiveObject0 == object)
    			{
    				__inactiveObject0 = null;
    				inactiveObjects--;
    			}
    			else if (__inactiveObject1 == object)
    			{
    				__inactiveObject1 = null;
    				inactiveObjects--;
    			}
    			else if (__inactiveObjectList.remove(object))
    			{
    				inactiveObjects--;
    			}
    			else
    			{
    				activeObjects--;
    			}
    		}
    	}
    public function set_size():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ObjectPool.set_size");
    }
}
