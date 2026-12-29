package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBitmapDataPool {
    // ---- 字段（成员表实证，5 个）----
    public var maxLength:Dynamic;
    public var get:Dynamic;
    public var put:Dynamic;
    public var clear:Dynamic;
    public var set_maxLength:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxBitmapDataPool.boot");
    }
    public static function clear():Void
    	{
    		var node = _head;
    		while (node != null)
    		{
    			var bmd = node.bmd;
    			bmd.dispose();
    			bmd = null;
    			node = node.next;
    		}
    		length = 0;
    		_head = _tail = null;
    	}
    public static function get(w:Int, h:Int, transparent:Bool = true, ?fillColor:FlxColor, ?exactSize:Bool = false):BitmapData
    	{
    		var res:BitmapData = null;

    		// search the pool
    		var node = _head;
    		while (node != null)
    		{
    			var bmd = node.bmd;
    			if ((bmd.transparent == transparent && bmd.width >= w && bmd.height >= h)
    				&& (!exactSize || (exactSize && bmd.width == w && bmd.height == h)))
    			{
    				res = bmd;

    				// remove it from pool
    				if (node.prev != null)
    					node.prev.next = node.next;
    				if (node.next != null)
    					node.next.prev = node.prev;
    				if (node == _head)
    					_head = node.next;
    				if (node == _tail)
    					_tail = node.prev;
    				node = null;
    				length--;
    				break;
    			}
    			node = node.next;
    		}

    		if (res != null) // suitable BitmapData found in the pool
    		{
    			if (fillColor != null)
    			{
    				_rect.x = 0;
    				_rect.y = 0;
    				_rect.width = w;
    				_rect.height = h;
    				res.fillRect(_rect, fillColor);
    			}
    		}
    		else // not found: create a new one
    		{
    			res = new BitmapData(w, h, transparent, fillColor != null ? fillColor : FlxColor.WHITE);
    		}

    		return res;
    	}
    public static function put(bmd:BitmapData):Void
    	{
    		if (length >= maxLength)
    		{
    			var last = _tail;
    			last.bmd.dispose();
    			if (last.prev != null)
    			{
    				last.prev.next = null;
    				_tail = last.prev;
    			}
    			last = null;
    			length--;
    		}

    		var node = new FlxBitmapDataPoolNode(bmd);
    		node.next = _head;
    		if (_head == null)
    		{
    			_head = _tail = node;
    		}
    		else
    		{
    			_head = node;
    			node.next.prev = node;
    		}
    		length++;
    	}
    static function set_maxLength(value:Int):Int
    	{
    		if (maxLength != value)
    		{
    			var node = _tail;
    			while ((node != null) && (length > value))
    			{
    				var bmd = node.bmd;
    				bmd.dispose();
    				bmd = null;
    				node = node.prev;
    				length--;
    			}
    		}
    		return maxLength = value;
    	}
}
