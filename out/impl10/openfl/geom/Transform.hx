package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Transform {

    public function __setTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.__setTransform");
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
