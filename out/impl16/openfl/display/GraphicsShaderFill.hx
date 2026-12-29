package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsShaderFill {

    public function new(shader:Shader, matrix:Matrix = null)
    	{
    		this.shader = shader;
    		this.matrix = matrix;

    		this.__graphicsDataType = SHADER;
    		this.__graphicsFillType = SHADER_FILL;
    	}
}
