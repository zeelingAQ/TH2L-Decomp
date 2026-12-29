package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TileContainer {

    public function addTile(tile:Tile):Tile
    	{
    		if (tile == null) return null;

    		if (tile.parent == this)
    		{
    			__tiles.remove(tile);
    			__length--;
    		}

    		__tiles[numTiles] = tile;
    		tile.parent = this;
    		__length++;

    		__setRenderDirty();

    		return tile;
    	}
    public function addTileAt(tile:Tile, index:Int):Tile
    	{
    		if (tile == null) return null;

    		if (tile.parent == this)
    		{
    			__tiles.remove(tile);
    			__length--;
    		}

    		__tiles.insert(index, tile);
    		tile.parent = this;
    		__length++;

    		__setRenderDirty();

    		return tile;
    	}
    public function addTiles(tiles:Array<Tile>):Array<Tile>
    	{
    		for (tile in tiles)
    		{
    			addTile(tile);
    		}

    		return tiles;
    	}
    public override function clone():TileContainer
    	{
    		var group = new TileContainer();
    		for (tile in __tiles)
    		{
    			group.addTile(tile.clone());
    		}
    		return group;
    	}
    public function contains(tile:Tile):Bool
    	{
    		return (__tiles.indexOf(tile) > -1);
    	}
    public override function getBounds(targetCoordinateSpace:Tile):Rectangle
    	{
    		var result = new Rectangle();
    		var rect:Rectangle = null;

    		for (tile in __tiles)
    		{
    			// TODO: Generate less Rectangle objects? Could be done with __getBounds but need a initial rectangle and the stack of transformations
    			rect = tile.getBounds(targetCoordinateSpace);

    			#if flash
    			result = result.union(rect);
    			#else
    			result.__expand(rect.x, rect.y, rect.width, rect.height);
    			#end
    		}

    		return result;
    	}
    public function getTileAt(index:Int):Tile
    	{
    		if (index >= 0 && index < numTiles)
    		{
    			return __tiles[index];
    		}

    		return null;
    	}
    public function getTileIndex(tile:Tile):Int
    	{
    		for (i in 0...__tiles.length)
    		{
    			if (__tiles[i] == tile) return i;
    		}

    		return -1;
    	}
    override function get_height():Float
    	{
    		var result:Rectangle = #if flash __tempRectangle #else Rectangle.__pool.get() #end;
    		var rect:Rectangle = null;

    		for (tile in __tiles)
    		{
    			// TODO: Generate less Rectangle objects? Could be done with __getBounds but need a initial rectangle and the stack of transformations
    			rect = tile.getBounds(this);

    			#if flash
    			result = result.union(rect);
    			#else
    			result.__expand(rect.x, rect.y, rect.width, rect.height);
    			#end
    		}

    		__getBounds(result, matrix);

    		var h = result.height;
    		#if !flash
    		Rectangle.__pool.release(result);
    		#end

    		return h;
    	}
    public function get_numTiles():Dynamic {
        throw new haxe.Exception("TODO openfl.display.TileContainer.get_numTiles");
    }
    override function get_width():Float
    	{
    		var result:Rectangle = #if flash __tempRectangle #else Rectangle.__pool.get() #end;
    		var rect:Rectangle = null;

    		for (tile in __tiles)
    		{
    			// TODO: Generate less Rectangle objects? Could be done with __getBounds but need a initial rectangle and the stack of transformations
    			rect = tile.getBounds(this);

    			#if flash
    			result = result.union(rect);
    			#else
    			result.__expand(rect.x, rect.y, rect.width, rect.height);
    			#end
    		}

    		__getBounds(result, matrix);

    		var w = result.width;
    		#if !flash
    		Rectangle.__pool.release(result);
    		#end

    		return w;
    	}
    public function new(x:Float = 0, y:Float = 0, scaleX:Float = 1, scaleY:Float = 1, rotation:Float = 0, originX:Float = 0, originY:Float = 0)
    	{
    		super(-1, x, y, scaleX, scaleY, rotation, originX, originY);

    		__tiles = new Array();
    		__length = 0;
    	}
    public function removeTile(tile:Tile):Tile
    	{
    		if (tile != null && tile.parent == this)
    		{
    			tile.parent = null;
    			__tiles.remove(tile);
    			__length--;
    			__setRenderDirty();
    		}

    		return tile;
    	}
    public function removeTileAt(index:Int):Tile
    	{
    		if (index >= 0 && index < numTiles)
    		{
    			return removeTile(__tiles[index]);
    		}

    		return null;
    	}
    public function removeTiles(beginIndex:Int = 0, endIndex:Int = 0x7fffffff):Void
    	{
    		if (beginIndex < 0) beginIndex = 0;
    		if (endIndex > __tiles.length - 1) endIndex = __tiles.length - 1;

    		var removed = __tiles.splice(beginIndex, endIndex - beginIndex + 1);
    		for (tile in removed)
    		{
    			tile.parent = null;
    		}
    		__length = __tiles.length;

    		__setRenderDirty();
    	}
    public function setTileIndex(tile:Tile, index:Int):Void
    	{
    		if (index >= 0 && index <= numTiles && tile.parent == this)
    		{
    			__tiles.remove(tile);
    			__tiles.insert(index, tile);
    			__setRenderDirty();
    		}
    	}
    override function set_height(value:Float):Float
    	{
    		var result:Rectangle = #if flash __tempRectangle #else Rectangle.__pool.get() #end;
    		var rect:Rectangle = null;

    		for (tile in __tiles)
    		{
    			// TODO: Generate less Rectangle objects? Could be done with __getBounds but need a initial rectangle and the stack of transformations
    			rect = tile.getBounds(this);

    			#if flash
    			result = result.union(rect);
    			#else
    			result.__expand(rect.x, rect.y, rect.width, rect.height);
    			#end
    		}

    		if (result.height != 0)
    		{
    			scaleY = value / result.height;
    		}

    		#if !flash
    		Rectangle.__pool.release(result);
    		#end

    		return value;
    	}
    override function set_width(value:Float):Float
    	{
    		var result:Rectangle = #if flash __tempRectangle #else Rectangle.__pool.get() #end;
    		var rect:Rectangle = null;

    		for (tile in __tiles)
    		{
    			// TODO: Generate less Rectangle objects? Could be done with __getBounds but need a initial rectangle and the stack of transformations
    			rect = tile.getBounds(this);

    			#if flash
    			result = result.union(rect);
    			#else
    			result.__expand(rect.x, rect.y, rect.width, rect.height);
    			#end
    		}

    		if (result.width != 0)
    		{
    			scaleX = value / result.width;
    		}

    		#if !flash
    		Rectangle.__pool.release(result);
    		#end

    		return value;
    	}
    public function sortTiles():Dynamic {
        throw new haxe.Exception("TODO openfl.display.TileContainer.sortTiles");
    }
    public function swapTiles(tile1:Tile, tile2:Tile):Void
    	{
    		if (tile1.parent == this && tile2.parent == this)
    		{
    			var index1 = __tiles.indexOf(tile1);
    			var index2 = __tiles.indexOf(tile2);

    			__tiles[index1] = tile2;
    			__tiles[index2] = tile1;

    			__setRenderDirty();
    		}
    	}
    public function swapTilesAt(index1:Int, index2:Int):Void
    	{
    		var swap = __tiles[index1];
    		__tiles[index1] = __tiles[index2];
    		__tiles[index2] = swap;
    		swap = null;

    		__setRenderDirty();
    	}
}
