package flixel.addons.display.shapes;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxShape {
    // ---- 字段（成员表实证，4 个）----
    public var lineStyle:Dynamic;
    public var fillColor:Dynamic;
    public var shapeWidth:Dynamic;
    public var shapeHeight:Dynamic;

    public function destroy():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.destroy");
    }
    public function draw():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.draw");
    }
    public function drawSpecificShape():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.drawSpecificShape");
    }
    public function fixBoundaries():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.fixBoundaries");
    }
    public function getStrokeOffsetMatrix():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.getStrokeOffsetMatrix");
    }
    public function getStrokeOffsetX():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.getStrokeOffsetX");
    }
    public function getStrokeOffsetY():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.getStrokeOffsetY");
    }
    public function get_strokeBuffer():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.display.shapes.FlxShape.get_strokeBuffer");
    }
    public function new():Dynamic {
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
