package flixel.path;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPath {
    // ---- 字段（成员表实证，23 个）----
    public var immovable:Dynamic;
    public var reset:Dynamic;
    public var setProperties:Dynamic;
    public var start:Dynamic;
    public var restart:Dynamic;
    public var setNode:Dynamic;
    public var update:Dynamic;
    public var calculateVelocity:Dynamic;
    public var advancePath:Dynamic;
    public var cancel:Dynamic;
    public var onEnd:Dynamic;
    public var destroy:Dynamic;
    public var add:Dynamic;
    public var addAt:Dynamic;
    public var addPoint:Dynamic;
    public var addPointAt:Dynamic;
    public var remove:Dynamic;
    public var removeAt:Dynamic;
    public var head:Dynamic;
    public var tail:Dynamic;
    public var get_nodes:Dynamic;
    public var set_nodes:Dynamic;
    public var set_immovable:Dynamic;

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
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO flixel.path.FlxPath.destroy");
    }
    public function get_nodes():Dynamic {
        throw new haxe.Exception("TODO flixel.path.FlxPath.get_nodes");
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
    override function restart():FlxPath
    	{
    		super.restart();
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
    public function set_nodes():Dynamic {
        throw new haxe.Exception("TODO flixel.path.FlxPath.set_nodes");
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
    public function update():Dynamic {
        throw new haxe.Exception("TODO flixel.path.FlxPath.update");
    }
}
