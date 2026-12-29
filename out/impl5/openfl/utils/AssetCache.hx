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
    public function getBitmapData(id:String):BitmapData
    	{
    		return bitmapData.get(id);
    	}
    public function getFont(id:String):Font
    	{
    		return font.get(id);
    	}
    public function getSound(id:String):Sound
    	{
    		return sound.get(id);
    	}
    public function get_enabled():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.get_enabled");
    }
    public function hasBitmapData(id:String):Bool
    	{
    		return bitmapData.exists(id);
    	}
    public function hasFont(id:String):Bool
    	{
    		return font.exists(id);
    	}
    public function hasSound(id:String):Bool
    	{
    		return sound.exists(id);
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
    public function removeBitmapData(id:String):Bool
    	{
    		#if lime
    		LimeAssets.cache.image.remove(id);
    		#end
    		return bitmapData.remove(id);
    	}
    public function removeFont(id:String):Bool
    	{
    		#if lime
    		LimeAssets.cache.font.remove(id);
    		#end
    		return font.remove(id);
    	}
    public function removeSound(id:String):Bool
    	{
    		#if lime
    		LimeAssets.cache.audio.remove(id);
    		#end
    		return sound.remove(id);
    	}
    public function setBitmapData(id:String, bitmapData:BitmapData):Void
    	{
    		this.bitmapData.set(id, bitmapData);
    	}
    public function setFont(id:String, font:Font):Void
    	{
    		this.font.set(id, font);
    	}
    public function setSound(id:String, sound:Sound):Void
    	{
    		this.sound.set(id, sound);
    	}
    public function set_enabled():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AssetCache.set_enabled");
    }
}
