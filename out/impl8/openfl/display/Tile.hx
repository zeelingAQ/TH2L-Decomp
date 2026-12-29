package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tile {
    // ---- 字段（成员表实证，7 个）----
    public var matrix:Dynamic;
    public var shader:Dynamic;
    public var id:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;
    public var width:Dynamic;
    public var height:Dynamic;

    public function __findTileRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.__findTileRect");
    }
    public function __findTileset():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.__findTileset");
    }
    public function getBounds(targetCoordinateSpace:Tile):Rectangle
    	{
    		var result:Rectangle = new Rectangle();

    		__findTileRect(result);

    		// Copied from DisplayObject. Create the translation matrix.
    		var matrix = #if flash __tempMatrix #else Matrix.__pool.get() #end;

    		if (targetCoordinateSpace != null && targetCoordinateSpace != this)
    		{
    			matrix.copyFrom(__getWorldTransform()); // ? Is this correct?
    			var targetMatrix = #if flash new Matrix() #else Matrix.__pool.get() #end;

    			targetMatrix.copyFrom(targetCoordinateSpace.__getWorldTransform());
    			targetMatrix.invert();

    			matrix.concat(targetMatrix);

    			#if !flash
    			Matrix.__pool.release(targetMatrix);
    			#end
    		}
    		else
    		{
    			matrix.identity();
    		}

    		__getBounds(result, matrix);

    		#if !flash
    		Matrix.__pool.release(matrix);
    		#end

    		return result;
    	}
    public function __getWorldTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.__getWorldTransform");
    }
    public function __setRenderDirty():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.__setRenderDirty");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.boot");
    }
    public function clone():Tile
    	{
    		var tile = new Tile(__id);
    		tile.__alpha = __alpha;
    		tile.__blendMode = __blendMode;
    		tile.__originX = __originX;
    		tile.__originY = __originY;

    		if (__rect != null) tile.__rect = __rect.clone();

    		tile.matrix = __matrix.clone();
    		tile.__shader = __shader;
    		tile.tileset = __tileset;

    		if (__colorTransform != null)
    		{
    			#if flash
    			tile.__colorTransform = new ColorTransform(__colorTransform.redMultiplier, __colorTransform.greenMultiplier, __colorTransform.blueMultiplier,
    				__colorTransform.alphaMultiplier, __colorTransform.redOffset, __colorTransform.greenOffset, __colorTransform.blueOffset,
    				__colorTransform.alphaOffset);
    			#else
    			tile.__colorTransform = __colorTransform.__clone();
    			#end
    		}

    		return tile;
    	}
    public function getBounds(targetCoordinateSpace:Tile):Rectangle
    	{
    		var result:Rectangle = new Rectangle();

    		__findTileRect(result);

    		// Copied from DisplayObject. Create the translation matrix.
    		var matrix = #if flash __tempMatrix #else Matrix.__pool.get() #end;

    		if (targetCoordinateSpace != null && targetCoordinateSpace != this)
    		{
    			matrix.copyFrom(__getWorldTransform()); // ? Is this correct?
    			var targetMatrix = #if flash new Matrix() #else Matrix.__pool.get() #end;

    			targetMatrix.copyFrom(targetCoordinateSpace.__getWorldTransform());
    			targetMatrix.invert();

    			matrix.concat(targetMatrix);

    			#if !flash
    			Matrix.__pool.release(targetMatrix);
    			#end
    		}
    		else
    		{
    			matrix.identity();
    		}

    		__getBounds(result, matrix);

    		#if !flash
    		Matrix.__pool.release(matrix);
    		#end

    		return result;
    	}
    public function get_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_alpha");
    }
    public function get_blendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_blendMode");
    }
    public function get_colorTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_colorTransform");
    }
    public function get_height():Dynamic {
        return height;
    }
    public function get_id():Dynamic {
        return id;
    }
    public function get_matrix():Dynamic {
        return matrix;
    }
    public function get_originX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_originX");
    }
    public function get_originY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_originY");
    }
    public function get_rect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_rect");
    }
    public function get_rotation():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_rotation");
    }
    public function get_scaleX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_scaleX");
    }
    public function get_scaleY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_scaleY");
    }
    public function get_shader():Dynamic {
        return shader;
    }
    public function get_tileset():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_tileset");
    }
    public function get_visible():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.get_visible");
    }
    public function get_width():Dynamic {
        return width;
    }
    public function get_x():Dynamic {
        return x;
    }
    public function get_y():Dynamic {
        return y;
    }
    public function hitTestTile(obj:Tile):Bool
    	{
    		if (obj != null && obj.parent != null && parent != null)
    		{
    			var currentBounds = getBounds(this);
    			var targetBounds = obj.getBounds(this);
    			return currentBounds.intersects(targetBounds);
    		}

    		return false;
    	}
    public function invalidate():Void
    	{
    		__setRenderDirty();
    	}
    public function new(id:Int = 0, x:Float = 0, y:Float = 0, scaleX:Float = 1, scaleY:Float = 1, rotation:Float = 0, originX:Float = 0, originY:Float = 0)
    	{
    		__id = id;

    		__matrix = new Matrix();
    		if (x != 0) this.x = x;
    		if (y != 0) this.y = y;
    		if (scaleX != 1) this.scaleX = scaleX;
    		if (scaleY != 1) this.scaleY = scaleY;
    		if (rotation != 0) this.rotation = rotation;

    		__dirty = true;
    		__length = 0;
    		__originX = originX;
    		__originY = originY;
    		__alpha = 1;
    		__blendMode = null;
    		__visible = true;
    	}
    public function set_alpha():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_alpha");
    }
    public function set_blendMode():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_blendMode");
    }
    public function set_colorTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_colorTransform");
    }
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    public function set_id(v:Dynamic):Dynamic {
        return id = v;
    }
    public function set_matrix(v:Dynamic):Dynamic {
        return matrix = v;
    }
    public function set_originX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_originX");
    }
    public function set_originY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_originY");
    }
    public function set_rect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_rect");
    }
    public function set_rotation():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_rotation");
    }
    public function set_scaleX():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_scaleX");
    }
    public function set_scaleY():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_scaleY");
    }
    public function set_shader(v:Dynamic):Dynamic {
        return shader = v;
    }
    public function set_tileset():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_tileset");
    }
    public function set_visible():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tile.set_visible");
    }
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
    public function set_x(v:Dynamic):Dynamic {
        return x = v;
    }
    public function set_y(v:Dynamic):Dynamic {
        return y = v;
    }
}
