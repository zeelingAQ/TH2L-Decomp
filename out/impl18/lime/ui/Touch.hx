package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Touch {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Touch.boot");
    }
    public function new(x:Float, y:Float, id:Int, dx:Float, dy:Float, pressure:Float, device:Int)
    	{
    		this.x = x;
    		this.y = y;
    		this.id = id;
    		this.dx = dx;
    		this.dy = dy;
    		this.pressure = pressure;
    		this.device = device;
    	}
}
