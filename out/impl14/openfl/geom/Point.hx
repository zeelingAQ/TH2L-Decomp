package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Point {

    @:noCompletion private function __toLimeVector2():Vector2
    	{
    		if (__limeVector2 == null)
    		{
    			__limeVector2 = new Vector2();
    		}

    		__limeVector2.setTo(x, y);
    		return __limeVector2;
    	}
    public function add(v:Point):Point
    	{
    		return new Point(v.x + x, v.y + y);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Point.boot");
    }
    public function clone():Point
    	{
    		return new Point(x, y);
    	}
    public function copyFrom(sourcePoint:Point):Void
    	{
    		x = sourcePoint.x;
    		y = sourcePoint.y;
    	}
    public static function distance(pt1:Point, pt2:Point):Float
    	{
    		var dx = pt1.x - pt2.x;
    		var dy = pt1.y - pt2.y;
    		return Math.sqrt(dx * dx + dy * dy);
    	}
    public function equals(toCompare:Point):Bool
    	{
    		return toCompare != null && toCompare.x == x && toCompare.y == y;
    	}
    private function get_length():Float;
    	#end
    }
    #else
    typedef Point = openfl.geom.Point;
    #end
    public static function interpolate(pt1:Point, pt2:Point, f:Float):Point
    	{
    		return new Point(pt2.x + f * (pt1.x - pt2.x), pt2.y + f * (pt1.y - pt2.y));
    	}
    public function new(x:Float = 0, y:Float = 0)
    	{
    		this.x = x;
    		this.y = y;
    	}
    public function normalize(thickness:Float):Void
    	{
    		if (x == 0 && y == 0)
    		{
    			return;
    		}
    		else
    		{
    			var norm = thickness / Math.sqrt(x * x + y * y);
    			x *= norm;
    			y *= norm;
    		}
    	}
    public function offset(dx:Float, dy:Float):Void
    	{
    		x += dx;
    		y += dy;
    	}
    public static function polar(len:Float, angle:Float):Point
    	{
    		return new Point(len * Math.cos(angle), len * Math.sin(angle));
    	}
    public function setTo(xa:Float, ya:Float):Void
    	{
    		x = xa;
    		y = ya;
    	}
    public function subtract(v:Point):Point
    	{
    		return new Point(x - v.x, y - v.y);
    	}
    public function toString():String
    	{
    		return '(x=$x, y=$y)';
    	}
}
