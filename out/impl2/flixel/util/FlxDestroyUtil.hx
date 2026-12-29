package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxDestroyUtil {
    // ---- 字段（成员表实证，7 个）----
    public var destroy:Dynamic;
    public var destroyArray:Dynamic;
    public var put:Dynamic;
    public var putArray:Dynamic;
    public var dispose:Dynamic;
    public var disposeIfNotEqual:Dynamic;
    public var removeChild:Dynamic;

    public function destroy():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxDestroyUtil.destroy");
    }
    public function destroyArray():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxDestroyUtil.destroyArray");
    }
    public static function dispose(bitmapData:BitmapData):BitmapData
    	{
    		if (bitmapData != null)
    		{
    			bitmapData.dispose();
    		}
    		return null;
    	}
    public static function disposeIfNotEqual(bitmapData:BitmapData, width:Float, height:Float):BitmapData
    	{
    		if (bitmapData != null && (bitmapData.width != width || bitmapData.height != height))
    		{
    			bitmapData.dispose();
    			return null;
    		}
    		else if (bitmapData != null)
    		{
    			return bitmapData;
    		}

    		return null;
    	}
    public function put():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxDestroyUtil.put");
    }
    public function putArray():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxDestroyUtil.putArray");
    }
    public function removeChild():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxDestroyUtil.removeChild");
    }
}
