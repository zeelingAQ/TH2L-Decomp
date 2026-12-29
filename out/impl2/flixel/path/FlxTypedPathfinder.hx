package flixel.path;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTypedPathfinder {
    // ---- 字段（成员表实证，16 个）----
    public var findPath:Dynamic;
    public var findPathIndices:Dynamic;
    public var findPathIndicesHelper:Dynamic;
    public var getPathPointsFromIndices:Dynamic;
    public var simplifyPath:Dynamic;
    public var simplifyLine:Dynamic;
    public var simplifyRay:Dynamic;
    public var simplifyRayBox:Dynamic;
    public var simplifyRayStep:Dynamic;
    public var computePathData:Dynamic;
    public var compute:Dynamic;
    public var getNeighbors:Dynamic;
    public var getDistance:Dynamic;
    public var isComplete:Dynamic;
    public var isTileSolved:Dynamic;
    public var hasValidInitialData:Dynamic;

    function compute(data:Data, stopOnEnd:Bool = true):Data
    	{
    		if (!hasValidInitialData(data))
    			return null;

    		var current = [data.startIndex];
    		while (current.length > 0)
    		{
    			var neighbors = new Array<Int>();

    			// check all the current tiles for new paths
    			for (currentIndex in current)
    			{
    				// Get all traversible neighbors
    				var cellNeighbors = getNeighbors(data, currentIndex);

    				// Compare the distance travelled to get there compared to previous paths
    				var distanceSoFar = data.distances[currentIndex];
    				for (neighbor in cellNeighbors)
    				{
    					var oldDistance = data.distances[neighbor];
    					if (oldDistance != -1 && distanceSoFar >= oldDistance)
    					{
    						// Don't even calculate the new distance
    						continue;
    					}

    					// Replace previous paths if this is shorter
    					var distance = distanceSoFar + getDistance(data, currentIndex, neighbor);
    					if (oldDistance == -1 || distance < oldDistance)
    					{
    						data.distances[neighbor] = distance;
    						// mark moves with the tile we came from
    						data.moves[neighbor] = currentIndex;
    						neighbors.push(neighbor);
    					}
    				}
    			}

    			// exclude to prevent further redundant checks
    			for (neighbor in neighbors)
    			{
    				if (isTileSolved(data, neighbor))
    					data.excluded.push(neighbor);
    			}

    			// check if we're done
    			data.foundEnd = isComplete(data);
    			if (stopOnEnd && data.foundEnd)
    				break;

    			// do this again with all the new neighbors
    			current = neighbors;
    		}

    		return data;
    	}
    public inline function computePathData(map:Tilemap, startIndex:Int, endIndex:Int, stopOnEnd:Bool = true):Data
    	{
    		return compute(createData(map, startIndex, endIndex), stopOnEnd);
    	}
    public function findPath(map:Tilemap, start:FlxPoint, end:FlxPoint, simplify:FlxPathSimplifier = LINE):Null<Array<FlxPoint>>
    	{
    		// Figure out what tile we are starting and ending on.
    		final startIndex = map.getMapIndex(start);
    		final endIndex = map.getMapIndex(end);

    		var data = createData(map, startIndex, endIndex);
    		var indices = findPathIndicesHelper(data);
    		if (indices == null)
    			return null;

    		var path = getPathPointsFromIndices(data, indices);

    		// Reset the start and end points to be exact
    		path[0].copyFrom(start);
    		path[path.length - 1].copyFrom(end);

    		// Some simple path cleanup options
    		path = simplifyPath(data, path, simplify);

    		data.destroy();

    		return path;
    	}
    public inline function findPathIndices(map:Tilemap, startIndex:Int, endIndex:Int)
    	{
    		final data = createData(map, startIndex, endIndex);
    		final indices = findPathIndicesHelper(data);
    		data.destroy();
    		return indices;
    	}
    function findPathIndicesHelper(data:Data)
    	{
    		// Figure out how far each of the tiles is from the starting tile
    		compute(data);
    		if (!data.foundEnd)
    			return null;

    		// Then backtrack on the shortest path.
    		return data.getPathIndices();
    	}
    function getDistance(data:Data, from:Int, to:Int):Int
    	{
    		throw "FlxTilemapPathPolicy.getDistance should not be called, It must be overriden in derived classes";
    	}
    function getNeighbors(data:Data, from:Int):Array<Int>
    	{
    		throw "FlxTilemapPathPolicy.getNeighbors should not be called, It must be overriden in derived classes";
    	}
    function getPathPointsFromIndices(data:Data, indices:Array<Int>)
    	{
    		// convert indices to world coordinates
    		return indices.map((i)->data.map.getTilePos(i, true));
    	}
    function hasValidInitialData(data:Data):Bool
    	{
    		return data.hasValidStartEnd()
    			&& data.getTileCollisionsByIndex(data.startIndex) == NONE
    			&& data.getTileCollisionsByIndex(data.endIndex) == NONE;
    	}
    function isComplete(data:Data):Bool
    	{
    		return data.moves[data.endIndex] != -1;
    	}
    function isTileSolved(data:Data, tile:Int):Bool
    	{
    		return true;
    	}
    public function new (factory:FlxPathfinderDataFactory<Tilemap, Data>)
    	{
    		createData = factory;
    	}
    function simplifyLine(data:Data, points:Array<FlxPoint>):Void
    	{
    		// Loop backwards so we can remove indices
    		var i = points.length - 1; // Skip last
    		while (i-- > 1) // Skip first, too
    		{
    			var node = points[i];
    			var next = points[i + 1];
    			var last = points[i - 1];
    			var deltaLast = (node.x - last.x) / (node.y - last.y);
    			var deltaNext = (node.x - next.x) / (node.y - next.y);

    			if ((last.x == next.x) || (last.y == next.y) || (deltaLast == deltaNext))
    				points.remove(node);
    		}
    	}
    function simplifyPath(data:Data, points:Array<FlxPoint>, simplify:FlxPathSimplifier):Array<FlxPoint>
    	{
    		switch(simplify)
    		{
    			case NONE: points;
    			case LINE: simplifyLine(data, points);
    			case RAY: simplifyRay(data, points);
    			case RAY_STEP(resolution): simplifyRayStep(data, points, resolution);
    			case RAY_BOX(width, height): simplifyRayBox(data, points, width, height);
    			case CUSTOM(method): points = method(cast data, points);
    		}
    		return points;
    	}
    function simplifyRay(data:Data, points:Array<FlxPoint>):Void
    	{
    		// A point used to calculate rays
    		var tempPoint = FlxPoint.get();

    		var i = 1; // Skip first
    		while (i < points.length - 1) // Skip last, too
    		{
    			// If a ray can be drawn from the 2 adjacent points without hitting a wall
    			if (data.map.ray(points[i - 1], points[i + 1], tempPoint))
    			{
    				// Remove the point inbetween
    				points.remove(points[i]);
    			}
    			else
    				i++;
    		}

    		// Put our temp point back in the pool for reuse 
    		tempPoint.put();
    	}
    function simplifyRayBox(data:Data, points:Array<FlxPoint>, width:Float, height:Float):Void
    	{
    		// subtract from each side or else it's practically unuable in tight squeezes
    		width -= 1;
    		height -= 1;

    		// A point used to calculate rays
    		var p1 = FlxPoint.get();
    		var p2 = FlxPoint.get();

    		var i = 1; // Skip first
    		while (i < points.length - 1) // Skip last, too
    		{
    			p1.copyFrom(points[i - 1]).subtract(width / 2, height / 2);
    			p2.copyFrom(points[i + 1]).subtract(width / 2, height / 2);
    			// If a ray can be drawn from the 2 adjacent points without hitting a wall
    			if (data.map.ray(p1, p2)                               // top left
    			&&  data.map.ray(p1.add(width, 0), p2.add(width, 0))   // top right
    			&&  data.map.ray(p1.add(0, height), p2.add(0, height)) // bottom right
    			&&  data.map.ray(p1.add(-width, 0), p2.add(-width, 0)))// bottom left
    			{
    				// Remove the point inbetween
    				points.remove(points[i]);
    			}
    			else
    				i++;
    		}

    		// Put our temp point back in the pool for reuse 
    		p1.put();
    		p2.put();
    	}
    function simplifyRayStep(data:Data, points:Array<FlxPoint>, resolution:Float):Void
    	{
    		// A point used to calculate rays
    		var tempPoint = FlxPoint.get();

    		var i = 1; // Skip first
    		while (i < points.length - 1) // Skip last, too
    		{
    			// If a ray can be drawn from the 2 adjacent points without hitting a wall
    			if (data.map.rayStep(points[i - 1], points[i + 1], tempPoint, resolution))
    			{
    				// Remove the point inbetween
    				points.remove(points[i]);
    			}
    			else
    				i++;
    		}

    		// Put our temp point back in the pool for reuse 
    		tempPoint.put();
    	}
}
