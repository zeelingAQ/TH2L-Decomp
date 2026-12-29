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

    @:noCompletion private function __findTileRect(result:Rectangle):Void
    	{
    		if (tileset == null)
    		{
    			if (parent != null)
    			{
    				var parentTileset:Tileset = parent.__findTileset();
    				if (parentTileset == null)
    				{
    					result.setTo(0, 0, 0, 0);
    				}
    				else
    				{
    					// ? Is this a way to call getRect once without making extra vars? I don't fully grasp haxe pattern matching. Could be done with an if?
    					switch parentTileset.getRect(id)
    					{
    						case null:
    							result.setTo(0, 0, 0, 0);
    						case not_null:
    							result.copyFrom(not_null);
    					}
    				}
    			}
    			else
    			{
    				result.setTo(0, 0, 0, 0);
    			}
    		}
    		else
    		{
    			result.copyFrom(tileset.getRect(id));
    		}

    		result.x = 0;
    		result.y = 0;
    	}
    @:noCompletion private function __findTileset():Tileset
    	{
    		// TODO: Avoid Std.is

    		if (tileset != null) return tileset;
    		if ((parent is Tilemap)) return parent.tileset;
    		if (parent == null) return null;
    		return parent.__findTileset();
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
    @:noCompletion private function __getWorldTransform():Matrix
    	{
    		var retval = matrix.clone();

    		if (parent != null)
    		{
    			retval.concat(parent.__getWorldTransform());
    		}

    		return retval;
    	}
    @:noCompletion private function __setRenderDirty():Void
    	{
    		#if !flash
    		if (!__dirty)
    		{
    			__dirty = true;

    			if (parent != null)
    			{
    				parent.__setRenderDirty();
    			}
    		}
    		#end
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
    @:keep @:noCompletion private function get_alpha():Float
    	{
    		return __alpha;
    	}
    @:noCompletion private function get_blendMode():BlendMode
    	{
    		return __blendMode;
    	}
    @:noCompletion private function get_colorTransform():ColorTransform
    	{
    		return __colorTransform;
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
    @:keep @:noCompletion private function get_originX():Float
    	{
    		return __originX;
    	}
    @:keep @:noCompletion private function get_originY():Float
    	{
    		return __originY;
    	}
    @:noCompletion private function get_rect():Rectangle
    	{
    		return __rect;
    	}
    @:keep @:noCompletion private function get_rotation():Float
    	{
    		if (__rotation == null)
    		{
    			if (__matrix.b == 0 && __matrix.c == 0)
    			{
    				__rotation = 0;
    				__rotationSine = 0;
    				__rotationCosine = 1;
    			}
    			else
    			{
    				var radians = Math.atan2(__matrix.d, __matrix.c) - (Math.PI / 2);

    				__rotation = radians * (180 / Math.PI);
    				__rotationSine = Math.sin(radians);
    				__rotationCosine = Math.cos(radians);
    			}
    		}

    		return __rotation;
    	}
    @:keep @:noCompletion private function get_scaleX():Float
    	{
    		if (__scaleX == null)
    		{
    			if (matrix.b == 0)
    			{
    				__scaleX = __matrix.a;
    			}
    			else
    			{
    				__scaleX = Math.sqrt(__matrix.a * __matrix.a + __matrix.b * __matrix.b);
    			}
    		}

    		return __scaleX;
    	}
    @:keep @:noCompletion private function get_scaleY():Float
    	{
    		if (__scaleY == null)
    		{
    			if (__matrix.c == 0)
    			{
    				__scaleY = matrix.d;
    			}
    			else
    			{
    				__scaleY = Math.sqrt(__matrix.c * __matrix.c + __matrix.d * __matrix.d);
    			}
    		}

    		return __scaleY;
    	}
    public function get_shader():Dynamic {
        return shader;
    }
    @:noCompletion private function get_tileset():Tileset
    	{
    		return __tileset;
    	}
    @:noCompletion private function get_visible():Bool
    	{
    		return __visible;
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
    @:keep @:noCompletion private function set_alpha(value:Float):Float
    	{
    		if (value != __alpha)
    		{
    			__alpha = value;
    			__setRenderDirty();
    		}

    		return value;
    	}
    @:noCompletion private function set_blendMode(value:BlendMode):BlendMode
    	{
    		if (value != __blendMode)
    		{
    			__blendMode = value;
    			__setRenderDirty();
    		}

    		return value;
    	}
    @:noCompletion private function set_colorTransform(value:ColorTransform):ColorTransform
    	{
    		if (value != __colorTransform)
    		{
    			__colorTransform = value;
    			__setRenderDirty();
    		}

    		return value;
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
    @:keep @:noCompletion private function set_originX(value:Float):Float
    	{
    		if (value != __originX)
    		{
    			__originX = value;
    			__setRenderDirty();
    		}

    		return value;
    	}
    @:keep @:noCompletion private function set_originY(value:Float):Float
    	{
    		if (value != __originY)
    		{
    			__originY = value;
    			__setRenderDirty();
    		}

    		return value;
    	}
    @:noCompletion private function set_rect(value:Rectangle):Rectangle
    	{
    		if (value != __rect)
    		{
    			__rect = value;
    			__setRenderDirty();
    		}

    		return value;
    	}
    @:keep @:noCompletion private function set_rotation(value:Float):Float
    	{
    		if (value != __rotation)
    		{
    			__rotation = value;
    			var radians = value * (Math.PI / 180);
    			__rotationSine = Math.sin(radians);
    			__rotationCosine = Math.cos(radians);

    			var __scaleX = this.scaleX;
    			var __scaleY = this.scaleY;

    			__matrix.a = __rotationCosine * __scaleX;
    			__matrix.b = __rotationSine * __scaleX;
    			__matrix.c = -__rotationSine * __scaleY;
    			__matrix.d = __rotationCosine * __scaleY;

    			__setRenderDirty();
    		}

    		return value;
    	}
    @:keep @:noCompletion private function set_scaleX(value:Float):Float
    	{
    		if (value != __scaleX)
    		{
    			__scaleX = value;

    			if (__matrix.b == 0)
    			{
    				__matrix.a = value;
    			}
    			else
    			{
    				var rotation = this.rotation;

    				var a = __rotationCosine * value;
    				var b = __rotationSine * value;

    				__matrix.a = a;
    				__matrix.b = b;
    			}

    			__setRenderDirty();
    		}

    		return value;
    	}
    @:keep @:noCompletion private function set_scaleY(value:Float):Float
    	{
    		if (value != __scaleY)
    		{
    			__scaleY = value;

    			if (__matrix.c == 0)
    			{
    				__matrix.d = value;
    			}
    			else
    			{
    				var rotation = this.rotation;

    				var c = -__rotationSine * value;
    				var d = __rotationCosine * value;

    				__matrix.c = c;
    				__matrix.d = d;
    			}

    			__setRenderDirty();
    		}

    		return value;
    	}
    public function set_shader(v:Dynamic):Dynamic {
        return shader = v;
    }
    @:noCompletion private function set_tileset(value:Tileset):Tileset
    	{
    		if (value != __tileset)
    		{
    			__tileset = value;
    			__setRenderDirty();
    		}

    		return value;
    	}
    @:noCompletion private function set_visible(value:Bool):Bool
    	{
    		if (value != __visible)
    		{
    			__visible = value;
    			__setRenderDirty();
    		}

    		return value;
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
