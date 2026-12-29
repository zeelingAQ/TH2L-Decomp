package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ShaderInput {

    public function __disableGL():Dynamic {
        throw new haxe.Exception("TODO openfl.display.ShaderInput.__disableGL");
    }
    public function __updateGL():Dynamic {
        throw new haxe.Exception("TODO openfl.display.ShaderInput.__updateGL");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.ShaderInput.boot");
    }
    public function new()
    	{
    		channels = 0;
    		filter = NEAREST;
    		height = 0;
    		index = 0;
    		mipFilter = MIPNONE;
    		width = 0;
    		wrap = CLAMP;
    	}
}
