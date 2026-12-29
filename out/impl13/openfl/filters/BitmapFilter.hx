package openfl.filters;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BitmapFilter {

    @:noCompletion private function __applyFilter(bitmapData:BitmapData, sourceBitmapData:BitmapData, sourceRect:Rectangle, destPoint:Point):BitmapData
    	{
    		return sourceBitmapData;
    	}
    @:noCompletion private function __initShader(renderer:DisplayObjectRenderer, pass:Int, sourceBitmapData:BitmapData):Shader
    	{
    		// return renderer.__defaultShader;
    		return null;
    	}
    public function clone():BitmapFilter
    	{
    		return new BitmapFilter();
    	}
    public function new()
    	{
    		__bottomExtension = 0;
    		__leftExtension = 0;
    		__needSecondBitmapData = true;
    		__numShaderPasses = 0;
    		__preserveObject = false;
    		__rightExtension = 0;
    		__shaderBlendMode = NORMAL;
    		__topExtension = 0;
    		__smooth = true;
    	}
}
