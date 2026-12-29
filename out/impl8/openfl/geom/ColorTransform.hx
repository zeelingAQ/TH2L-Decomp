package openfl.geom;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ColorTransform {

    public function __clone():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__clone");
    }
    public function __combine():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__combine");
    }
    public function __copyFrom():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__copyFrom");
    }
    public function __equals():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__equals");
    }
    public function __identity():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__identity");
    }
    public function __invert():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__invert");
    }
    public function __isDefault():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__isDefault");
    }
    public function __setArrays():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__setArrays");
    }
    public function __toLimeColorMatrix():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.__toLimeColorMatrix");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.geom.ColorTransform.boot");
    }
    public function concat(second:ColorTransform):Void
    	{
    		redOffset = second.redOffset * redMultiplier + redOffset;
    		greenOffset = second.greenOffset * greenMultiplier + greenOffset;
    		blueOffset = second.blueOffset * blueMultiplier + blueOffset;
    		alphaOffset = second.alphaOffset * alphaMultiplier + alphaOffset;

    		redMultiplier *= second.redMultiplier;
    		greenMultiplier *= second.greenMultiplier;
    		blueMultiplier *= second.blueMultiplier;
    		alphaMultiplier *= second.alphaMultiplier;
    	}
    private function get_color():UInt;
    	private function set_color(value:UInt):UInt;
    	#end
    }
    #else
    typedef ColorTransform = openfl.geom.ColorTransform;
    #end
    public function new(redMultiplier:Float = 1, greenMultiplier:Float = 1, blueMultiplier:Float = 1, alphaMultiplier:Float = 1, redOffset:Float = 0,
    			greenOffset:Float = 0, blueOffset:Float = 0, alphaOffset:Float = 0):Void
    	{
    		this.redMultiplier = redMultiplier;
    		this.greenMultiplier = greenMultiplier;
    		this.blueMultiplier = blueMultiplier;
    		this.alphaMultiplier = alphaMultiplier;
    		this.redOffset = redOffset;
    		this.greenOffset = greenOffset;
    		this.blueOffset = blueOffset;
    		this.alphaOffset = alphaOffset;
    	}
    private function set_color(value:UInt):UInt;
    	#end
    }
    #else
    typedef ColorTransform = openfl.geom.ColorTransform;
    #end
    public function toString():String
    	{
    		return
    			'(redMultiplier=$redMultiplier, greenMultiplier=$greenMultiplier, blueMultiplier=$blueMultiplier, alphaMultiplier=$alphaMultiplier, redOffset=$redOffset, greenOffset=$greenOffset, blueOffset=$blueOffset, alphaOffset=$alphaOffset)';
    	}
}
