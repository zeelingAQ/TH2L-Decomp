package lime.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Matrix3 {
    // ---- 字段（成员表实证，22 个）----
    public var clone:Dynamic;
    public var concat:Dynamic;
    public var copyColumnFrom:Dynamic;
    public var copyColumnTo:Dynamic;
    public var copyFrom:Dynamic;
    public var copyRowFrom:Dynamic;
    public var copyRowTo:Dynamic;
    public var createBox:Dynamic;
    public var createGradientBox:Dynamic;
    public var equals:Dynamic;
    public var deltaTransformVector:Dynamic;
    public var identity:Dynamic;
    public var invert:Dynamic;
    public var rotate:Dynamic;
    public var scale:Dynamic;
    public var setRotation:Dynamic;
    public var setTo:Dynamic;
    public var to3DString:Dynamic;
    public var toString:Dynamic;
    public var transformRect:Dynamic;
    public var transformVector:Dynamic;
    public var translate:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.math.Matrix3.boot");
    }
    public inline function clone():Matrix3
    	{
    		return new Matrix3(a, b, c, d, tx, ty);
    	}
    public function concat(m:Matrix3):Void
    	{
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
    public function copyColumnFrom(column:Int, vector4:Vector4):Void
    	{
    		if (column > 2)
    		{
    			throw "Column " + column + " out of bounds (2)";
    		}
    		else if (column == 0)
    		{
    			a = vector4.x;
    			b = vector4.y;
    		}
    		else if (column == 1)
    		{
    			c = vector4.x;
    			d = vector4.y;
    		}
    		else
    		{
    			tx = vector4.x;
    			ty = vector4.y;
    		}
    	}
    public function copyColumnTo(column:Int, vector4:Vector4):Void
    	{
    		if (column > 2)
    		{
    			throw "Column " + column + " out of bounds (2)";
    		}
    		else if (column == 0)
    		{
    			vector4.x = a;
    			vector4.y = b;
    			vector4.z = 0;
    		}
    		else if (column == 1)
    		{
    			vector4.x = c;
    			vector4.y = d;
    			vector4.z = 0;
    		}
    		else
    		{
    			vector4.x = tx;
    			vector4.y = ty;
    			vector4.z = 1;
    		}
    	}
    public function copyFrom(sourceMatrix3:Matrix3):Void
    	{
    		a = sourceMatrix3.a;
    		b = sourceMatrix3.b;
    		c = sourceMatrix3.c;
    		d = sourceMatrix3.d;
    		tx = sourceMatrix3.tx;
    		ty = sourceMatrix3.ty;
    	}
    public function copyRowFrom(row:Int, vector4:Vector4):Void
    	{
    		if (row > 2)
    		{
    			throw "Row " + row + " out of bounds (2)";
    		}
    		else if (row == 0)
    		{
    			a = vector4.x;
    			c = vector4.y;
    			tx = vector4.z;
    		}
    		else if (row == 1)
    		{
    			b = vector4.x;
    			d = vector4.y;
    			ty = vector4.z;
    		}
    	}
    public function copyRowTo(row:Int, vector4:Vector4):Void
    	{
    		if (row > 2)
    		{
    			throw "Row " + row + " out of bounds (2)";
    		}
    		else if (row == 0)
    		{
    			vector4.x = a;
    			vector4.y = c;
    			vector4.z = tx;
    		}
    		else if (row == 1)
    		{
    			vector4.x = b;
    			vector4.y = d;
    			vector4.z = ty;
    		}
    		else
    		{
    			vector4.setTo(0, 0, 1);
    		}
    	}
    public function createBox(scaleX:Float, scaleY:Float, rotation:Float = 0, tx:Float = 0, ty:Float = 0):Void
    	{
    		if (rotation != 0)
    		{
    			var cos = Math.cos(rotation);
    			var sin = Math.sin(rotation);

    			a = cos * scaleX;
    			b = sin * scaleY;
    			c = -sin * scaleX;
    			d = cos * scaleY;
    		}
    		else
    		{
    			a = scaleX;
    			b = 0;
    			c = 0;
    			d = scaleY;
    		}

    		this.tx = tx;
    		this.ty = ty;
    	}
    public function createGradientBox(width:Float, height:Float, rotation:Float = 0, tx:Float = 0, ty:Float = 0):Void
    	{
    		a = width / 1638.4;
    		d = height / 1638.4;

    		// rotation is clockwise
    		if (rotation != 0)
    		{
    			var cos = Math.cos(rotation);
    			var sin = Math.sin(rotation);

    			b = sin * d;
    			c = -sin * a;
    			a *= cos;
    			d *= cos;
    		}
    		else
    		{
    			b = 0;
    			c = 0;
    		}

    		this.tx = tx + width / 2;
    		this.ty = ty + height / 2;
    	}
    public function deltaTransformVector(Vector2:Vector2, result:Vector2 = null):Vector2
    	{
    		if (result == null) result = new Vector2();
    		result.x = Vector2.x * a + Vector2.y * c;
    		result.y = Vector2.x * b + Vector2.y * d;
    		return result;
    	}
    public function equals(matrix3:Matrix3):Bool
    	{
    		return (matrix3 != null && tx == matrix3.tx && ty == matrix3.ty && a == matrix3.a && b == matrix3.b && c == matrix3.c && d == matrix3.d);
    	}
    public function identity():Void
    	{
    		a = 1;
    		b = 0;
    		c = 0;
    		d = 1;
    		tx = 0;
    		ty = 0;
    	}
    public function invert():Matrix3
    	{
    		var norm = a * d - b * c;

    		if (norm == 0)
    		{
    			a = b = c = d = 0;
    			tx = -tx;
    			ty = -ty;
    		}
    		else
    		{
    			norm = 1.0 / norm;
    			var a1 = d * norm;
    			d = a * norm;
    			a = a1;
    			b *= -norm;
    			c *= -norm;

    			var tx1 = -a * tx - c * ty;
    			ty = -b * tx - d * ty;
    			tx = tx1;
    		}

    		return this;
    	}
    public function new(a:Float = 1, b:Float = 0, c:Float = 0, d:Float = 1, tx:Float = 0, ty:Float = 0)
    	{
    		this.a = a;
    		this.b = b;
    		this.c = c;
    		this.d = d;
    		this.tx = tx;
    		this.ty = ty;
    	}
    public function rotate(theta:Float):Void
    	{
    		/*
    			Rotate object "after" other transforms

    			[  a  b   0 ][  ma mb  0 ]
    			[  c  d   0 ][  mc md  0 ]
    			[  tx ty  1 ][  mtx mty 1 ]

    			ma = md = cos
    			mb = sin
    			mc = -sin
    			mtx = my = 0

    		 */

    		var cos = Math.cos(theta);
    		var sin = Math.sin(theta);

    		var a1 = a * cos - b * sin;
    		b = a * sin + b * cos;
    		a = a1;

    		var c1 = c * cos - d * sin;
    		d = c * sin + d * cos;
    		c = c1;

    		var tx1 = tx * cos - ty * sin;
    		ty = tx * sin + ty * cos;
    		tx = tx1;
    	}
    public function scale(sx:Float, sy:Float):Void
    	{
    		/*

    			Scale object "after" other transforms

    			[  a  b   0 ][  sx  0   0 ]
    			[  c  d   0 ][  0   sy  0 ]
    			[  tx ty  1 ][  0   0   1 ]
    		 */

    		a *= sx;
    		b *= sy;
    		c *= sx;
    		d *= sy;
    		tx *= sx;
    		ty *= sy;
    	}
    public function setRotation():Dynamic {
        throw new haxe.Exception("TODO lime.math.Matrix3.setRotation");
    }
    public function setTo():Dynamic {
        throw new haxe.Exception("TODO lime.math.Matrix3.setTo");
    }
    public function to3DString():Dynamic {
        throw new haxe.Exception("TODO lime.math.Matrix3.to3DString");
    }
    public function toString():Dynamic {
        throw new haxe.Exception("TODO lime.math.Matrix3.toString");
    }
    public function transformRect(rect:Rectangle, result:Rectangle = null):Rectangle
    	{
    		if (result == null) result = new Rectangle();

    		var tx0 = a * rect.x + c * rect.y;
    		var tx1 = tx0;
    		var ty0 = b * rect.x + d * rect.y;
    		var ty1 = ty0;

    		var tx = a * (rect.x + rect.width) + c * rect.y;
    		var ty = b * (rect.x + rect.width) + d * rect.y;

    		if (tx < tx0) tx0 = tx;
    		if (ty < ty0) ty0 = ty;
    		if (tx > tx1) tx1 = tx;
    		if (ty > ty1) ty1 = ty;

    		tx = a * (rect.x + rect.width) + c * (rect.y + rect.height);
    		ty = b * (rect.x + rect.width) + d * (rect.y + rect.height);

    		if (tx < tx0) tx0 = tx;
    		if (ty < ty0) ty0 = ty;
    		if (tx > tx1) tx1 = tx;
    		if (ty > ty1) ty1 = ty;

    		tx = a * rect.x + c * (rect.y + rect.height);
    		ty = b * rect.x + d * (rect.y + rect.height);

    		if (tx < tx0) tx0 = tx;
    		if (ty < ty0) ty0 = ty;
    		if (tx > tx1) tx1 = tx;
    		if (ty > ty1) ty1 = ty;

    		result.setTo(tx0 + tx, ty0 + ty, tx1 - tx0, ty1 - ty0);
    		return result;
    	}
    public function transformVector(pos:Vector2, result:Vector2 = null):Vector2
    	{
    		if (result == null) result = new Vector2();
    		result.x = pos.x * a + pos.y * c + tx;
    		result.y = pos.x * b + pos.y * d + ty;
    		return result;
    	}
    public inline function translate(dx:Float, dy:Float)
    	{
    		tx += dx;
    		ty += dy;
    	}
}
