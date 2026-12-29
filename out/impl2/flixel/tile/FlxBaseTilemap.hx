package flixel.tile;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBaseTilemap {
    // ---- 字段（成员表实证，46 个）----
    public var updateTile:Dynamic;
    public var cacheGraphics:Dynamic;
    public var initTileObjects:Dynamic;
    public var updateMap:Dynamic;
    public var computeDimensions:Dynamic;
    public var getTileIndexByCoords:Dynamic;
    public var getTileCoordsByIndex:Dynamic;
    public var ray:Dynamic;
    public var rayStep:Dynamic;
    public var calcRayEntry:Dynamic;
    public var calcRayExit:Dynamic;
    public var overlapsWithCallback:Dynamic;
    public var setDirty:Dynamic;
    public var destroy:Dynamic;
    public var loadMapFromCSV:Dynamic;
    public var loadMapFromArray:Dynamic;
    public var loadMapFrom2DArray:Dynamic;
    public var loadMapFromGraphic:Dynamic;
    public var loadMapHelper:Dynamic;
    public var postGraphicLoad:Dynamic;
    public var applyAutoTile:Dynamic;
    public var applyCustomRemap:Dynamic;
    public var randomizeIndices:Dynamic;
    public var autoTile:Dynamic;
    public var autoTileFull:Dynamic;
    public var setCustomTileMappings:Dynamic;
    public var getTile:Dynamic;
    public var getTileByIndex:Dynamic;
    public var getTileCollisions:Dynamic;
    public var getTileInstances:Dynamic;
    public var setTile:Dynamic;
    public var setTileByIndex:Dynamic;
    public var setTileProperties:Dynamic;
    public var getData:Dynamic;
    public var findPath:Dynamic;
    public var findPathCustom:Dynamic;
    public var computePathDistance:Dynamic;
    public var computePathData:Dynamic;
    public var getDiagonalPathfinder:Dynamic;
    public var overlaps:Dynamic;
    public var tilemapOverlapsCallback:Dynamic;
    public var overlapsAt:Dynamic;
    public var tilemapOverlapsAtCallback:Dynamic;
    public var overlapsPoint:Dynamic;
    public var tileAtPointAllowsCollisions:Dynamic;
    public var getBounds:Dynamic;

    function applyAutoTile():Void
    	{
    		// Pre-process the map data if it's auto-tiled
    		if (auto != OFF)
    		{
    			var i:Int = 0;
    			while (i < totalTiles)
    			{
    				autoTile(i++);
    			}
    		}
    	}
    function applyCustomRemap():Void
    	{
    		var i:Int = 0;

    		if (customTileRemap != null)
    		{
    			while (i < totalTiles)
    			{
    				var oldIndex = _data[i];
    				var newIndex = oldIndex;
    				if (oldIndex < customTileRemap.length)
    				{
    					newIndex = customTileRemap[oldIndex];
    				}
    				_data[i] = newIndex;
    				i++;
    			}
    		}
    	}
    function autoTile(index:Int):Void
    	{
    		if (_data[index] == 0)
    		{
    			return;
    		}

    		if (auto == FULL)
    		{
    			autoTileFull(index);
    			return;
    		}

    		_data[index] = 0;

    		// UP
    		if ((index - widthInTiles < 0) || (_data[index - widthInTiles] > 0))
    		{
    			_data[index] += 1;
    		}
    		// RIGHT
    		if ((index % widthInTiles >= widthInTiles - 1) || (_data[index + 1] > 0))
    		{
    			_data[index] += 2;
    		}
    		// DOWN
    		if ((Std.int(index + widthInTiles) >= totalTiles) || (_data[index + widthInTiles] > 0))
    		{
    			_data[index] += 4;
    		}
    		// LEFT
    		if ((index % widthInTiles <= 0) || (_data[index - 1] > 0))
    		{
    			_data[index] += 8;
    		}

    		// The alternate algo checks for interior corners
    		if ((auto == ALT) && (_data[index] == 15))
    		{
    			// BOTTOM LEFT OPEN
    			if ((index % widthInTiles > 0) && (Std.int(index + widthInTiles) < totalTiles) && (_data[index + widthInTiles - 1] <= 0))
    			{
    				_data[index] = 1;
    			}
    			// TOP LEFT OPEN
    			if ((index % widthInTiles > 0) && (index - widthInTiles >= 0) && (_data[index - widthInTiles - 1] <= 0))
    			{
    				_data[index] = 2;
    			}
    			// TOP RIGHT OPEN
    			if ((index % widthInTiles < widthInTiles - 1) && (index - widthInTiles >= 0) && (_data[index - widthInTiles + 1] <= 0))
    			{
    				_data[index] = 4;
    			}
    			// BOTTOM RIGHT OPEN
    			if ((index % widthInTiles < widthInTiles - 1)
    				&& (Std.int(index + widthInTiles) < totalTiles)
    				&& (_data[index + widthInTiles + 1] <= 0))
    			{
    				_data[index] = 8;
    			}
    		}

    		_data[index] += 1;
    	}
    function autoTileFull(index:Int):Void
    	{
    		_data[index] = 0;

    		var wallUp:Bool = index - widthInTiles < 0;
    		var wallRight:Bool = index % widthInTiles >= widthInTiles - 1;
    		var wallDown:Bool = Std.int(index + widthInTiles) >= totalTiles;
    		var wallLeft:Bool = index % widthInTiles <= 0;

    		var up = wallUp || _data[index - widthInTiles] > 0;
    		var upRight = wallUp || wallRight || _data[index - widthInTiles + 1] > 0;
    		var right = wallRight || _data[index + 1] > 0;
    		var rightDown = wallRight || wallDown || _data[index + widthInTiles + 1] > 0;
    		var down = wallDown || _data[index + widthInTiles] > 0;
    		var downLeft = wallDown || wallLeft || _data[index + widthInTiles - 1] > 0;
    		var left = wallLeft || _data[index - 1] > 0;
    		var leftUp = wallLeft || wallUp || _data[index - widthInTiles - 1] > 0;

    		if (up)
    			_data[index] += 1;
    		if (upRight && up && right)
    			_data[index] += 2;
    		if (right)
    			_data[index] += 4;
    		if (rightDown && right && down)
    			_data[index] += 8;
    		if (down)
    			_data[index] += 16;
    		if (downLeft && down && left)
    			_data[index] += 32;
    		if (left)
    			_data[index] += 64;
    		if (leftUp && left && up)
    			_data[index] += 128;

    		_data[index] -= offsetAutoTile[_data[index]] - 1;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.tile.FlxBaseTilemap.boot");
    }
    function cacheGraphics(tileWidth:Int, tileHeight:Int, tileGraphic:FlxTilemapGraphicAsset):Void
    	{
    		throw "cacheGraphics must be implemented";
    	}
    public function calcRayEntry(start, end, ?result)
    	{
    		var bounds = getBounds(FlxRect.weak());
    		// subtract 1 from size otherwise `getTileIndexByCoords` will have weird edge cases (literally)
    		bounds.width--;
    		bounds.height--;

    		return FlxCollision.calcRectEntry(bounds, start, end, result);
    	}
    public inline function calcRayExit(start, end, ?result)
    	{
    		return calcRayEntry(end, start, result);
    	}
    function computeDimensions():Void
    	{
    		throw "computeDimensions must be implemented";
    	}
    public function computePathData(startIndex:Int, endIndex:Int, diagonalPolicy:FlxTilemapDiagonalPolicy = WIDE, stopOnEnd:Bool = true):FlxPathfinderData
    	{
    		return getDiagonalPathfinder(diagonalPolicy).computePathData(cast this, startIndex, endIndex, stopOnEnd);
    	}
    public function computePathDistance(startIndex:Int, endIndex:Int, diagonalPolicy:FlxTilemapDiagonalPolicy = WIDE, stopOnEnd:Bool = true):Array<Int>
    	{
    		var data = computePathData(startIndex, endIndex, diagonalPolicy, stopOnEnd);
    		if (data != null)
    			return data.distances;

    		return null;
    	}
    override function destroy():Void
    	{
    		_data = null;
    		super.destroy();
    	}
    public inline function findPath(start:FlxPoint, end:FlxPoint, simplify:FlxPathSimplifier = LINE,
    			diagonalPolicy:FlxTilemapDiagonalPolicy = WIDE):Array<FlxPoint>
    	{
    		return getDiagonalPathfinder(diagonalPolicy).findPath(cast this, start, end, simplify);
    	}
    public inline function findPathCustom(pathfinder:FlxPathfinder, start:FlxPoint, end:FlxPoint,
    		simplify:FlxPathSimplifier = LINE):Array<FlxPoint>
    	{
    		return pathfinder.findPath(cast this, start, end, simplify);
    	}
    public function getBounds(?bounds:FlxRect):FlxRect
    	{
    		if (bounds == null)
    			bounds = FlxRect.get();

    		return bounds.set(x, y, width, height);
    	}
    public function getData(simple:Bool = false):Array<Int>
    	{
    		if (!simple)
    			return _data;

    		return
    		[
    			for (i in 0..._data.length)
    				(getTileData(i).solid ? 1 : 0)
    		];
    	}
    inline function getDiagonalPathfinder(diagonalPolicy:FlxTilemapDiagonalPolicy):FlxPathfinder
    	{
    		diagonalPathfinder.diagonalPolicy = diagonalPolicy;
    		return diagonalPathfinder;
    	}
    public function getTile(column:Int, row:Int):Int
    	{
    		return getTileIndex(column, row);
    	}
    public function getTileByIndex(mapIndex:Int):Int
    	{
    		return getTileIndex(mapIndex);
    	}
    public function getTileCollisions(mapIndex:Int):FlxDirectionFlags
    	{
    		return getTileData(mapIndex).allowCollisions;
    	}
    public function getTileCoordsByIndex(mapIndex:Int, midpoint = true):FlxPoint
    	{
    		return getTilePos(mapIndex, midpoint);
    	}
    public function getTileIndexByCoords(worldPos:FlxPoint):Int
    	{
    		return getMapIndex(worldPos);
    	}
    public inline function getTileInstances(tileIndex:Int):Array<Int>
    	{
    		// for backwards compat, return `null` if none are found
    		final result = getAllMapIndices(tileIndex);
    		return result.length == 0 ? null : result;
    	}
    function initTileObjects():Void
    	{
    		throw "initTileObjects must be implemented";
    	}
    public function loadMapFrom2DArray(mapData:Array<Array<Int>>, tileGraphic:FlxTilemapGraphicAsset, tileWidth = 0, tileHeight = 0,
    			?autoTile:FlxTilemapAutoTiling, startingIndex = 0, drawIndex = 1, collideIndex = 1)
    	{
    		widthInTiles = mapData[0].length;
    		heightInTiles = mapData.length;
    		_data = FlxArrayUtil.flatten2DArray(mapData);

    		loadMapHelper(tileGraphic, tileWidth, tileHeight, autoTile, startingIndex, drawIndex, collideIndex);
    		return this;
    	}
    public function loadMapFromArray(mapData:Array<Int>, widthInTiles:Int, heightInTiles:Int, tileGraphic:FlxTilemapGraphicAsset, tileWidth = 0, tileHeight = 0,
    			?autoTile:FlxTilemapAutoTiling, startingIndex = 0, drawIndex = 1, collideIndex = 1)
    	{
    		this.widthInTiles = widthInTiles;
    		this.heightInTiles = heightInTiles;
    		_data = mapData.copy(); // make a copy to make sure we don't mess with the original array, which might be used for something!

    		loadMapHelper(tileGraphic, tileWidth, tileHeight, autoTile, startingIndex, drawIndex, collideIndex);
    		return this;
    	}
    public function loadMapFromCSV(mapData:String, tileGraphic:FlxTilemapGraphicAsset, tileWidth = 0, tileHeight = 0, ?autoTile:FlxTilemapAutoTiling,
    			startingIndex = 0, drawIndex = 1, collideIndex = 1)
    	{
    		// path to map data file?
    		if (FlxG.assets.exists(mapData))
    		{
    			mapData = FlxG.assets.getTextUnsafe(mapData);
    		}

    		// Figure out the map dimensions based on the data string
    		_data = new Array<Int>();
    		var columns:Array<String>;

    		var regex:EReg = new EReg("[ \t]*((\r\n)|\r|\n)[ \t]*", "g");
    		var lines:Array<String> = regex.split(mapData);
    		var rows:Array<String> = lines.filter(function(line) return line != "");

    		heightInTiles = rows.length;
    		widthInTiles = 0;

    		var row:Int = 0;
    		while (row < heightInTiles)
    		{
    			var rowString = rows[row];
    			if (rowString.endsWith(","))
    				rowString = rowString.substr(0, rowString.length - 1);
    			columns = rowString.split(",");

    			if (columns.length == 0)
    			{
    				heightInTiles--;
    				continue;
    			}
    			if (widthInTiles == 0)
    			{
    				widthInTiles = columns.length;
    			}

    			var column = 0;
    			while (column < widthInTiles)
    			{
    				// the current tile to be added:
    				var columnString = columns[column];
    				var curTile = Std.parseInt(columnString);

    				if (curTile == null)
    					throw 'String in row $row, column $column is not a valid integer: "$columnString"';

    				_data.push(curTile);
    				column++;
    			}

    			row++;
    		}

    		loadMapHelper(tileGraphic, tileWidth, tileHeight, autoTile, startingIndex, drawIndex, collideIndex);
    		return this;
    	}
    public function loadMapFromGraphic():Dynamic {
        throw new haxe.Exception("TODO flixel.tile.FlxBaseTilemap.loadMapFromGraphic");
    }
    function loadMapHelper(tileGraphic:FlxTilemapGraphicAsset, tileWidth = 0, tileHeight = 0, ?autoTile:FlxTilemapAutoTiling,
    			startingIndex = 0, drawIndex = 1, collideIndex = 1)
    	{
    		// anything < 0 should be treated as 0 for compatibility with certain map formats (ogmo)
    		for (i in 0..._data.length)
    		{
    			if (_data[i] < 0)
    				_data[i] = 0;
    		}

    		totalTiles = _data.length;
    		auto = (autoTile == null) ? OFF : autoTile;
    		_startingIndex = (startingIndex <= 0) ? 0 : startingIndex;

    		if (auto != OFF)
    		{
    			_startingIndex = 1;
    			drawIndex = 1;
    			collideIndex = 1;
    		}

    		_drawIndex = drawIndex;
    		_collideIndex = collideIndex;

    		applyAutoTile();
    		applyCustomRemap();
    		randomizeIndices();
    		cacheGraphics(tileWidth, tileHeight, tileGraphic);
    		postGraphicLoad();
    	}
    function new()
    	{
    		super();

    		flixelType = TILEMAP;
    		immovable = true;
    		moves = false;
    	}
    override function overlaps(objectOrGroup:FlxBasic, inScreenSpace = false, ?camera:FlxCamera):Bool
    	{
    		final group = FlxTypedGroup.resolveGroup(objectOrGroup);
    		if (group != null) // if it is a group
    			return group.any(tilemapOverlapsCallback.bind(_, 0, 0, inScreenSpace, camera));

    		return tilemapOverlapsCallback(objectOrGroup);
    	}
    override function overlapsAt(x:Float, y:Float, objectOrGroup:FlxBasic, inScreenSpace:Bool = false, ?camera:FlxCamera):Bool
    	{
    		final group = FlxTypedGroup.resolveGroup(objectOrGroup);
    		if (group != null) // if it is a group
    			return group.any(tilemapOverlapsAtCallback.bind(_, x, y, inScreenSpace, camera));

    		return tilemapOverlapsAtCallback(objectOrGroup, x, y, inScreenSpace, camera);
    	}
    override function overlapsPoint(worldPoint:FlxPoint, inScreenSpace = false, ?camera:FlxCamera):Bool
    	{
    		if (inScreenSpace)
    		{
    			if (camera == null)
    				camera = getDefaultCamera();

    			worldPoint.subtract(camera.scroll);
    			worldPoint.putWeak();
    		}

    		return tileAtPointAllowsCollisions(worldPoint);
    	}
    public function overlapsWithCallback(object:FlxObject, ?callback:(FlxObject, FlxObject)->Bool, flipCallbackParams = false, ?position:FlxPoint):Bool
    	{
    		return objectOverlapsTiles(object, (t, o)->{ return flipCallbackParams ? callback(o, t) : callback(t, o); }, position);
    	}
    function postGraphicLoad()
    	{
    		initTileObjects();
    		computeDimensions();
    		updateMap();
    	}
    function randomizeIndices():Void
    	{
    		var i:Int = 0;

    		if (_randomIndices != null)
    		{
    			var randLambda:Void->Float = _randomLambda != null ? _randomLambda : function()
    			{
    				return FlxG.random.float();
    			};

    			while (i < totalTiles)
    			{
    				var oldIndex = _data[i];
    				var j = 0;
    				var newIndex = oldIndex;
    				for (rand in _randomIndices)
    				{
    					if (oldIndex == rand)
    					{
    						var k:Int = Std.int(randLambda() * _randomChoices[j].length);
    						newIndex = _randomChoices[j][k];
    					}
    					j++;
    				}
    				_data[i] = newIndex;
    				i++;
    			}
    		}
    	}
    public function ray(start:FlxPoint, end:FlxPoint, ?result:FlxPoint):Bool
    	{
    		return switch rayAdvanced(start, end, false)
    		{
    			case END:
    				return true;

    			case STOPPED(index, x, y, entry):
    				if (result != null)
    					result.set(x, y);

    				return false;
    		}
    	}
    public function rayStep(start:FlxPoint, end:FlxPoint, ?result:FlxPoint, resolution:Float = 1):Bool
    	{
    		throw "rayStep must be implemented?";
    	}
    public function setCustomTileMappings(mappings:Array<Int>, ?randomIndices:Array<Int>, ?randomChoices:Array<Array<Int>>, ?randomLambda:Void->Float):Void
    	{
    		customTileRemap = mappings;
    		_randomIndices = randomIndices;
    		_randomChoices = randomChoices;
    		_randomLambda = randomLambda;

    		// make sure users provide all that data required if they wish to randomize tile mappings.
    		if (_randomIndices != null && (_randomChoices == null || _randomChoices.length == 0))
    		{
    			throw "You must provide valid 'randomChoices' if you wish to randomize tilemap indices, please read documentation of 'setCustomTileMappings' function.";
    		}
    	}
    public function setDirty(dirty:Bool = true):Void
    	{
    		throw "setDirty must be implemented";
    	}
    public function setTile(column:Int, row:Int, tileIndex:Int, redraw = true):Bool
    	{
    		return setTileIndex(getMapIndex(column, row), tileIndex, redraw);
    	}
    public function setTileByIndex(mapIndex:Int, tileIndex:Int, redraw = true):Bool
    	{
    		return setTileIndex(mapIndex, tileIndex, redraw);
    	}
    public function setTileProperties(tile:Int, allowCollisions = ANY, ?callback:FlxObject->FlxObject->Void, ?callbackFilter:Class<FlxObject>, range = 1):Void
    	{
    		if (range <= 0)
    		{
    			range = 1;
    		}

    		final maxIndex = _tileObjects.length;
    		final end = tile + range;
    		if (maxIndex == 0)
    		{
    			final rangeDisplay = range == 1 ? 'tile $tile' : 'tiles $tile-${end-1}';
    			FlxG.log.error('Cannot setTileProperties of $rangeDisplay when tilemap does not contain any tiles.'
    				+ ' This may be due to an invalid graphic.');
    			return;
    		}

    		if (end > maxIndex)
    		{
    			final rangeDisplay = range == 1 ? 'tile $tile' : 'tiles $tile-${end-1}';
    			FlxG.log.error('Cannot setTileProperties of $rangeDisplay when there are only $end tiles.');
    			return;
    		}

    		for (i in tile...end)
    		{
    			var tileData = _tileObjects[i];
    			tileData.allowCollisions = allowCollisions;
    			(cast tileData).callbackFunction = callback;
    			(cast tileData).filter = callbackFilter;
    		}
    	}
    function tileAtPointAllowsCollisions(point:FlxPoint):Bool
    	{
    		final mapIndex = getMapIndex(point);
    		return tileExists(mapIndex) && getTileData(mapIndex).solid;
    	}
    inline function tilemapOverlapsAtCallback(objectOrGroup:FlxBasic, x:Float, y:Float, inScreenSpace:Bool, camera:FlxCamera):Bool
    	{
    		if (objectOrGroup.flixelType == OBJECT || objectOrGroup.flixelType == TILEMAP)
    		{
    			return objectOverlapsTiles(cast objectOrGroup, null, _point.set(x, y));
    		}
    		else
    		{
    			return overlapsAt(x, y, objectOrGroup, inScreenSpace, camera);
    		}
    	}
    inline function tilemapOverlapsCallback(objectOrGroup:FlxBasic, x = 0.0, y = 0.0, inScreenSpace = false, ?camera:FlxCamera):Bool
    	{
    		if (objectOrGroup.flixelType == OBJECT || objectOrGroup.flixelType == TILEMAP)
    		{
    			return objectOverlapsTiles(cast objectOrGroup);
    		}
    		else
    		{
    			return overlaps(objectOrGroup, inScreenSpace, camera);
    		}
    	}
    function updateMap():Void
    	{
    		throw "updateMap must be implemented";
    	}
    function updateTile(index:Int):Void
    	{
    		throw "updateTile must be implemented";
    	}
}
