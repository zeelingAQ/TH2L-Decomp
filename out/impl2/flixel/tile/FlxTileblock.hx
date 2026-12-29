package flixel.tile;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTileblock {
    // ---- 字段（成员表实证，4 个）----
    public var destroy:Dynamic;
    public var loadFrames:Dynamic;
    public var loadTiles:Dynamic;
    public var setTile:Dynamic;

    override public function destroy():Void
    	{
    		tileSprite = FlxDestroyUtil.destroy(tileSprite);
    		super.destroy();
    	}
    public function loadFrames(tileFrames:FlxTileFrames, empties:Int = 0):FlxTileblock
    	{
    		if (tileFrames == null)
    		{
    			return this;
    		}

    		// First create a tile brush
    		tileSprite = (tileSprite == null) ? new FlxSprite() : tileSprite;
    		tileSprite.frames = tileFrames;
    		var spriteWidth:Int = Std.int(tileSprite.width);
    		var spriteHeight:Int = Std.int(tileSprite.height);
    		var total:Int = tileSprite.numFrames + empties;

    		// Then prep the "canvas" as it were (just double checking that the size is on tile boundaries)
    		var regen:Bool = false;

    		if (width % tileSprite.width != 0)
    		{
    			width = Std.int((width / spriteWidth + 1)) * spriteWidth;
    			regen = true;
    		}

    		if (height % tileSprite.height != 0)
    		{
    			height = Std.int((height / spriteHeight + 1)) * spriteHeight;
    			regen = true;
    		}

    		if (regen)
    		{
    			makeGraphic(Std.int(width), Std.int(height), 0, true);
    		}
    		else
    		{
    			FlxSpriteUtil.fill(this, 0);
    		}

    		// Stamp random tiles onto the canvas
    		var row:Int = 0;
    		var column:Int;
    		var destinationX:Int;
    		var destinationY:Int = 0;
    		var widthInTiles:Int = Std.int(width / spriteWidth);
    		var heightInTiles:Int = Std.int(height / spriteHeight);

    		while (row < heightInTiles)
    		{
    			destinationX = 0;
    			column = 0;

    			while (column < widthInTiles)
    			{
    				if (FlxG.random.float() * total > empties)
    				{
    					tileSprite.animation.randomFrame();
    					tileSprite.drawFrame();
    					stamp(tileSprite, destinationX, destinationY);
    				}

    				destinationX += spriteWidth;
    				column++;
    			}

    			destinationY += spriteHeight;
    			row++;
    		}

    		dirty = true;
    		return this;
    	}
    public function loadTiles(tileGraphic:FlxGraphicAsset, tileWidth = 0, tileHeight = 0, empties = 0):FlxTileblock
    	{
    		if (tileGraphic == null)
    		{
    			return this;
    		}

    		var graph:FlxGraphic = FlxG.bitmap.add(tileGraphic);
    		if (graph == null)
    		{
    			return this;
    		}

    		if (tileWidth == 0)
    		{
    			tileWidth = graph.height;
    			tileWidth = (tileWidth > graph.width) ? graph.width : tileWidth;
    		}

    		if (tileHeight == 0)
    		{
    			tileHeight = tileWidth;
    			tileHeight = (tileHeight > graph.height) ? graph.height : tileHeight;
    		}

    		var tileFrames:FlxTileFrames = FlxTileFrames.fromGraphic(graph, tileWidth, tileHeight);
    		return this.loadFrames(tileFrames, empties);
    	}
    public function new(x:Int, y:Int, width:Int, height:Int)
    	{
    		super(x, y);
    		makeGraphic(width, height, FlxColor.TRANSPARENT, true);
    		active = false;
    		immovable = true;
    		moves = false;
    	}
    public function setTile(x:Int, y:Int, index:Int):Void
    	{
    		tileSprite.animation.frameIndex = index;
    		stamp(tileSprite, x * Std.int(tileSprite.width), y * Std.int(tileSprite.height));
    		dirty = true;
    	}
}
