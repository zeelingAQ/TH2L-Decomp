package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tilemap {

    public function __enterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.__enterFrame");
    }
    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.__getBounds");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.__hitTest");
    }
    public function __renderFlash():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.__renderFlash");
    }
    public function addTile(tile:Tile):Tile
    	{
    		return __group.addTile(tile);
    	}
    public function addTileAt(tile:Tile, index:Int):Tile
    	{
    		return __group.addTileAt(tile, index);
    	}
    public function addTiles(tiles:Array<Tile>):Array<Tile>
    	{
    		return __group.addTiles(tiles);
    	}
    public function contains(tile:Tile):Bool
    	{
    		return __group.contains(tile);
    	}
    public function getTileAt(index:Int):Tile
    	{
    		return __group.getTileAt(index);
    	}
    public function getTileIndex(tile:Tile):Int
    	{
    		return __group.getTileIndex(tile);
    	}
    public function getTiles():TileContainer
    	{
    		return __group.clone();
    	}
    public function get_height():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.get_height");
    }
    public function get_numTiles():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.get_numTiles");
    }
    public function get_tileset():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.get_tileset");
    }
    public function get_width():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.get_width");
    }
    public function new(width:Int, height:Int, tileset:Tileset = null, smoothing:Bool = true)
    	{
    		super();

    		#if !flash
    		__drawableType = TILEMAP;
    		#end
    		__tileset = tileset;
    		this.smoothing = smoothing;

    		tileAlphaEnabled = true;
    		tileBlendModeEnabled = true;
    		tileColorTransformEnabled = true;

    		__group = new TileContainer();
    		__group.tileset = tileset;
    		#if !flash
    		__width = width;
    		__height = height;
    		#else
    		bitmapData = new BitmapData(width, height, true, 0);
    		this.smoothing = smoothing;
    		FlashRenderer.register(this);
    		#end
    	}
    public function removeTile(tile:Tile):Tile
    	{
    		return __group.removeTile(tile);
    	}
    public function removeTileAt(index:Int):Tile
    	{
    		return __group.removeTileAt(index);
    	}
    public function removeTiles(beginIndex:Int = 0, endIndex:Int = 0x7fffffff):Void
    	{
    		return __group.removeTiles(beginIndex, endIndex);
    	}
    public function setTileIndex(tile:Tile, index:Int):Void
    	{
    		__group.setTileIndex(tile, index);
    	}
    public function setTiles(group:TileContainer):Void
    	{
    		for (tile in __group.__tiles)
    		{
    			removeTile(tile);
    		}

    		for (tile in group.__tiles)
    		{
    			addTile(tile);
    		}
    	}
    public function set_height():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.set_height");
    }
    public function set_tileset():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.set_tileset");
    }
    public function set_width():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tilemap.set_width");
    }
    public function sortTiles(compareFunction:Tile->Tile->Int):Void
    	{
    		__group.sortTiles(compareFunction);
    	}
    public function swapTiles(tile1:Tile, tile2:Tile):Void
    	{
    		__group.swapTiles(tile1, tile2);
    	}
    public function swapTilesAt(index1:Int, index2:Int):Void
    	{
    		__group.swapTilesAt(index1, index2);
    	}
}
