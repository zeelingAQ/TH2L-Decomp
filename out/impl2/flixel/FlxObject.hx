package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxObject {
    // ---- 字段（成员表实证，63 个）----
    public var x:Dynamic;
    public var y:Dynamic;
    public var width:Dynamic;
    public var height:Dynamic;
    public var pixelPerfectRender:Dynamic;
    public var angle:Dynamic;
    public var moves:Dynamic;
    public var immovable:Dynamic;
    public var allowCollisions:Dynamic;
    public var path:Dynamic;
    public var initVars:Dynamic;
    public var initMotionVars:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var updateMotion:Dynamic;
    public var draw:Dynamic;
    public var overlaps:Dynamic;
    public var overlapsCallback:Dynamic;
    public var overlapsAt:Dynamic;
    public var overlapsAtCallback:Dynamic;
    public var overlapsPoint:Dynamic;
    public var inWorldBounds:Dynamic;
    public var getScreenPosition:Dynamic;
    public var getPosition:Dynamic;
    public var getMidpoint:Dynamic;
    public var getHitbox:Dynamic;
    public var reset:Dynamic;
    public var isOnScreen:Dynamic;
    public var isPixelPerfectRender:Dynamic;
    public var isTouching:Dynamic;
    public var justTouched:Dynamic;
    public var hurt:Dynamic;
    public var screenCenter:Dynamic;
    public var setPosition:Dynamic;
    public var setSize:Dynamic;
    public var getBoundingBox:Dynamic;
    public var getRotatedBounds:Dynamic;
    public var toString:Dynamic;
    public var set_x:Dynamic;
    public var set_y:Dynamic;
    public var set_width:Dynamic;
    public var set_height:Dynamic;
    public var get_width:Dynamic;
    public var get_height:Dynamic;
    public var get_solid:Dynamic;
    public var set_solid:Dynamic;
    public var set_angle:Dynamic;
    public var set_moves:Dynamic;
    public var set_immovable:Dynamic;
    public var set_pixelPerfectRender:Dynamic;
    public var set_allowCollisions:Dynamic;
    public var get_collisonXDrag:Dynamic;
    public var set_collisonXDrag:Dynamic;
    public var set_path:Dynamic;
    public var separate:Dynamic;
    public var updateTouchingFlags:Dynamic;
    public var allowCollisionDrag:Dynamic;
    public var computeOverlapX:Dynamic;
    public var separateX:Dynamic;
    public var updateTouchingFlagsX:Dynamic;
    public var computeOverlapY:Dynamic;
    public var separateY:Dynamic;
    public var updateTouchingFlagsY:Dynamic;

    static function allowCollisionDrag(type:CollisionDragType, object1:FlxObject, object2:FlxObject):Bool
    	{
    		return object2.active && object2.moves && switch (type)
    		{
    			case NEVER: false;
    			case ALWAYS: true;
    			case IMMOVABLE: object2.immovable;
    			case HEAVIER: object2.immovable || object2.mass > object1.mass;
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.boot");
    }
    public static function computeOverlapX(object1:FlxObject, object2:FlxObject, checkMaxOverlap:Bool = true):Float
    	{
    		var overlap:Float = 0;
    		// First, get the two object deltas
    		final delta1:Float = object1.x - object1.last.x;
    		final delta2:Float = object2.x - object2.last.x;

    		if (delta1 != delta2)
    		{
    			// Check if the X hulls actually overlap
    			final delta1Abs:Float = (delta1 > 0) ? delta1 : -delta1;
    			final delta2Abs:Float = (delta2 > 0) ? delta2 : -delta2;

    			final rect1 = FlxRect.get(object1.x - (delta1 > 0 ? delta1 : 0), object1.last.y, object1.width + delta1Abs, object1.height);
    			final rect2 = FlxRect.get(object2.x - (delta2 > 0 ? delta2 : 0), object2.last.y, object2.width + delta2Abs, object2.height);

    			if (rect1.overlaps(rect2))
    			{
    				final maxOverlap:Float = checkMaxOverlap ? (delta1Abs + delta2Abs + SEPARATE_BIAS) : 0;

    				inline function canCollide(obj:FlxObject, dir:FlxDirectionFlags)
    				{
    					return obj.allowCollisions.has(dir);
    				}

    				// If they do overlap (and can), figure out by how much and flip the corresponding flags
    				if (delta1 > delta2)
    				{
    					overlap = object1.x + object1.width - object2.x;
    					if ((checkMaxOverlap && overlap > maxOverlap)
    						|| !canCollide(object1, FlxDirectionFlags.RIGHT)
    						|| !canCollide(object2, FlxDirectionFlags.LEFT))
    					{
    						overlap = 0;
    					}
    					else
    					{
    						object1.touching |= FlxDirectionFlags.RIGHT;
    						object2.touching |= FlxDirectionFlags.LEFT;
    					}
    				}
    				else if (delta1 < delta2)
    				{
    					overlap = object1.x - object2.width - object2.x;
    					if ((checkMaxOverlap && -overlap > maxOverlap)
    						|| !canCollide(object1, FlxDirectionFlags.LEFT)
    						|| !canCollide(object2, FlxDirectionFlags.RIGHT))
    					{
    						overlap = 0;
    					}
    					else
    					{
    						object1.touching |= FlxDirectionFlags.LEFT;
    						object2.touching |= FlxDirectionFlags.RIGHT;
    					}
    				}
    			}

    			rect1.put();
    			rect2.put();
    		}

    		return overlap;
    	}
    public static function computeOverlapY(object1:FlxObject, object2:FlxObject, checkMaxOverlap:Bool = true):Float
    	{
    		var overlap:Float = 0;
    		// First, get the two object deltas
    		final delta1:Float = object1.y - object1.last.y;
    		final delta2:Float = object2.y - object2.last.y;

    		if (delta1 != delta2)
    		{
    			// Check if the Y hulls actually overlap
    			final delta1Abs:Float = (delta1 > 0) ? delta1 : -delta1;
    			final delta2Abs:Float = (delta2 > 0) ? delta2 : -delta2;

    			final rect1 = FlxRect.get(object1.last.x, object1.y - (delta1 > 0 ? delta1 : 0), object1.width, object1.height + delta1Abs);
    			final rect2 = FlxRect.get(object2.last.x, object2.y - (delta2 > 0 ? delta2 : 0), object2.width, object2.height + delta2Abs);

    			if (rect1.overlaps(rect2))
    			{
    				final maxOverlap:Float = checkMaxOverlap ? (delta1Abs + delta2Abs + SEPARATE_BIAS) : 0;

    				inline function canCollide(obj:FlxObject, dir:FlxDirectionFlags)
    				{
    					return obj.allowCollisions.has(dir);
    				}

    				// If they did overlap (and can), figure out by how much and flip the corresponding flags
    				if (delta1 > delta2)
    				{
    					overlap = object1.y + object1.height - object2.y;
    					if ((checkMaxOverlap && (overlap > maxOverlap))
    						|| !canCollide(object1, FlxDirectionFlags.DOWN)
    						|| !canCollide(object2, FlxDirectionFlags.UP))
    					{
    						overlap = 0;
    					}
    					else
    					{
    						object1.touching |= FlxDirectionFlags.DOWN;
    						object2.touching |= FlxDirectionFlags.UP;
    					}
    				}
    				else if (delta1 < delta2)
    				{
    					overlap = object1.y - object2.height - object2.y;
    					if ((checkMaxOverlap && (-overlap > maxOverlap))
    						|| !canCollide(object1, FlxDirectionFlags.UP)
    						|| !canCollide(object2, FlxDirectionFlags.DOWN))
    					{
    						overlap = 0;
    					}
    					else
    					{
    						object1.touching |= FlxDirectionFlags.UP;
    						object2.touching |= FlxDirectionFlags.DOWN;
    					}
    				}
    			}

    			rect1.put();
    			rect2.put();
    		}

    		return overlap;
    	}
    override public function destroy():Void
    	{
    		super.destroy();

    		velocity = FlxDestroyUtil.put(velocity);
    		acceleration = FlxDestroyUtil.put(acceleration);
    		drag = FlxDestroyUtil.put(drag);
    		maxVelocity = FlxDestroyUtil.put(maxVelocity);
    		scrollFactor = FlxDestroyUtil.put(scrollFactor);
    		last = FlxDestroyUtil.put(last);
    		_point = FlxDestroyUtil.put(_point);
    		_rect = FlxDestroyUtil.put(_rect);
    	}
    override public function draw():Void
    	{
    		#if FLX_DEBUG
    		super.draw();
    		if (FlxG.debugger.drawDebug)
    			drawDebug();
    		#end
    	}
    function getBoundingBox(camera:FlxCamera):FlxRect
    	{
    		getScreenPosition(_point, camera);

    		_rect.set(_point.x, _point.y, width, height);
    		_rect = camera.transformRect(_rect);

    		if (isPixelPerfectRender(camera))
    		{
    			_rect.round();
    		}

    		return _rect;
    	}
    public function getHitbox(?rect:FlxRect):FlxRect
    	{
    		if (rect == null)
    			rect = FlxRect.get();
    		return rect.set(x, y, width, height);
    	}
    public function getMidpoint(?point:FlxPoint):FlxPoint
    	{
    		if (point == null)
    			point = FlxPoint.get();
    		return point.set(x + width * 0.5, y + height * 0.5);
    	}
    public function getPosition(?result:FlxPoint):FlxPoint
    	{
    		if (result == null)
    			result = FlxPoint.get();

    		return result.set(x, y);
    	}
    public function getRotatedBounds(?newRect:FlxRect)
    	{
    		if (newRect == null)
    			newRect = FlxRect.get();

    		newRect.set(x, y, width, height);
    		return newRect.getRotatedBounds(angle, null, newRect);
    	}
    public function getScreenPosition(?result:FlxPoint, ?camera:FlxCamera):FlxPoint
    	{
    		if (result == null)
    			result = FlxPoint.get();

    		if (camera == null)
    			camera = getDefaultCamera();

    		result.set(x, y);
    		if (pixelPerfectPosition)
    			result.round();

    		return result.subtract(camera.scroll.x * scrollFactor.x, camera.scroll.y * scrollFactor.y);
    	}
    public function get_collisonXDrag():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.get_collisonXDrag");
    }
    public function get_height():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.get_height");
    }
    inline function get_solid():Bool
    	{
    		return (allowCollisions & FlxDirectionFlags.ANY) > FlxDirectionFlags.NONE;
    	}
    public function get_width():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.get_width");
    }
    public function hurt(damage:Float):Void
    	{
    		health = health - damage;
    		if (health <= 0)
    			kill();
    	}
    public inline function inWorldBounds():Bool
    	{
    		return (x + width > FlxG.worldBounds.x) && (x < FlxG.worldBounds.right) && (y + height > FlxG.worldBounds.y) && (y < FlxG.worldBounds.bottom);
    	}
    inline function initMotionVars():Void
    	{
    		velocity = FlxPoint.get();
    		acceleration = FlxPoint.get();
    		drag = FlxPoint.get();
    		maxVelocity = FlxPoint.get(10000, 10000);
    	}
    function initVars():Void
    	{
    		flixelType = OBJECT;
    		last = FlxPoint.get(x, y);
    		scrollFactor = FlxPoint.get(1, 1);
    		pixelPerfectPosition = FlxObject.defaultPixelPerfectPosition;

    		initMotionVars();
    	}
    public function isOnScreen(?camera:FlxCamera):Bool
    	{
    		if (camera == null)
    			camera = getDefaultCamera();

    		getScreenPosition(_point, camera);
    		return camera.containsPoint(_point, width, height);
    	}
    public function isPixelPerfectRender(?camera:FlxCamera):Bool
    	{
    		if (camera == null)
    			camera = getDefaultCamera();
    		return pixelPerfectRender == null ? camera.pixelPerfectRender : pixelPerfectRender;
    	}
    public inline function isTouching(direction:FlxDirectionFlags):Bool
    	{
    		return touching.hasAny(direction);
    	}
    public inline function justTouched(direction:FlxDirectionFlags):Bool
    	{
    		return touching.hasAny(direction) && !wasTouching.hasAny(direction);
    	}
    public function new(x:Float = 0, y:Float = 0, width:Float = 0, height:Float = 0)
    	{
    		super();

    		this.x = x;
    		this.y = y;
    		this.width = width;
    		this.height = height;

    		initVars();
    	}
    public function overlaps(objectOrGroup:FlxBasic, inScreenSpace:Bool = false, ?camera:FlxCamera):Bool
    	{
    		var group = FlxTypedGroup.resolveGroup(objectOrGroup);
    		if (group != null) // if it is a group
    		{
    			return group.any(overlapsCallback.bind(_, 0, 0, inScreenSpace, camera));
    		}

    		if (objectOrGroup.flixelType == TILEMAP)
    		{
    			// Since tilemap's have to be the caller, not the target, to do proper tile-based collisions,
    			// we redirect the call to the tilemap overlap here.
    			var tilemap:FlxBaseTilemap<Dynamic> = cast objectOrGroup;
    			return tilemap.overlaps(this, inScreenSpace, camera);
    		}

    		var object:FlxObject = cast objectOrGroup;
    		if (!inScreenSpace)
    		{
    			return (object.x + object.width > x) && (object.x < x + width) && (object.y + object.height > y) && (object.y < y + height);
    		}

    		if (camera == null)
    			camera = getDefaultCamera();

    		var objectScreenPos:FlxPoint = object.getScreenPosition(null, camera);
    		getScreenPosition(_point, camera);
    		return (objectScreenPos.x + object.width > _point.x)
    			&& (objectScreenPos.x < _point.x + width)
    			&& (objectScreenPos.y + object.height > _point.y)
    			&& (objectScreenPos.y < _point.y + height);
    	}
    public function overlapsAt(x:Float, y:Float, objectOrGroup:FlxBasic, inScreenSpace = false, ?camera:FlxCamera):Bool
    	{
    		var group = FlxTypedGroup.resolveGroup(objectOrGroup);
    		if (group != null) // if it is a group
    		{
    			return group.any(overlapsAtCallback.bind(_, x, y, inScreenSpace, camera));
    		}

    		if (objectOrGroup.flixelType == TILEMAP)
    		{
    			// Since tilemap's have to be the caller, not the target, to do proper tile-based collisions,
    			// we redirect the call to the tilemap overlap here.
    			// However, since this is overlapsAt(), we also have to invent the appropriate position for the tilemap.
    			// So we calculate the offset between the player and the requested position, and subtract that from the tilemap.
    			var tilemap:FlxBaseTilemap<Dynamic> = cast objectOrGroup;
    			return tilemap.overlapsAt(tilemap.x - (x - this.x), tilemap.y - (y - this.y), this, inScreenSpace, camera);
    		}

    		var object:FlxObject = cast objectOrGroup;
    		if (!inScreenSpace)
    		{
    			return (object.x + object.width > x) && (object.x < x + width) && (object.y + object.height > y) && (object.y < y + height);
    		}

    		if (camera == null)
    			camera = getDefaultCamera();

    		var objectScreenPos:FlxPoint = object.getScreenPosition(null, camera);
    		getScreenPosition(_point, camera);
    		return (objectScreenPos.x + object.width > _point.x)
    			&& (objectScreenPos.x < _point.x + width)
    			&& (objectScreenPos.y + object.height > _point.y)
    			&& (objectScreenPos.y < _point.y + height);
    	}
    inline function overlapsAtCallback(objectOrGroup:FlxBasic, x:Float, y:Float, inScreenSpace:Bool, camera:FlxCamera):Bool
    	{
    		return overlapsAt(x, y, objectOrGroup, inScreenSpace, camera);
    	}
    inline function overlapsCallback(objectOrGroup:FlxBasic, x:Float, y:Float, inScreenSpace:Bool, camera:FlxCamera):Bool
    	{
    		return overlaps(objectOrGroup, inScreenSpace, camera);
    	}
    public function overlapsPoint(point:FlxPoint, inScreenSpace = false, ?camera:FlxCamera):Bool
    	{
    		if (!inScreenSpace)
    		{
    			return (point.x >= x) && (point.x < x + width) && (point.y >= y) && (point.y < y + height);
    		}

    		if (camera == null)
    			camera = getDefaultCamera();

    		final xPos:Float = point.x - camera.scroll.x;
    		final yPos:Float = point.y - camera.scroll.y;
    		getScreenPosition(_point, camera);
    		point.putWeak();
    		return (xPos >= _point.x) && (xPos < _point.x + width) && (yPos >= _point.y) && (yPos < _point.y + height);
    	}
    public function reset(x:Float, y:Float):Void
    	{
    		touching = FlxDirectionFlags.NONE;
    		wasTouching = FlxDirectionFlags.NONE;
    		setPosition(x, y);
    		last.set(this.x, this.y);
    		velocity.zero();
    		revive();
    	}
    public inline function screenCenter(axes:FlxAxes = XY):FlxObject
    	{
    		if (axes.x)
    			x = (FlxG.width - width) / 2;

    		if (axes.y)
    			y = (FlxG.height - height) / 2;

    		return this;
    	}
    public static function separate(object1:FlxObject, object2:FlxObject):Bool
    	{
    		final separatedX = separateX(object1, object2);
    		final separatedY = separateY(object1, object2);
    		return separatedX || separatedY;

    		/*
    		 * Note: can't do the following, FlxTilemapExt works better when you separate all
    		 * tiles in the x and then all tiles the y, rather than iterating all overlapping
    		 * tiles and separating the x and y on each of them. If we find a way around this
    		 * if would be more efficient to do the following
    		 */
    		// function helper(object1, object2)
    		// {
    		// 	final separatedX = separateXHelper(object1, object2);
    		// 	final separatedY = separateYHelper(object1, object2);
    		// 	return separatedX || separatedY;
    		// }
    		// return processCheckTilemap(object1, object2, helper);
    	}
    public static function separateX(object1:FlxObject, object2:FlxObject):Bool
    	{
    		return processCheckTilemap(object1, object2, separateXHelper);
    	}
    public static function separateY(object1:FlxObject, object2:FlxObject):Bool
    	{
    		return processCheckTilemap(object1, object2, separateYHelper);
    	}
    public function setPosition(x = 0.0, y = 0.0):Void
    	{
    		this.x = x;
    		this.y = y;
    	}
    public function setSize(width:Float, height:Float)
    	{
    		this.width = width;
    		this.height = height;
    	}
    function set_allowCollisions(value:FlxDirectionFlags):FlxDirectionFlags
    	{
    		return allowCollisions = value;
    	}
    function set_angle(value:Float):Float
    	{
    		return angle = value;
    	}
    public function set_collisonXDrag():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.set_collisonXDrag");
    }
    function set_height(value:Float):Float
    	{
    		#if FLX_DEBUG
    		if (value < 0)
    		{
    			FlxG.log.warn("An object's height cannot be smaller than 0. Use offset for sprites to control the hitbox position!");
    			return value;
    		}
    		#end

    		return height = value;
    	}
    function set_immovable(value:Bool):Bool
    	{
    		return immovable = value;
    	}
    function set_moves(value:Bool):Bool
    	{
    		return moves = value;
    	}
    function set_path(path:FlxPath):FlxPath
    	{
    		if (this.path == path)
    			return path;

    		if (this.path != null)
    			this.path.object = null;

    		if (path != null)
    			path.object = this;
    		return this.path = path;
    	}
    function set_pixelPerfectRender(value:Bool):Bool
    	{
    		return pixelPerfectRender = value;
    	}
    function set_solid(value:Bool):Bool
    	{
    		allowCollisions = value ? FlxDirectionFlags.ANY : FlxDirectionFlags.NONE;
    		return value;
    	}
    function set_width(value:Float):Float
    	{
    		#if FLX_DEBUG
    		if (value < 0)
    		{
    			FlxG.log.warn("An object's width cannot be smaller than 0. Use offset for sprites to control the hitbox position!");
    			return value;
    		}
    		#end

    		return width = value;
    	}
    public function set_x():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.set_x");
    }
    public function set_y():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxObject.set_y");
    }
    override public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("x", x),
    			LabelValuePair.weak("y", y),
    			LabelValuePair.weak("w", width),
    			LabelValuePair.weak("h", height),
    			LabelValuePair.weak("visible", visible),
    			LabelValuePair.weak("velocity", velocity)
    		]);
    	}
    override public function update(elapsed:Float):Void
    	{
    		#if FLX_DEBUG
    		// this just increments FlxBasic.activeCount, no need to waste a function call on release
    		super.update(elapsed);
    		#end

    		last.set(x, y);

    		if (path != null && path.active)
    			path.update(elapsed);

    		if (moves)
    			updateMotion(elapsed);

    		wasTouching = touching;
    		touching = FlxDirectionFlags.NONE;
    	}
    function updateMotion(elapsed:Float):Void
    	{
    		var velocityDelta = 0.5 * (FlxVelocity.computeVelocity(angularVelocity, angularAcceleration, angularDrag, maxAngular, elapsed) - angularVelocity);
    		angularVelocity += velocityDelta;
    		angle += angularVelocity * elapsed;
    		angularVelocity += velocityDelta;

    		velocityDelta = 0.5 * (FlxVelocity.computeVelocity(velocity.x, acceleration.x, drag.x, maxVelocity.x, elapsed) - velocity.x);
    		velocity.x += velocityDelta;
    		var delta = velocity.x * elapsed;
    		velocity.x += velocityDelta;
    		x += delta;

    		velocityDelta = 0.5 * (FlxVelocity.computeVelocity(velocity.y, acceleration.y, drag.y, maxVelocity.y, elapsed) - velocity.y);
    		velocity.y += velocityDelta;
    		delta = velocity.y * elapsed;
    		velocity.y += velocityDelta;
    		y += delta;
    	}
    public static function updateTouchingFlags(object1:FlxObject, object2:FlxObject):Bool
    	{
    		function helper(object1:FlxObject, object2:FlxObject):Bool
    		{
    			final touchingX:Bool = updateTouchingFlagsXHelper(object1, object2);
    			final touchingY:Bool = updateTouchingFlagsYHelper(object1, object2);
    			return touchingX || touchingY;
    		}
    		return processCheckTilemap(object1, object2, helper, false);
    	}
    public static function updateTouchingFlagsX(object1:FlxObject, object2:FlxObject):Bool
    	{
    		return processCheckTilemap(object1, object2, updateTouchingFlagsXHelper, false);
    	}
    public static function updateTouchingFlagsY(object1:FlxObject, object2:FlxObject):Bool
    	{
    		return processCheckTilemap(object1, object2, updateTouchingFlagsYHelper, false);
    	}
}
