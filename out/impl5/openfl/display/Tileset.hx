package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Tileset {

    public function addRect(rect:Rectangle):Int
    	{
    		if (rect == null) return -1;

    		rectData.push(rect.x);
    		rectData.push(rect.y);
    		rectData.push(rect.width);
    		rectData.push(rect.height);

    		var tileData = new TileData(rect);
    		tileData.__update(__bitmapData);
    		__data.push(tileData);

    		return __data.length - 1;
    	}
    public function clone():Tileset
    	{
    		var tileset = new Tileset(__bitmapData, null);
    		var rect = #if flash new Rectangle() #else Rectangle.__pool.get() #end;

    		for (tileData in __data)
    		{
    			rect.setTo(tileData.x, tileData.y, tileData.width, tileData.height);
    			tileset.addRect(rect);
    		}

    		#if !flash
    		Rectangle.__pool.release(rect);
    		#end

    		return tileset;
    	}
    public function getRect(id:Int):Rectangle
    	{
    		if (id < __data.length && id >= 0)
    		{
    			return new Rectangle(__data[id].x, __data[id].y, __data[id].width, __data[id].height);
    		}

    		return null;
    	}
    public function getRectID(rect:Rectangle):Null<Int>
    	{
    		var tileData:TileData;

    		for (i in 0...__data.length)
    		{
    			tileData = __data[i];

    			if (rect.x == tileData.x && rect.y == tileData.y && rect.width == tileData.width && rect.height == tileData.height)
    			{
    				return i;
    			}
    		}

    		return null;
    	}
    public function get_bitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tileset.get_bitmapData");
    }
    public function get_numRects():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tileset.get_numRects");
    }
    public function hasRect(rect:Rectangle):Bool
    	{
    		for (tileData in __data)
    		{
    			if (rect.x == tileData.x && rect.y == tileData.y && rect.width == tileData.width && rect.height == tileData.height)
    			{
    				return true;
    			}
    		}

    		return false;
    	}
    public function new(bitmapData:BitmapData, rects:Array<Rectangle> = null)
    	{
    		// TODO: Add support for adding uniform tile rectangles (margin, spacing, width, height)

    		__bitmapData = bitmapData;
    		rectData = new Vector<Float>();

    		__data = new Array();

    		if (rects != null)
    		{
    			for (rect in rects)
    			{
    				addRect(rect);
    			}
    		}
    	}
    public function set_bitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.display.Tileset.set_bitmapData");
    }
}
