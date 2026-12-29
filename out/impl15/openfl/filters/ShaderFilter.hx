package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ShaderFilter {

    @:noCompletion private override function __initShader(renderer:DisplayObjectRenderer, pass:Int, sourceBitmapData:BitmapData):Shader
    	{
    		__shaderBlendMode = blendMode;
    		return shader;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filters.ShaderFilter.boot");
    }
    public function clone():BitmapFilter
    	{
    		var filter = new ShaderFilter(shader);
    		filter.bottomExtension = bottomExtension;
    		filter.leftExtension = leftExtension;
    		filter.rightExtension = rightExtension;
    		filter.topExtension = topExtension;
    		filter.blendMode = blendMode;
    		return filter;
    	}
    private function get_bottomExtension():Int
    	{
    		return __bottomExtension;
    	}
    private function get_leftExtension():Int
    	{
    		return __leftExtension;
    	}
    private function get_rightExtension():Int
    	{
    		return __rightExtension;
    	}
    private function get_topExtension():Int
    	{
    		return __topExtension;
    	}
    public function invalidate():Void
    	{
    		__renderDirty = true;
    	}
    public function new(shader:Shader)
    	{
    		super();

    		this.shader = shader;

    		__numShaderPasses = 1;
    	}
    private function set_bottomExtension(value:Int):Int
    	{
    		__bottomExtension = value;
    		return __bottomExtension;
    	}
    private function set_leftExtension(value:Int):Int
    	{
    		__leftExtension = value;
    		return __leftExtension;
    	}
    private function set_rightExtension(value:Int):Int
    	{
    		__rightExtension = value;
    		return __rightExtension;
    	}
    private function set_topExtension(value:Int):Int
    	{
    		__topExtension = value;
    		return __topExtension;
    	}
}
