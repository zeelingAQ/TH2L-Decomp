package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPool {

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
    inline function get_length():Int
    	{
    		return _count;
    	}

    	#if FLX_TRACK_POOLS
    	public function addLogs(?id:String)
    	{
    		if (id == null)
    		{
    			if (_pool.length == 0)
    				preAllocate(1);

    			id = Type.getClassName(Type.getClass(_pool[0])).split(".").pop().split("FlxBase").pop().split("Flx").pop();
    		}

    		FlxG.watch.addFunction(id + "-pool", function()
    		{
    			var most = 0;
    			var topStack:String = null;
    			for (stack in _leakCount.keys())
    			{
    				final count = _leakCount[stack];
    				if (most < count)
    				{
    					most = count;
    					topStack = stack;
    				}
    			}

    			var msg = '$length/$_totalCreated';
    			if (topStack != null)
    				msg += ' | $most from ${prettyStack(topStack)}';
    			return msg;
    		});
    	}

    	function trackGet(obj:T)
    	{
    		final callStack = haxe.CallStack.callStack();
    		final stack = stackToString(callStack[2]);
    		if (stack == null)
    			return;

    		if (autoLog && !_autoLogInitted && FlxG.signals != null)
    		{
    			_autoLogInitted = true;
    			FlxG.signals.postStateSwitch.add(()->addLogs());
    			if (FlxG.game != null && FlxG.state != null)
    				addLogs();
    		}

    		_tracked[obj] = stack;
    		if (_leakCount.exists(stack) == false)
    			_leakCount[stack] = 0;

    		_leakCount[stack]++;
    	}

    	inline function trackPut(obj:T)
    	{
    		final stack = _tracked[obj];
    		_tracked.remove(obj);
    		_leakCount[stack]--;
    	}

    	function stackToString(stack:haxe.CallStack.StackItem)
    	{
    		return switch (stack)
    		{
    			case FilePos(_, file, line, _): '$file[$line]';
    			default: null;
    		}
    	}

    	inline function prettyStack(pos:String)
    	{
    		return pos.split("/").pop().split(".hx").join("");
    	}
    	#end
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
