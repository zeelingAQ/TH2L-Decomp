package flixel.path;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxDiagonalPathfinder {
    // ---- 字段（成员表实证，4 个）----
    public var getNeighbors:Dynamic;
    public var getInBoundDirections:Dynamic;
    public var canGo:Dynamic;
    public var getDistance:Dynamic;

    function canGo(data:FlxPathfinderData, to:Int, dir:FlxDirectionFlags = ANY)
    	{
    		//Todo: check direction flags individually
    		return data.getTileCollisionsByIndex(to) == NONE;
    	}
    function getDistance(data:Data, from:Int, to:Int):Int
    	{
    		throw "FlxTilemapPathPolicy.getDistance should not be called, It must be overriden in derived classes";
    	}
    function getInBoundDirections(data:FlxPathfinderData, from:Int)
    	{
    		var x = data.getX(from);
    		var y = data.getY(from);
    		return FlxDirectionFlags.fromBools
    		(
    			x > 0,
    			x < data.map.widthInTiles - 1,
    			y > 0,
    			y < data.map.heightInTiles - 1
    		);
    	}
    function getNeighbors(data:Data, from:Int):Array<Int>
    	{
    		throw "FlxTilemapPathPolicy.getNeighbors should not be called, It must be overriden in derived classes";
    	}
    public function new (factory:FlxPathfinderDataFactory<Tilemap, Data>)
    	{
    		createData = factory;
    	}
}
