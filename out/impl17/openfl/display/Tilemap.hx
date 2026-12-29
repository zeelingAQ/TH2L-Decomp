package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tilemap {

    @:noCompletion private function __enterFrame(deltaTime:Int):Void
    	{
    		if (__group.__dirty)
    		{
    			__setRenderDirty();
    		}
    	}
    	#end
    @:noCompletion private override function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		var bounds = Rectangle.__pool.get();
    		bounds.setTo(0, 0, __width, __height);
    		bounds.__transform(bounds, matrix);

    		rect.__expand(bounds.x, bounds.y, bounds.width, bounds.height);

    		Rectangle.__pool.release(bounds);
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (!hitObject.visible || __isMask) return false;
    		if (mask != null && !mask.__hitTestMask(x, y)) return false;

    		__getRenderTransform();

    		var px = __renderTransform.__transformInverseX(x, y);
    		var py = __renderTransform.__transformInverseY(x, y);

    		if (px > 0 && py > 0 && px <= __width && py <= __height)
    		{
    			if (stack != null && !interactiveOnly)
    			{
    				stack.push(hitObject);
    			}

    			return true;
    		}

    		return false;
    	}
    @:noCompletion private function __renderFlash():Void
    	{
    		FlashTilemap.render(this);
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
    @:noCompletion private function get_height():Float
    	{
    		return __height * Math.abs(scaleY);
    	}
    	#end
    @:noCompletion private function get_numTiles():Int
    	{
    		return __group.__length;
    	}
    @:noCompletion private function get_tileset():Tileset
    	{
    		return __tileset;
    	}
    @:noCompletion private function get_width():Float
    	{
    		return __width * Math.abs(__scaleX);
    	}
    	#end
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
    @:noCompletion private function set_height(value:Float):Float
    	{
    		__height = Std.int(value);
    		return __height * Math.abs(scaleY);
    	}
    	#else
    	#if (haxe_ver >= 4.3) override #else @:setter(height) #end private function set_height(value:Float):#if (haxe_ver >= 4.3) Float #else Void #end
    	{
    		if (value != bitmapData.height)
    		{
    			var cacheSmoothing = smoothing;
    			bitmapData = new BitmapData(bitmapData.width, Std.int(value), true, 0);
    			smoothing = cacheSmoothing;
    		}
    		#if (haxe_ver >= 4.3)
    		return bitmapData.height;
    		#end
    	}
    	#end
    @:noCompletion private function set_tileset(value:Tileset):Tileset
    	{
    		if (value != __tileset)
    		{
    			__tileset = value;
    			__group.tileset = value;
    			__group.__dirty = true;

    			#if !flash
    			__setRenderDirty();
    			#end
    		}

    		return value;
    	}
    @:noCompletion private override function set_width(value:Float):Float
    	{
    		__width = Std.int(value);
    		return __width * Math.abs(__scaleX);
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
