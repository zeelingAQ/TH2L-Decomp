package flixel.addons.display.shapes;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxShape {
    // ---- 字段（成员表实证，4 个）----
    public var lineStyle:Dynamic;
    public var fillColor:Dynamic;
    public var shapeWidth:Dynamic;
    public var shapeHeight:Dynamic;

    override public function destroy():Void
    	{
    		lineStyle = null;
    		super.destroy();
    	}
    override public function draw():Void
    	{
    		if (shapeDirty)
    		{
    			redrawShape();
    			shapeDirty = false; // call this AFTER incase redrawShape() sets shapeDirty = true
    		}
    		super.draw();
    	}
    public function drawSpecificShape(?matrix:Matrix):Void
    	{
    		// override per subclass
    		// put your actual drawing function here
    	}
    function fixBoundaries(trueWidth:Float, trueHeight:Float):Void
    	{
    		width = trueWidth; // reset width/height to geometric reality
    		height = trueHeight;

    		offset.x = getStrokeOffsetX();
    		offset.y = getStrokeOffsetY();

    		shapeDirty = true; // redraw the shape next draw() command
    	}
    function getStrokeOffsetMatrix(matrix:Matrix):Matrix
    	{
    		var buffer:Float = strokeBuffer / 2;
    		matrix.identity();
    		matrix.translate(buffer, buffer);
    		return matrix;
    	}
    function getStrokeOffsetX():Float
    	{
    		return strokeBuffer / 4;
    	}
    function getStrokeOffsetY():Float
    	{
    		return strokeBuffer / 4;
    	}
    function get_strokeBuffer():Float
    	{
    		return lineStyle.thickness * 2.0;
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.new");
    }
    public function redrawShape():Void
    	{
    		var diffX:Int = Std.int(shapeWidth) - pixels.width;
    		var diffY:Int = Std.int(shapeHeight) - pixels.height;

    		if (diffX != 0 || diffY != 0)
    		{
    			var trueWidth:Float = shapeWidth;
    			var trueHeight:Float = shapeHeight;
    			makeGraphic(Std.int(width + strokeBuffer), Std.int(height + strokeBuffer), FlxColor.TRANSPARENT, true);
    			fixBoundaries(trueWidth, trueHeight);
    		}
    		else
    		{
    			pixels.fillRect(pixels.rect, FlxColor.TRANSPARENT);
    		}
    		if (lineStyle.thickness > 1)
    		{
    			var matrix:Matrix = getStrokeOffsetMatrix(_matrix);
    			drawSpecificShape(matrix);
    		}
    		else
    		{
    			drawSpecificShape();
    		}
    	}
    public function set_fillColor(v:Dynamic):Dynamic {
        return fillColor = v;
    }
    public function set_lineStyle(v:Dynamic):Dynamic {
        return lineStyle = v;
    }
    public function set_shapeHeight(v:Dynamic):Dynamic {
        return shapeHeight = v;
    }
    public function set_shapeWidth(v:Dynamic):Dynamic {
        return shapeWidth = v;
    }
}
