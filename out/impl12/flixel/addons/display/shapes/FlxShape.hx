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
    		this.destroy();
    	}
    override public function draw():Void
    	{
    		if (shapeDirty)
    		{
    			redrawShape();
    			shapeDirty = false; // call this AFTER incase redrawShape() sets shapeDirty = true
    		}
    		this.draw();
    	}
    public function drawSpecificShape(?matrix:Matrix):Void
    	{
    		// override per subclass
    		// put your actual drawing function here
    	}
    public function fixBoundaries():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.fixBoundaries");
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
    public function redrawShape():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.redrawShape");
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
