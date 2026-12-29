package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ColorMatrixFilter {

    public function __applyFilter():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.__applyFilter");
    }
    @:noCompletion private function __initShader(renderer:DisplayObjectRenderer, pass:Int, sourceBitmapData:BitmapData):Shader
    	{
    		__colorMatrixShader.init(matrix);
    		return __colorMatrixShader;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ColorMatrixFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		return new ColorMatrixFilter(__matrix);
    	}
    private function get_matrix():Array<Float>;
    	private function set_matrix(value:Array<Float>):Array<Float>;
    	#end
    }
    #else
    typedef ColorMatrixFilter = openfl.filters.ColorMatrixFilter;
    #end
    public function new(matrix:Array<Float> = null)
    	{
    		super();

    		this.matrix = matrix;

    		__numShaderPasses = 1;
    		__needSecondBitmapData = false;
    	}
    private function set_matrix(value:Array<Float>):Array<Float>;
    	#end
    }
    #else
    typedef ColorMatrixFilter = openfl.filters.ColorMatrixFilter;
    #end
}
