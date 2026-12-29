package flixel.addons.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGridOverlay {

    public static function create(CellWidth:Int, CellHeight:Int, Width:Int = -1, Height:Int = -1, Alternate:Bool = true, Color1:FlxColor = 0xffe7e6e6,
    			Color2:FlxColor = 0xffd9d5d5):FlxSprite
    	{
    		if (Width == -1)
    		{
    			Width = FlxG.width;
    		}

    		if (Height == -1)
    		{
    			Height = FlxG.height;
    		}

    		if (Width < CellWidth || Height < CellHeight)
    			throw "The width and height of a grid cannot be smaller than the cell's width and height!";

    		if (CellWidth <= 0 || CellHeight <= 0)
    			throw "Grid cell width/height cannot be less or equal to 0";

    		var grid:BitmapData = createGrid(CellWidth, CellHeight, Width, Height, Alternate, Color1, Color2);

    		var output = new FlxSprite();

    		output.pixels = grid;
    		output.dirty = true;

    		return output;
    	}
    public static function createGrid(CellWidth:Int, CellHeight:Int, Width:Int, Height:Int, Alternate:Bool, Color1:FlxColor, Color2:FlxColor):BitmapData
    	{
    		// How many cells can we fit into the width/height? (round it UP if not even, then trim back)
    		var rowColor:Int = Color1;
    		var lastColor:Int = Color1;
    		var grid:BitmapData = new BitmapData(Width, Height, true);

    		// If there aren't an even number of cells in a row then we need to swap the lastColor value
    		var y:Int = 0;

    		while (y <= Height)
    		{
    			if (y > 0 && lastColor == rowColor && Alternate)
    			{
    				(lastColor == Color1) ? lastColor = Color2 : lastColor = Color1;
    			}
    			else if (y > 0 && lastColor != rowColor && Alternate == false)
    			{
    				(lastColor == Color2) ? lastColor = Color1 : lastColor = Color2;
    			}

    			var x:Int = 0;

    			while (x <= Width)
    			{
    				if (x == 0)
    				{
    					rowColor = lastColor;
    				}

    				grid.fillRect(new Rectangle(x, y, CellWidth, CellHeight), lastColor);

    				if (lastColor == Color1)
    				{
    					lastColor = Color2;
    				}
    				else
    				{
    					lastColor = Color1;
    				}

    				x += CellWidth;
    			}

    			y += CellHeight;
    		}

    		return grid;
    	}
    public static function overlay(Sprite:FlxSprite, CellWidth:Int, CellHeight:Int, Width:Int = -1, Height:Int = -1, Alternate:Bool = true,
    			Color1:FlxColor = 0x88e7e6e6, Color2:FlxColor = 0x88d9d5d5):FlxSprite
    	{
    		if (Width == -1)
    		{
    			Width = FlxG.width;
    		}

    		if (Height == -1)
    		{
    			Height = FlxG.height;
    		}

    		if (Width < CellWidth || Height < CellHeight)
    			throw "The width and height of a grid cannot be smaller than the cell's width and height!";

    		if (CellWidth <= 0 || CellHeight <= 0)
    			throw "Grid cell width/height cannot be less or equal to 0";

    		var grid:BitmapData = createGrid(CellWidth, CellHeight, Width, Height, Alternate, Color1, Color2);
    		Sprite.pixels.copyPixels(grid, new Rectangle(0, 0, Width, Height), new Point(0, 0), null, null, true);
    		return Sprite;
    	}
}
