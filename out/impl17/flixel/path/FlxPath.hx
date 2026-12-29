package flixel.path;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPath {
    // ---- 字段（成员表实证，1 个）----
    public var immovable:Dynamic;

    public function add(x:Float, y:Float):FlxPath
    	{
    		nodes.push(FlxPoint.get(x, y));
    		return this;
    	}
    public function addAt(x:Float, y:Float, index:Int):FlxPath
    	{
    		if (index < 0)
    			return this;
    		nodes.insert(index, FlxPoint.get(x, y));
    		return this;
    	}
    public function addPoint(node:FlxPoint, asReference:Bool = false):FlxPath
    	{
    		if (asReference)
    		{
    			nodes.push(node);
    		}
    		else
    		{
    			nodes.push(FlxPoint.get(node.x, node.y));
    		}
    		return this;
    	}
    public function addPointAt(node:FlxPoint, index:Int, asReference:Bool = false):FlxPath
    	{
    		if (index < 0)
    			return this;
    		if (asReference)
    		{
    			nodes.insert(index, node);
    		}
    		else
    		{
    			nodes.insert(index, FlxPoint.get(node.x, node.y));
    		}
    		return this;
    	}
    function advancePath(snap:Bool = true):FlxPoint
    	{
    		advance();

    		return current;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.path.FlxPath.boot");
    }
    function calculateVelocity(node:FlxPoint, horizontalOnly:Bool, verticalOnly:Bool):Void
    	{
    		if (horizontalOnly || _point.y == node.y)
    		{
    			object.velocity.x = (_point.x < node.x) ? speed : -speed;
    			angle = (object.velocity.x < 0) ? 180 : 0;

    			if (!horizontalOnly)
    			{
    				object.velocity.y = 0;
    			}
    		}
    		else if (verticalOnly || _point.x == node.x)
    		{
    			object.velocity.y = (_point.y < node.y) ? speed : -speed;
    			angle = (object.velocity.y < 0) ? -90 : 90;

    			if (!verticalOnly)
    			{
    				object.velocity.x = 0;
    			}
    		}
    		else
    		{
    			var velocity = object.velocity.copyFrom(node).subtract(_point);
    			velocity.length = speed;
    			angle = velocity.degrees;
    		}
    	}
    public function cancel():FlxPath
    	{
    		onEnd();

    		if (object != null)
    		{
    			object.velocity.set(0, 0);
    		}
    		return this;
    	}
    public function destroy():Void
    	{
    		FlxDestroyUtil.putArray(_nodes);
    		_nodes = null;
    		object = null;
    		onComplete = null;
    	}
    function get_nodes():Array<FlxPoint>
    	{
    		return _nodes;
    	}
    public function head():FlxPoint
    	{
    		if (nodes.length > 0)
    		{
    			return nodes[0];
    		}
    		return null;
    	}
    public function new(?nodes:Array<FlxPoint>)
    	{
    		super(nodes != null ? nodes.copy() : []);

    		active = false;
    		onEndReached.add(function (_)
    		{
    			if (onComplete != null)
    				onComplete(this);
    		});
    	}
    function onEnd():Void
    	{
    		active = false;
    		if (_wasObjectImmovable != null)
    			object.immovable = _wasObjectImmovable;

    		_wasObjectImmovable = null;
    	}
    public function remove(node:FlxPoint):FlxPoint
    	{
    		var index:Int = nodes.indexOf(node);
    		if (index >= 0)
    		{
    			return nodes.splice(index, 1)[0];
    		}
    		return null;
    	}
    public function removeAt(index:Int):FlxPoint
    	{
    		if (nodes.length <= 0)
    		{
    			return null;
    		}
    		if (index >= nodes.length - 1)
    		{
    			nodes.pop();
    		}
    		return nodes.splice(index, 1)[0];
    	}
    public function reset():FlxPath
    	{
    		#if FLX_DEBUG
    		debugDrawData = {};
    		ignoreDrawDebug = false;
    		#end
    		centerMode = CENTER;
    		return this;
    	}
    function restart():FlxPath
    	{
    		this.restart();
    		active = nodes.length > 0;
    		return this;
    	}
    public function setNode(nodeIndex:Int):FlxPath
    	{
    		startAt(nodeIndex);
    		return this;
    	}
    public function setProperties(speed = 100.0, mode = FlxPathType.FORWARD, autoRotate = false):FlxPath
    	{
    		this.speed = Math.abs(speed);
    		_mode = mode;
    		this.autoRotate = autoRotate;
    		return this;
    	}
    function set_immovable(value:Bool):Bool
    	{
    		if (_firstUpdate || finished || value == immovable)
    			return this.immovable = value;

    		if (value)
    		{
    			_wasObjectImmovable = object.immovable;
    			object.immovable = true;
    		}
    		else if (_wasObjectImmovable != null)
    		{
    			object.immovable = _wasObjectImmovable;
    			_wasObjectImmovable = null;
    		}

    		return this.immovable = value;
    	}
    function set_nodes(Nodes:Array<FlxPoint>):Array<FlxPoint>
    	{
    		if (Nodes != null)
    		{
    			_nodes = Nodes;
    		}
    		return _nodes;
    	}
    public function start(?nodes:Array<FlxPoint>, speed = 100.0, mode = FlxPathType.FORWARD, autoRotate = false,
    			nodesAsReference:Bool = false):FlxPath
    	{
    		if (nodes != null)
    		{
    			if (nodesAsReference)
    			{
    				this.nodes = nodes;
    			}
    			else
    			{
    				this.nodes = nodes.copy();
    			}
    		}

    		setProperties(speed, mode, autoRotate);

    		if (this.nodes.length > 0)
    		{
    			restart();
    		}
    		return this;
    	}
    public function tail():FlxPoint
    	{
    		if (nodes.length > 0)
    		{
    			return nodes[nodes.length - 1];
    		}
    		return null;
    	}
    public function update(elapsed:Float):Void
    	{
    		if (object == null)
    			return;

    		if (_firstUpdate)
    		{
    			_wasObjectImmovable = object.immovable;
    			object.immovable = true;
    			_firstUpdate = false;
    		}

    		// first check if we need to be pointing at the next node yet
    		_point.x = object.x;
    		_point.y = object.y;
    		if (autoCenter)
    		{
    			_point.add(object.width * 0.5, object.height * 0.5);
    		}
    		var node:FlxPoint = _nodes[nodeIndex];
    		var deltaX:Float = node.x - _point.x;
    		var deltaY:Float = node.y - _point.y;

    		var horizontalOnly:Bool = (_mode & FlxPath.HORIZONTAL_ONLY) > 0;
    		var verticalOnly:Bool = (_mode & FlxPath.VERTICAL_ONLY) > 0;

    		if (horizontalOnly)
    		{
    			if (((deltaX > 0) ? deltaX : -deltaX) < speed * elapsed)
    			{
    				node = advancePath();
    			}
    		}
    		else if (verticalOnly)
    		{
    			if (((deltaY > 0) ? deltaY : -deltaY) < speed * elapsed)
    			{
    				node = advancePath();
    			}
    		}
    		else
    		{
    			if (Math.sqrt(deltaX * deltaX + deltaY * deltaY) < speed * elapsed)
    			{
    				node = advancePath();
    			}
    		}

    		// then just move toward the current node at the requested speed
    		if (object != null && speed != 0)
    		{
    			// set velocity based on path mode
    			_point.x = object.x;
    			_point.y = object.y;

    			if (autoCenter)
    			{
    				_point.add(object.width * 0.5, object.height * 0.5);
    			}

    			if (!_point.equals(node))
    			{
    				calculateVelocity(node, horizontalOnly, verticalOnly);
    			}
    			else
    			{
    				object.velocity.set();
    			}

    			// then set object rotation if necessary
    			if (_autoRotate)
    			{
    				object.angularVelocity = 0;
    				object.angularAcceleration = 0;
    				object.angle = angle;
    			}

    			if (finished)
    			{
    				cancel();
    			}
    		}
    	}
}
