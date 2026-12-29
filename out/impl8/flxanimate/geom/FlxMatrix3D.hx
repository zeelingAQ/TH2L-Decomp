package flxanimate.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMatrix3D {

    public override function clone() {
    		return new FlxMatrix3D(rawData.copy());
    	}
    public function concat2D(m:Matrix)
    	{
    		var a = rawData[0];
    		var b = rawData[1];
    		var c = rawData[4];
    		var d = rawData[5];
    		var tx = rawData[12];
    		var ty = rawData[13];

    		var a1 = a * m.a + b * m.c;
    		b = a * m.b + b * m.d;
    		a = a1;

    		var c1 = c * m.a + d * m.c;
    		d = c * m.b + d * m.d;
    		c = c1;

    		var tx1 = tx * m.a + ty * m.c + m.tx;
    		ty = tx * m.b + ty * m.d + m.ty;
    		tx = tx1;
    	}
    public static function fromMatrix(m:FlxMatrix)
    	{
    		return new FlxMatrix3D(new Vector([m.a, m.b, 0.0, m.c, m.d, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0, m.tx, m.ty, 0.0, 0.0, 1.0]));
    	}
    public function new(?v:Vector<Float> = null)
    	{
    		super(v);
    	}
    public function toMatrix()
    	{
    		return new FlxMatrix(rawData[0], rawData[1], rawData[4], rawData[5], rawData[12], rawData[13]);
    	}
    public function toString()
    	{
    		return rawData.toString();
    	}
}
