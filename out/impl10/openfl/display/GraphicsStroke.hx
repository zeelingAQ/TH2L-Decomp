package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GraphicsStroke {

    public function new(thickness:Null<Float> = null, pixelHinting:Bool = false, scaleMode:LineScaleMode = LineScaleMode.NORMAL,
    			caps:CapsStyle = CapsStyle.NONE, joints:JointStyle = JointStyle.ROUND, miterLimit:Float = 3, fill:IGraphicsFill = null)
    	{
    		if (thickness == null) thickness = Math.NaN;

    		this.caps = caps;
    		this.fill = fill;
    		this.joints = joints;
    		this.miterLimit = miterLimit;
    		this.pixelHinting = pixelHinting;
    		this.scaleMode = scaleMode;
    		this.thickness = thickness;
    		this.__graphicsDataType = STROKE;
    	}
}
