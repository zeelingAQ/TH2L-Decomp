package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Transform {

    @:noCompletion private function __setTransform(a:Float, b:Float, c:Float, d:Float, tx:Float, ty:Float):Void
    	{
    		if (__displayObject != null)
    		{
    			var transform = __displayObject.__transform;
    			if (transform.a == a && transform.b == b && transform.c == c && transform.d == d && transform.tx == tx && transform.ty == ty)
    			{
    				return;
    			}

    			var scaleX = 0.0;
    			var scaleY = 0.0;

    			if (b == 0)
    			{
    				scaleX = a;
    			}
    			else
    			{
    				scaleX = Math.sqrt(a * a + b * b);
    			}

    			if (c == 0)
    			{
    				scaleY = d;
    			}
    			else
    			{
    				scaleY = Math.sqrt(c * c + d * d);
    			}

    			__displayObject.__scaleX = scaleX;
    			__displayObject.__scaleY = scaleY;

    			var rotation = (180 / Math.PI) * Math.atan2(d, c) - 90;

    			if (rotation != __displayObject.__rotation)
    			{
    				__displayObject.__rotation = rotation;
    				var radians = rotation * (Math.PI / 180);
    				__displayObject.__rotationSine = Math.sin(radians);
    				__displayObject.__rotationCosine = Math.cos(radians);
    			}

    			transform.a = a;
    			transform.b = b;
    			transform.c = c;
    			transform.d = d;
    			transform.tx = tx;
    			transform.ty = ty;

    			__displayObject.__setTransformDirty();
    		}
    	}
    private function get_colorTransform():ColorTransform;
    	private function get_concatenatedColorTransform():ColorTransform;
    	private function get_concatenatedMatrix():Matrix;
    	private function get_matrix():Matrix;
    	private function get_matrix3D():Matrix3D;
    	private function get_perspectiveProjection():PerspectiveProjection;
    	private function get_pixelBounds():Rectangle;
    	private function set_colorTransform(value:ColorTransform):ColorTransform;
    	private function set_matrix(value:Matrix):Matrix;
    	private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
    private function get_concatenatedMatrix():Matrix;
    	private function get_matrix():Matrix;
    	private function get_matrix3D():Matrix3D;
    	private function get_perspectiveProjection():PerspectiveProjection;
    	private function get_pixelBounds():Rectangle;
    	private function set_colorTransform(value:ColorTransform):ColorTransform;
    	private function set_matrix(value:Matrix):Matrix;
    	private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
    private function get_matrix():Matrix;
    	private function get_matrix3D():Matrix3D;
    	private function get_perspectiveProjection():PerspectiveProjection;
    	private function get_pixelBounds():Rectangle;
    	private function set_colorTransform(value:ColorTransform):ColorTransform;
    	private function set_matrix(value:Matrix):Matrix;
    	private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
    private function get_matrix3D():Matrix3D;
    	private function get_perspectiveProjection():PerspectiveProjection;
    	private function get_pixelBounds():Rectangle;
    	private function set_colorTransform(value:ColorTransform):ColorTransform;
    	private function set_matrix(value:Matrix):Matrix;
    	private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
    public function new (type:TransformType, left:Bool, up:Bool)
    	{
    		this.type = type;
    		this.left = left;
    		this.up = up;
    	}
    private function set_colorTransform(value:ColorTransform):ColorTransform;
    	private function set_matrix(value:Matrix):Matrix;
    	private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
    private function set_matrix(value:Matrix):Matrix;
    	private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
    private function set_matrix3D(value:Matrix3D):Matrix3D;
    	private function set_perspectiveProjection(value:PerspectiveProjection):PerspectiveProjection;
    	#end
    }
    #else
    typedef Transform = openfl.geom.Transform;
    #end
}
