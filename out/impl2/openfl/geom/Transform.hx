package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Transform {
    // ---- 字段（成员表实证，10 个）----
    public var get_matrix:Dynamic;
    public var set_matrix:Dynamic;
    public var get_colorTransform:Dynamic;
    public var set_colorTransform:Dynamic;
    public var get_concatenatedMatrix:Dynamic;
    public var get_matrix:Dynamic;
    public var set_matrix:Dynamic;
    public var get_matrix3D:Dynamic;
    public var set_matrix3D:Dynamic;
    public var __setTransform:Dynamic;

    public function __setTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.__setTransform");
    }
    public function get_colorTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.get_colorTransform");
    }
    public function get_concatenatedMatrix():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.get_concatenatedMatrix");
    }
    public function get_matrix():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.get_matrix");
    }
    public function get_matrix3D():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.get_matrix3D");
    }
    public function new (type:TransformType, left:Bool, up:Bool)
    	{
    		this.type = type;
    		this.left = left;
    		this.up = up;
    	}
    public function set_colorTransform():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.set_colorTransform");
    }
    public function set_matrix():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.set_matrix");
    }
    public function set_matrix3D():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.Transform.set_matrix3D");
    }
}
