package openfl.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AssetCache {

    public function clear(prefix:String = null):Void
    	{
    		if (prefix == null)
    		{
    			audio = new Map<String, AudioBuffer>();
    			font = new Map<String, Dynamic /*Font*/>();
    			image = new Map<String, Image>();
    		}
    		else
    		{
    			var keys = audio.keys();

    			for (key in keys)
    			{
    				if (StringTools.startsWith(key, prefix))
    				{
    					audio.remove(key);
    				}
    			}

    			var keys = font.keys();

    			for (key in keys)
    			{
    				if (StringTools.startsWith(key, prefix))
    				{
    					font.remove(key);
    				}
    			}

    			var keys = image.keys();

    			for (key in keys)
    			{
    				if (StringTools.startsWith(key, prefix))
    				{
    					image.remove(key);
    				}
    			}
    		}
    	}
    public function getBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.getBitmapData");
    }
    public function getFont():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.getFont");
    }
    public function getSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.getSound");
    }
    public function get_enabled():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.get_enabled");
    }
    public function hasBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.hasBitmapData");
    }
    public function hasFont():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.hasFont");
    }
    public function hasSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.hasSound");
    }
    public function new()
    	{
    		audio = new Map<String, AudioBuffer>();
    		font = new Map<String, Dynamic /*Font*/>();
    		image = new Map<String, Image>();

    		#if (macro || commonjs || lime_disable_assets_version)
    		version = 0;
    		#elseif lime_assets_version
    		version = Std.parseInt(Compiler.getDefine("lime-assets-version"));
    		#else
    		version = AssetsMacro.cacheVersion();
    		#end
    	}
    public function removeBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.removeBitmapData");
    }
    public function removeFont():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.removeFont");
    }
    public function removeSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.removeSound");
    }
    public function setBitmapData():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.setBitmapData");
    }
    public function setFont():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.setFont");
    }
    public function setSound():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.setSound");
    }
    public function set_enabled():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.set_enabled");
    }
}
