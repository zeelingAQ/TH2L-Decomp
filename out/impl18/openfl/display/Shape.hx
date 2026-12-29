package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Shape {

    private function get_graphics():Graphics;
    	#end
    }
    #else
    typedef Shape = openfl.display.Shape;
    #end
    public function new()
    	{
    		super();

    		__drawableType = SHAPE;
    	}
}
