package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ColorMatrixFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.__applyFilter");
    }
    public function __initShader():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.__initShader");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.boot");
    }
    public override function clone():BitmapFilter
    	{
    		return new ColorMatrixFilter(__matrix);
    	}
    public function get_matrix():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.get_matrix");
    }
    public function new(matrix:Array<Float> = null)
    	{
    		super();

    		this.matrix = matrix;

    		__numShaderPasses = 1;
    		__needSecondBitmapData = false;
    	}
    public function set_matrix():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.set_matrix");
    }
}
