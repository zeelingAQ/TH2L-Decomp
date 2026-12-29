package flixel.path;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTypedPathfinderData {
    // ---- 字段（成员表实证，8 个）----
    public var getPathIndicesTo:Dynamic;
    public var getPathIndices:Dynamic;
    public var hasValidStartEnd:Dynamic;
    public var destroy:Dynamic;
    public var isExcluded:Dynamic;
    public var getX:Dynamic;
    public var getY:Dynamic;
    public var getTileCollisionsByIndex:Dynamic;

    public function destroy()
    	{
    		map = null;
    		distances = null;
    		moves = null;
    		excluded = null;
    	}
    public inline function getPathIndices():Null<Array<Int>>
    	{
    		return getPathIndicesTo(endIndex);
    	}
    public function getPathIndicesTo(index:Int):Null<Array<Int>>
    	{
    		if (index == startIndex)
    			return [startIndex, index];

    		if (moves[index] == -1)
    			return null;

    		var path = new Array<Int>();

    		// Start at the end, check `moves` iteratively to see the neighbor that reached here first
    		while(index != -1)
    		{
    			path.unshift(index);
    			index = moves[index];
    		}

    		if (path[0] != startIndex)
    			FlxG.log.error("getPathIndices ended up somewhere other than the start");

    		return path;
    	}
    inline function getTileCollisionsByIndex(tile:Int)
    	{
    		#if debug numChecks++; #end
    		return map.getTileData(tile).allowCollisions;
    	}
    inline function getX(tile:Int)
    	{
    		return map.getColumn(tile);
    	}
    inline function getY(tile:Int)
    	{
    		return map.getRow(tile);
    	}
    public function hasValidStartEnd()
    	{
    		return map.tileExists(startIndex)
    			&& map.tileExists(endIndex);
    	}
    inline function isExcluded(index:Int)
    	{
    		return excluded.contains(index);
    	}
    public function new (factory:FlxPathfinderDataFactory<Tilemap, Data>)
    	{
    		createData = factory;
    	}
}
