package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsGradientFill {

    public function new(type:GradientType = null, colors:Array<Int> = null, alphas:Array<Float> = null, ratios:Array<Int> = null, matrix:Matrix = null,
    			spreadMethod:SpreadMethod = null, interpolationMethod:InterpolationMethod = null, focalPointRatio:Float = 0)
    	{
    		if (type == null)
    		{
    			type = GradientType.LINEAR;
    		}

    		if (spreadMethod == null)
    		{
    			spreadMethod = SpreadMethod.PAD;
    		}

    		if (interpolationMethod == null)
    		{
    			interpolationMethod = InterpolationMethod.RGB;
    		}

    		this.type = type;
    		this.colors = colors;
    		this.alphas = alphas;
    		this.ratios = ratios;
    		this.matrix = matrix;
    		this.spreadMethod = spreadMethod;
    		this.interpolationMethod = interpolationMethod;
    		this.focalPointRatio = focalPointRatio;
    		this.__graphicsDataType = GRADIENT;
    		this.__graphicsFillType = GRADIENT_FILL;
    	}
}
