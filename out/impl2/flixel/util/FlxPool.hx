package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPool {
    // ---- 字段（成员表实证，6 个）----
    public var get:Dynamic;
    public var put:Dynamic;
    public var putUnsafe:Dynamic;
    public var preAllocate:Dynamic;
    public var clear:Dynamic;
    public var get_length:Dynamic;

    public function clear():Array<T>
    	{
    		_count = 0;
    		var oldPool = _pool;
    		_pool = [];
    		return oldPool;
    	}
    public function get():T
    	{
    		final obj:T = if (_count == 0)
    		{
    			#if FLX_TRACK_POOLS
    			_totalCreated++;
    			#end
    			_constructor();
    		}
    		else
    			_pool[--_count];

    		#if FLX_TRACK_POOLS
    		trackGet(obj);
    		#end

    		return obj;
    	}
    public function get_length():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxPool.get_length");
    }
    public function new(constructor:PoolFactory<T>)
    	{
    		_constructor = constructor.getFunction();
    	}
    public function preAllocate(numObjects:Int):Void
    	{
    		while (numObjects-- > 0)
    		{
    			_pool[_count++] = _constructor();
    		}
    	}
    public function put(obj:T):Void
    	{
    		// we don't want to have the same object in the accessible pool twice (ok to have multiple in the inaccessible zone)
    		if (obj != null)
    		{
    			var i:Int = _pool.indexOf(obj);
    			// if the object's spot in the pool was overwritten, or if it's at or past _count (in the inaccessible zone)
    			if (i == -1 || i >= _count)
    				putHelper(obj);
    		}
    	}
    public function putUnsafe(obj:T):Void
    	{
    		// TODO: remove null check and make private?
    		if (obj != null)
    			putHelper(obj);
    	}
}
