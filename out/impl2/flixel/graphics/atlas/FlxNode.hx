package flixel.graphics.atlas;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxNode {
    // ---- 字段（成员表实证，11 个）----
    public var destroy:Dynamic;
    public var canPlace:Dynamic;
    public var getTileFrames:Dynamic;
    public var getImageFrame:Dynamic;
    public var get_isEmpty:Dynamic;
    public var get_x:Dynamic;
    public var get_y:Dynamic;
    public var get_width:Dynamic;
    public var set_width:Dynamic;
    public var get_height:Dynamic;
    public var set_height:Dynamic;

    public inline function canPlace(width:Int, height:Int):Bool
    	{
    		return rect.width >= width && rect.height >= height;
    	}
    public inline function destroy():Void
    	{
    		key = null;
    		left = null;
    		right = null;
    		rect = null;
    		atlas = null;
    	}
    public function getImageFrame():FlxImageFrame
    	{
    		FlxG.bitmap.add(atlas.bitmapData, false, atlas.name);
    		var frame = atlas.getAtlasFrames().getByName(key);

    		if (frame != null)
    			return FlxImageFrame.fromFrame(frame);

    		return null;
    	}
    public function getTileFrames(tileSize:FlxPoint, ?tileSpacing:FlxPoint, ?tileBorder:FlxPoint):FlxTileFrames
    	{
    		FlxG.bitmap.add(atlas.bitmapData, false, atlas.name);
    		var frame:FlxFrame = atlas.getAtlasFrames().getByName(key);

    		if (frame != null)
    		{
    			var tileFrames:FlxTileFrames = FlxTileFrames.fromFrame(frame, tileSize, tileSpacing);
    			if (tileBorder != null)
    				tileFrames = tileFrames.addBorder(tileBorder);
    			return tileFrames;
    		}

    		return null;
    	}
    inline function get_height():Int
    	{
    		return Std.int(rect.height);
    	}
    inline function get_isEmpty():Bool
    	{
    		return !filled && left == null && right == null;
    	}
    inline function get_width():Int
    	{
    		return Std.int(rect.width);
    	}
    public function get_x():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.atlas.FlxNode.get_x");
    }
    public function get_y():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.atlas.FlxNode.get_y");
    }
    public function new(rect:FlxRect, atlas:FlxAtlas, filled:Bool = false, key:String = "", rotated:Bool = false)
    	{
    		this.filled = filled;
    		this.left = null;
    		this.right = null;
    		this.rect = rect;
    		this.key = key;
    		this.atlas = atlas;
    		this.rotated = rotated;
    	}
    function set_height(value:Int):Int
    	{
    		rect.height = value;
    		return value;
    	}
    function set_width(value:Int):Int
    	{
    		rect.width = value;
    		return value;
    	}
}
