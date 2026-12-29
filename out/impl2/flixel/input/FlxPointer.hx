package flixel.input;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxPointer {
    // ---- 字段（成员表实证，8 个）----
    public var getWorldPosition:Dynamic;
    public var getScreenPosition:Dynamic;
    public var getPositionInCameraView:Dynamic;
    public var getPosition:Dynamic;
    public var overlaps:Dynamic;
    public var setGlobalScreenPositionUnsafe:Dynamic;
    public var toString:Dynamic;
    public var updatePositions:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.input.FlxPointer.boot");
    }
    public function getPosition(?result:FlxPoint):FlxPoint
    	{
    		if (result == null)
    			return FlxPoint.get(x, y);

    		return result.set(x, y);
    	}
    public function getPositionInCameraView(?camera:FlxCamera, ?result:FlxPoint):FlxPoint
    	{
    		if (camera == null)
    			camera = FlxG.camera;

    		if (result == null)
    			result = FlxPoint.get();

    		result.x = (gameX - camera.x) / camera.zoom + camera.viewMarginX;
    		result.y = (gameY - camera.y) / camera.zoom + camera.viewMarginY;

    		return result;
    	}
    public function getScreenPosition(?camera:FlxCamera, ?result:FlxPoint):FlxPoint
    	{
    		if (camera == null)
    			camera = FlxG.camera;

    		if (result == null)
    			result = FlxPoint.get();

    		result.x = (gameX - camera.x + 0.5 * camera.width * (camera.zoom - camera.initialZoom)) / camera.zoom;
    		result.y = (gameY - camera.y + 0.5 * camera.height * (camera.zoom - camera.initialZoom)) / camera.zoom;

    		return result;
    	}
    public function getWorldPosition(?camera:FlxCamera, ?result:FlxPoint):FlxPoint
    	{
    		if (camera == null)
    			camera = FlxG.camera;

    		final p = getViewPosition(camera, FlxPoint.weak());
    		return camera.viewToWorldPosition(p, 1, 1, result);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.input.FlxPointer.new");
    }
    public function overlaps(objectOrGroup:FlxBasic, ?camera:FlxCamera):Bool
    	{
    		// check group
    		final group = FlxTypedGroup.resolveGroup(objectOrGroup);
    		if (group != null)
    		{
    			for (basic in group.members)
    			{
    				if (basic != null && overlaps(basic, camera))
    				{
    					return true;
    				}
    			}
    			return false;
    		}
    		// check object
    		getWorldPosition(camera, _cachedPoint);
    		final object = cast (objectOrGroup, FlxObject);
    		return object.overlapsPoint(_cachedPoint, true, camera);
    	}
    public inline function setGlobalScreenPositionUnsafe(newX:Float, newY:Float):Void
    	{
    		setRawPositionUnsafe(newX, newY);
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([LabelValuePair.weak("x", x), LabelValuePair.weak("y", y)]);
    	}
    function updatePositions():Void
    	{
    		getGamePosition(_cachedPoint);
    		gameX = Std.int(_cachedPoint.x);
    		gameY = Std.int(_cachedPoint.y);

    		getViewPosition(FlxG.camera, _cachedPoint);
    		viewX = Std.int(_cachedPoint.x);
    		viewY = Std.int(_cachedPoint.y);

    		getWorldPosition(FlxG.camera, _cachedPoint);
    		x = Std.int(_cachedPoint.x);
    		y = Std.int(_cachedPoint.y);
    	}
}
