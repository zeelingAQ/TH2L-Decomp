package flixel.graphics.tile;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxDrawBaseItem {

    public function addQuad(frame:FlxFrame, matrix:FlxMatrix, ?transform:ColorTransform):Void {}
    public static function blendToInt(blend:BlendMode):Int
    	{
    		return 0; // no blend mode support in drawQuads()
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.tile.FlxDrawBaseItem.boot");
    }
    public function dispose():Void
    	{
    		graphics = null;
    		next = null;
    		type = null;
    		nextTyped = null;
    	}
    public function get_numTriangles():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.tile.FlxDrawBaseItem.get_numTriangles");
    }
    public function get_numVertices():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.tile.FlxDrawBaseItem.get_numVertices");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.tile.FlxDrawBaseItem.new");
    }
    public function render(camera:FlxCamera):Void
    	{
    		drawCalls++;
    	}
    public function reset():Void
    	{
    		graphics = null;
    		antialiasing = false;
    		nextTyped = null;
    		next = null;
    	}
}
