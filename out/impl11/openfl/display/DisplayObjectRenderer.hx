package openfl.display;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DisplayObjectRenderer {

    public function __clear():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.__clear");
    }
    @:noCompletion private function __getAlpha(value:Float):Float
    	{
    		return value * __worldAlpha;
    	}
    @:noCompletion private function __getColorTransform(value:ColorTransform):ColorTransform
    	{
    		if (__worldColorTransform != null)
    		{
    			__tempColorTransform.__copyFrom(__worldColorTransform);
    			__tempColorTransform.__combine(value);
    			return __tempColorTransform;
    		}
    		else
    		{
    			return value;
    		}
    	}
    @:noCompletion private function __popMask():Void {}
    @:noCompletion private function __popMaskObject(object:DisplayObject, handleScrollRect:Bool = true):Void {}
    @:noCompletion private function __popMaskRect():Void {}
    @:noCompletion private function __pushMask(mask:DisplayObject):Void {}
    @:noCompletion private function __pushMaskObject(object:DisplayObject, handleScrollRect:Bool = true):Void {}
    @:noCompletion private function __pushMaskRect(rect:Rectangle, transform:Matrix):Void {}
    @:noCompletion private function __render(object:IBitmapDrawable):Void {}
    public function __renderEvent():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.__renderEvent");
    }
    @:noCompletion private function __resize(width:Int, height:Int):Void {}
    @:noCompletion private function __setBlendMode(value:BlendMode):Void {}
    public function __shouldCacheHardware():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.__shouldCacheHardware");
    }
    public function __shouldCacheHardware_DisplayObject():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.__shouldCacheHardware_DisplayObject");
    }
    public function __updateCacheBitmap():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.__updateCacheBitmap");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.boot");
    }
    public function new() {
        throw new haxe.Exception("TODO openfl.display.DisplayObjectRenderer.new");
    }
}
