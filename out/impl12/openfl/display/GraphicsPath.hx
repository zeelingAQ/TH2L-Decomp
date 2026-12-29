package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsPath {

    @:noCompletion private function __drawCircle(x:Float, y:Float, radius:Float):Void
    	{
    		__drawRoundRect(x - radius, y - radius, radius * 2, radius * 2, radius * 2, radius * 2);
    	}
    @:noCompletion private function __drawEllipse(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		__drawRoundRect(x, y, width, height, width, height);
    	}
    @:noCompletion private function __drawRect(x:Float, y:Float, width:Float, height:Float):Void
    	{
    		moveTo(x, y);
    		lineTo(x + width, y);
    		lineTo(x + width, y + height);
    		lineTo(x, y + height);
    		lineTo(x, y);
    	}
    public function __drawRoundRect():Dynamic {
        throw new haxe.Exception("TODO openfl.display.GraphicsPath.__drawRoundRect");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.GraphicsPath.boot");
    }
    public function cubicCurveTo(controlX1:Float, controlY1:Float, controlX2:Float, controlY2:Float, anchorX:Float, anchorY:Float):Void
    	{
    		if (commands == null) commands = new Vector();
    		if (data == null) data = new Vector();

    		commands.push(GraphicsPathCommand.CUBIC_CURVE_TO);
    		data.push(controlX1);
    		data.push(controlY1);
    		data.push(controlX2);
    		data.push(controlY2);
    		data.push(anchorX);
    		data.push(anchorY);
    	}
    public function curveTo(controlX:Float, controlY:Float, anchorX:Float, anchorY:Float):Void
    	{
    		if (commands == null) commands = new Vector();
    		if (data == null) data = new Vector();

    		commands.push(GraphicsPathCommand.CURVE_TO);
    		data.push(controlX);
    		data.push(controlY);
    		data.push(anchorX);
    		data.push(anchorY);
    	}
    public function lineTo(x:Float, y:Float):Void
    	{
    		if (commands == null) commands = new Vector();
    		if (data == null) data = new Vector();

    		commands.push(GraphicsPathCommand.LINE_TO);
    		data.push(x);
    		data.push(y);
    	}
    public function moveTo(x:Float, y:Float):Void
    	{
    		if (commands == null) commands = new Vector();
    		if (data == null) data = new Vector();

    		commands.push(GraphicsPathCommand.MOVE_TO);
    		data.push(x);
    		data.push(y);
    	}
    public function new(commands:Vector<Int> = null, data:Vector<Float> = null, winding:GraphicsPathWinding = GraphicsPathWinding.EVEN_ODD)
    	{
    		this.commands = commands;
    		this.data = data;
    		this.winding = winding;
    		this.__graphicsDataType = PATH;
    	}
    public function wideLineTo(x:Float, y:Float):Void
    	{
    		if (commands == null) commands = new Vector();
    		if (data == null) data = new Vector();

    		commands.push(GraphicsPathCommand.LINE_TO);
    		data.push(x);
    		data.push(y);
    	}
    public function wideMoveTo(x:Float, y:Float):Void
    	{
    		if (commands == null) commands = new Vector();
    		if (data == null) data = new Vector();

    		commands.push(GraphicsPathCommand.MOVE_TO);
    		data.push(x);
    		data.push(y);
    	}
}
