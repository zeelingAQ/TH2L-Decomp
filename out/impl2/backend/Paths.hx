package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Paths {
    // ---- 字段（成员表实证，96 个）----
    public var dumpExclusions:Dynamic;
    public var reportedNullFiles:Dynamic;
    public var _tracedMessages:Dynamic;
    public var _originalTrace:Dynamic;
    public var maxCacheSizeBytes:Dynamic;
    public var currentCacheSizeBytes:Dynamic;
    public var cacheEntries:Dynamic;
    public var accessOrder:Dynamic;
    public var suppressEviction:Dynamic;
    public var localTrackedAssets:Dynamic;
    public var preserveLoadedAssets:Dynamic;
    public var currentTrackedAssets:Dynamic;
    public var currentTrackedSounds:Dynamic;
    public var excludeAsset:Dynamic;
    public var clearNullFileReports:Dynamic;
    public var shouldTraceOnce:Dynamic;
    public var initDeduplicatedTrace:Dynamic;
    public var clearTracedMessages:Dynamic;
    public var touchAsset:Dynamic;
    public var registerCacheEntry:Dynamic;
    public var unregisterCacheEntry:Dynamic;
    public var evictIfNeeded:Dynamic;
    public var estimateGraphicSize:Dynamic;
    public var estimateSoundSize:Dynamic;
    public var debugCacheStats:Dynamic;
    public var setCurrentLevel:Dynamic;
    public var getPath:Dynamic;
    public var getFolderPath:Dynamic;
    public var getSharedPath:Dynamic;
    public var txt:Dynamic;
    public var xml:Dynamic;
    public var json:Dynamic;
    public var shaderFragment:Dynamic;
    public var shaderVertex:Dynamic;
    public var lua:Dynamic;
    public var language:Dynamic;
    public var formatToSongPath:Dynamic;
    public var image:Dynamic;
    public var cacheBitmap:Dynamic;
    public var sound:Dynamic;
    public var music:Dynamic;
    public var inst:Dynamic;
    public var voices:Dynamic;
    public var soundRandom:Dynamic;
    public var returnSound:Dynamic;
    public var getAtlas:Dynamic;
    public var getMultiAtlas:Dynamic;
    public var getSparrowAtlas:Dynamic;
    public var getPackerAtlas:Dynamic;
    public var getAsepriteAtlas:Dynamic;
    public var loadAnimateAtlas:Dynamic;
    public var getTextFromFile:Dynamic;
    public var fileExists:Dynamic;
    public var font:Dynamic;
    public var video:Dynamic;
    public var clearStoredMemory:Dynamic;
    public var clearUnusedMemory:Dynamic;
    public var clearFileExistsCache:Dynamic;
    public var excludeAsset:Dynamic;
    public var clearNullFileReports:Dynamic;
    public var shouldTraceOnce:Dynamic;
    public var initDeduplicatedTrace:Dynamic;
    public var clearTracedMessages:Dynamic;
    public var touchAsset:Dynamic;
    public var registerCacheEntry:Dynamic;
    public var unregisterCacheEntry:Dynamic;
    public var evictIfNeeded:Dynamic;
    public var estimateGraphicSize:Dynamic;
    public var estimateSoundSize:Dynamic;
    public var debugCacheStats:Dynamic;
    public var get_dumpExclusions:Dynamic;
    public var get_reportedNullFiles:Dynamic;
    public var get__tracedMessages:Dynamic;
    public var get__originalTrace:Dynamic;
    public var get_maxCacheSizeBytes:Dynamic;
    public var set_maxCacheSizeBytes:Dynamic;
    public var get_currentCacheSizeBytes:Dynamic;
    public var get_cacheEntries:Dynamic;
    public var get_accessOrder:Dynamic;
    public var get_suppressEviction:Dynamic;
    public var set_suppressEviction:Dynamic;
    public var get_localTrackedAssets:Dynamic;
    public var get_preserveLoadedAssets:Dynamic;
    public var set_preserveLoadedAssets:Dynamic;
    public var get_currentTrackedAssets:Dynamic;
    public var get_currentTrackedSounds:Dynamic;
    public var mods:Dynamic;
    public var modsFont:Dynamic;
    public var modsJson:Dynamic;
    public var modsVideo:Dynamic;
    public var modsSounds:Dynamic;
    public var modsImages:Dynamic;
    public var modsXml:Dynamic;
    public var modsTxt:Dynamic;
    public var modsImagesJson:Dynamic;
    public var modFolders:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.boot");
    }
    public static function cacheBitmap(key:String, ?parentFolder:String = null, ?bitmap:BitmapData, ?allowGPU:Bool = true):FlxGraphic
    	{
    		if (bitmap == null)
    		{
    			var file:String = getPath(key, IMAGE, parentFolder, true);
    			#if MODS_ALLOWED
    			if (FileSystem.exists(file))
    				bitmap = BitmapData.fromFile(file);
    			else #end if (OpenFlAssets.exists(file, IMAGE))
    				bitmap = OpenFlAssets.getBitmapData(file);

    			if (bitmap == null)
    			{
    				trace('Bitmap not found: $file | key: $key');
    				return null;
    			}
    		}

    		if (allowGPU && ClientPrefs.data.cacheOnGPU && bitmap.image != null)
    		{
    			bitmap.lock();
    			if (bitmap.__texture == null)
    			{
    				bitmap.image.premultiplied = true;
    				bitmap.getTexture(FlxG.stage.context3D);
    			}
    			bitmap.getSurface();
    			bitmap.disposeImage();
    			bitmap.image.data = null;
    			bitmap.image = null;
    			bitmap.readable = true;
    		}

    		var graph:FlxGraphic = FlxGraphic.fromBitmapData(bitmap, false, key);
    		graph.persist = true;
    		graph.destroyOnNoUse = false;

    		currentTrackedAssets.set(key, graph);
    		localTrackedAssets.push(key);
    		return graph;
    	}
    public function clearFileExistsCache():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.clearFileExistsCache");
    }
    public function clearNullFileReports():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.clearNullFileReports");
    }
    public static function clearStoredMemory()
    	{
    		// clear anything not in the tracked assets list
    		for (key in FlxG.bitmap._cache.keys())
    		{
    			if (!currentTrackedAssets.exists(key))
    				destroyGraphic(FlxG.bitmap.get(key));
    		}

    		// clear all sounds that are cached
    		for (key => asset in currentTrackedSounds)
    		{
    			if (!localTrackedAssets.contains(key) && !dumpExclusions.contains(key) && asset != null)
    			{
    				Assets.cache.clear(key);
    				currentTrackedSounds.remove(key);
    			}
    		}
    		// flags everything to be cleared out next unused memory clear
    		localTrackedAssets = [];
    		#if !html5 openfl.Assets.cache.clear("songs"); #end
    	}
    public function clearTracedMessages():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.clearTracedMessages");
    }
    public static function clearUnusedMemory()
    	{
    		// clear non local assets in the tracked assets list
    		for (key in currentTrackedAssets.keys())
    		{
    			// if it is not currently contained within the used local assets
    			if (!localTrackedAssets.contains(key) && !dumpExclusions.contains(key))
    			{
    				destroyGraphic(currentTrackedAssets.get(key)); // get rid of the graphic
    				currentTrackedAssets.remove(key); // and remove the key from local cache map
    			}
    		}

    		// run the garbage collector for good measure lmfao
    		System.gc();
    	}
    public function debugCacheStats():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.debugCacheStats");
    }
    public function estimateGraphicSize():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.estimateGraphicSize");
    }
    public function estimateSoundSize():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.estimateSoundSize");
    }
    public function evictIfNeeded():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.evictIfNeeded");
    }
    public static function excludeAsset(key:String) {
    		if (!dumpExclusions.contains(key))
    			dumpExclusions.push(key);
    	}
    public static function fileExists(key:String, type:AssetType, ?ignoreMods:Bool = false, ?parentFolder:String = null)
    	{
    		#if MODS_ALLOWED
    		if(!ignoreMods)
    		{
    			var modKey:String = key;
    			if(parentFolder == 'songs') modKey = 'songs/$key';

    			for(mod in Mods.getGlobalMods())
    				if (FileSystem.exists(mods('$mod/$modKey')))
    					return true;

    			if (FileSystem.exists(mods(Mods.currentModDirectory + '/' + modKey)) || FileSystem.exists(mods(modKey)))
    				return true;
    		}
    		#end
    		return (OpenFlAssets.exists(getPath(key, type, parentFolder, false)));
    	}
    inline static public function font(key:String)
    	{
    		var folderKey:String = Language.getFileTranslation('fonts/$key');
    		#if MODS_ALLOWED
    		var file:String = modFolders(folderKey);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/$folderKey';
    	}
    inline static public function formatToSongPath(path:String) {
    		final invalidChars = ~/[~&;:<>#\s]/g;
    		final hideChars = ~/[.,'"%?!]/g;

    		return hideChars.replace(invalidChars.replace(path, '-'), '').trim().toLowerCase();
    	}
    inline static public function getAsepriteAtlas(key:String, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxAtlasFrames
    	{
    		var imageLoaded:FlxGraphic = image(key, parentFolder, allowGPU);
    		#if MODS_ALLOWED
    		var jsonExists:Bool = false;

    		var json:String = modsImagesJson(key);
    		if(FileSystem.exists(json)) jsonExists = true;

    		return FlxAtlasFrames.fromTexturePackerJson(imageLoaded, (jsonExists ? File.getContent(json) : getPath(Language.getFileTranslation('images/$key') + '.json', TEXT, parentFolder)));
    		#else
    		return FlxAtlasFrames.fromTexturePackerJson(imageLoaded, getPath(Language.getFileTranslation('images/$key') + '.json', TEXT, parentFolder));
    		#end
    	}
    static public function getAtlas(key:String, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxAtlasFrames
    	{
    		var useMod = false;
    		var imageLoaded:FlxGraphic = image(key, parentFolder, allowGPU);

    		var myXml:Dynamic = getPath('images/$key.xml', TEXT, parentFolder, true);
    		if(OpenFlAssets.exists(myXml) #if MODS_ALLOWED || (FileSystem.exists(myXml) && (useMod = true)) #end )
    		{
    			#if MODS_ALLOWED
    			return FlxAtlasFrames.fromSparrow(imageLoaded, (useMod ? File.getContent(myXml) : myXml));
    			#else
    			return FlxAtlasFrames.fromSparrow(imageLoaded, myXml);
    			#end
    		}
    		else
    		{
    			var myJson:Dynamic = getPath('images/$key.json', TEXT, parentFolder, true);
    			if(OpenFlAssets.exists(myJson) #if MODS_ALLOWED || (FileSystem.exists(myJson) && (useMod = true)) #end )
    			{
    				#if MODS_ALLOWED
    				return FlxAtlasFrames.fromTexturePackerJson(imageLoaded, (useMod ? File.getContent(myJson) : myJson));
    				#else
    				return FlxAtlasFrames.fromTexturePackerJson(imageLoaded, myJson);
    				#end
    			}
    		}
    		return getPackerAtlas(key, parentFolder);
    	}
    inline static public function getFolderPath(file:String, folder = "shared")
    		return 'assets/$folder/$file';

    	inline public static function getSharedPath(file:String = '')
    		return 'assets/shared/$file';

    	inline static public function txt(key:String, ?folder:String)
    		return getPath('data/$key.txt', TEXT, folder, true);

    	inline static public function xml(key:String, ?folder:String)
    		return getPath('data/$key.xml', TEXT, folder, true);

    	inline static public function json(key:String, ?folder:String)
    		return getPath('data/$key.json', TEXT, folder, true);

    	inline static public function shaderFragment(key:String, ?folder:String)
    		return getPath('shaders/$key.frag', TEXT, folder, true);

    	inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    static public function getMultiAtlas(keys:Array<String>, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxAtlasFrames
    	{

    		var parentFrames:FlxAtlasFrames = Paths.getAtlas(keys[0].trim());
    		if(keys.length > 1)
    		{
    			var original:FlxAtlasFrames = parentFrames;
    			parentFrames = new FlxAtlasFrames(parentFrames.parent);
    			parentFrames.addAtlas(original, true);
    			for (i in 1...keys.length)
    			{
    				var extraFrames:FlxAtlasFrames = Paths.getAtlas(keys[i].trim(), parentFolder, allowGPU);
    				if(extraFrames != null)
    					parentFrames.addAtlas(extraFrames, true);
    			}
    		}
    		return parentFrames;
    	}
    inline static public function getPackerAtlas(key:String, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxAtlasFrames
    	{
    		var imageLoaded:FlxGraphic = image(key, parentFolder, allowGPU);
    		#if MODS_ALLOWED
    		var txtExists:Bool = false;

    		var txt:String = modsTxt(key);
    		if(FileSystem.exists(txt)) txtExists = true;

    		return FlxAtlasFrames.fromSpriteSheetPacker(imageLoaded, (txtExists ? File.getContent(txt) : getPath(Language.getFileTranslation('images/$key') + '.txt', TEXT, parentFolder)));
    		#else
    		return FlxAtlasFrames.fromSpriteSheetPacker(imageLoaded, getPath(Language.getFileTranslation('images/$key') + '.txt', TEXT, parentFolder));
    		#end
    	}
    public static function getPath(file:String, ?type:AssetType = TEXT, ?parentfolder:String, ?modsAllowed:Bool = true):String
    	{
    		#if MODS_ALLOWED
    		if(modsAllowed)
    		{
    			var customFile:String = file;
    			if (parentfolder != null) customFile = '$parentfolder/$file';

    			var modded:String = modFolders(customFile);
    			if(FileSystem.exists(modded)) return modded;
    		}
    		#end

    		if (parentfolder != null)
    			return getFolderPath(file, parentfolder);

    		if (currentLevel != null && currentLevel != 'shared')
    		{
    			var levelPath = getFolderPath(file, currentLevel);
    			if (OpenFlAssets.exists(levelPath, type))
    				return levelPath;
    		}
    		return getSharedPath(file);
    	}
    inline public static function getSharedPath(file:String = '')
    		return 'assets/shared/$file';

    	inline static public function txt(key:String, ?folder:String)
    		return getPath('data/$key.txt', TEXT, folder, true);

    	inline static public function xml(key:String, ?folder:String)
    		return getPath('data/$key.xml', TEXT, folder, true);

    	inline static public function json(key:String, ?folder:String)
    		return getPath('data/$key.json', TEXT, folder, true);

    	inline static public function shaderFragment(key:String, ?folder:String)
    		return getPath('shaders/$key.frag', TEXT, folder, true);

    	inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    inline static public function getSparrowAtlas(key:String, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxAtlasFrames
    	{
    		if(key.contains('psychic')) trace(key, parentFolder, allowGPU);
    		var imageLoaded:FlxGraphic = image(key, parentFolder, allowGPU);
    		#if MODS_ALLOWED
    		var xmlExists:Bool = false;

    		var xml:String = modsXml(key);
    		if(FileSystem.exists(xml)) xmlExists = true;

    		return FlxAtlasFrames.fromSparrow(imageLoaded, (xmlExists ? File.getContent(xml) : getPath(Language.getFileTranslation('images/$key') + '.xml', TEXT, parentFolder)));
    		#else
    		return FlxAtlasFrames.fromSparrow(imageLoaded, getPath(Language.getFileTranslation('images/$key') + '.xml', TEXT, parentFolder));
    		#end
    	}
    inline static public function getTextFromFile(key:String, ?ignoreMods:Bool = false):String
    	{
    		var path:String = getPath(key, TEXT, !ignoreMods);
    		#if sys
    		return (FileSystem.exists(path)) ? File.getContent(path) : null;
    		#else
    		return (OpenFlAssets.exists(path, TEXT)) ? Assets.getText(path) : null;
    		#end
    	}
    public function get__originalTrace():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get__originalTrace");
    }
    public function get__tracedMessages():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get__tracedMessages");
    }
    public function get_accessOrder():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_accessOrder");
    }
    public function get_cacheEntries():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_cacheEntries");
    }
    public function get_currentCacheSizeBytes():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_currentCacheSizeBytes");
    }
    public function get_currentTrackedAssets():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_currentTrackedAssets");
    }
    public function get_currentTrackedSounds():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_currentTrackedSounds");
    }
    public function get_dumpExclusions():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_dumpExclusions");
    }
    public function get_localTrackedAssets():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_localTrackedAssets");
    }
    public function get_maxCacheSizeBytes():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_maxCacheSizeBytes");
    }
    public function get_preserveLoadedAssets():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_preserveLoadedAssets");
    }
    public function get_reportedNullFiles():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_reportedNullFiles");
    }
    public function get_suppressEviction():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.get_suppressEviction");
    }
    static public function image(key:String, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxGraphic
    	{
    		key = Language.getFileTranslation('images/$key') + '.png';
    		var bitmap:BitmapData = null;
    		if (currentTrackedAssets.exists(key))
    		{
    			localTrackedAssets.push(key);
    			return currentTrackedAssets.get(key);
    		}
    		return cacheBitmap(key, parentFolder, bitmap, allowGPU);
    	}
    public function initDeduplicatedTrace():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.initDeduplicatedTrace");
    }
    inline static public function inst(song:String, ?modsAllowed:Bool = true):Sound
    		return returnSound('${formatToSongPath(song)}
    inline static public function json(key:String, ?folder:String)
    		return getPath('data/$key.json', TEXT, folder, true);

    	inline static public function shaderFragment(key:String, ?folder:String)
    		return getPath('shaders/$key.frag', TEXT, folder, true);

    	inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    public function language():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.language");
    }
    public static function loadAnimateAtlas(spr:FlxAnimate, folderOrImg:Dynamic, spriteJson:Dynamic = null, animationJson:Dynamic = null)
    	{
    		var changedAnimJson = false;
    		var changedAtlasJson = false;
    		var changedImage = false;

    		if(spriteJson != null)
    		{
    			changedAtlasJson = true;
    			spriteJson = File.getContent(spriteJson);
    		}

    		if(animationJson != null) 
    		{
    			changedAnimJson = true;
    			animationJson = File.getContent(animationJson);
    		}

    		// is folder or image path
    		if(Std.isOfType(folderOrImg, String))
    		{
    			var originalPath:String = folderOrImg;
    			for (i in 0...10)
    			{
    				var st:String = '$i';
    				if(i == 0) st = '';

    				if(!changedAtlasJson)
    				{
    					spriteJson = getTextFromFile('images/$originalPath/spritemap$st.json');
    					if(spriteJson != null)
    					{
    						//trace('found Sprite Json');
    						changedImage = true;
    						changedAtlasJson = true;
    						folderOrImg = image('$originalPath/spritemap$st');
    						break;
    					}
    				}
    				else if(fileExists('images/$originalPath/spritemap$st.png', IMAGE))
    				{
    					//trace('found Sprite PNG');
    					changedImage = true;
    					folderOrImg = image('$originalPath/spritemap$st');
    					break;
    				}
    			}

    			if(!changedImage)
    			{
    				//trace('Changing folderOrImg to FlxGraphic');
    				changedImage = true;
    				folderOrImg = image(originalPath);
    			}

    			if(!changedAnimJson)
    			{
    				//trace('found Animation Json');
    				changedAnimJson = true;
    				animationJson = getTextFromFile('images/$originalPath/Animation.json');
    			}
    		}

    		//trace(folderOrImg);
    		//trace(spriteJson);
    		//trace(animationJson);
    		spr.loadAtlasEx(folderOrImg, spriteJson, animationJson);
    	}
    inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function mods(key:String = '')
    		return 'mods/' + key;

    	inline static public function modsJson(key:String)
    		return modFolders('data/' + key + '.json');

    	inline static public function modsVideo(key:String)
    		return modFolders('videos/' + key + '.' + VIDEO_EXT);

    	inline static public function modsSounds(path:String, key:String)
    		return modFolders(path + '/' + key + '.' + SOUND_EXT);

    	inline static public function modsImages(key:String)
    		return modFolders('images/' + key + '.png');

    	inline static public function modsXml(key:String)
    		return modFolders('images/' + key + '.xml');

    	inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    public function modsFont():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.modsFont");
    }
    inline static public function modsImages(key:String)
    		return modFolders('images/' + key + '.png');

    	inline static public function modsXml(key:String)
    		return modFolders('images/' + key + '.xml');

    	inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function modsJson(key:String)
    		return modFolders('data/' + key + '.json');

    	inline static public function modsVideo(key:String)
    		return modFolders('videos/' + key + '.' + VIDEO_EXT);

    	inline static public function modsSounds(path:String, key:String)
    		return modFolders(path + '/' + key + '.' + SOUND_EXT);

    	inline static public function modsImages(key:String)
    		return modFolders('images/' + key + '.png');

    	inline static public function modsXml(key:String)
    		return modFolders('images/' + key + '.xml');

    	inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function modsSounds(path:String, key:String)
    		return modFolders(path + '/' + key + '.' + SOUND_EXT);

    	inline static public function modsImages(key:String)
    		return modFolders('images/' + key + '.png');

    	inline static public function modsXml(key:String)
    		return modFolders('images/' + key + '.xml');

    	inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function modsVideo(key:String)
    		return modFolders('videos/' + key + '.' + VIDEO_EXT);

    	inline static public function modsSounds(path:String, key:String)
    		return modFolders(path + '/' + key + '.' + SOUND_EXT);

    	inline static public function modsImages(key:String)
    		return modFolders('images/' + key + '.png');

    	inline static public function modsXml(key:String)
    		return modFolders('images/' + key + '.xml');

    	inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function modsXml(key:String)
    		return modFolders('images/' + key + '.xml');

    	inline static public function modsTxt(key:String)
    		return modFolders('images/' + key + '.txt');

    	inline static public function modsImagesJson(key:String)
    		return modFolders('images/' + key + '.json');

    	static public function modFolders(key:String)
    	{
    		if(Mods.currentModDirectory != null && Mods.currentModDirectory.length > 0)
    		{
    			var fileToCheck:String = mods(Mods.currentModDirectory + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}

    		for(mod in Mods.getGlobalMods())
    		{
    			var fileToCheck:String = mods(mod + '/' + key);
    			if(FileSystem.exists(fileToCheck))
    				return fileToCheck;
    		}
    		return 'mods/' + key;
    	}
    inline static public function music(key:String, ?modsAllowed:Bool = true):Sound
    		return returnSound('music/$key', modsAllowed);

    	inline static public function inst(song:String, ?modsAllowed:Bool = true):Sound
    		return returnSound('${formatToSongPath(song)}
    public function registerCacheEntry():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.registerCacheEntry");
    }
    public static function returnSound(key:String, ?path:String, ?modsAllowed:Bool = true, ?beepOnNull:Bool = true)
    	{
    		var file:String = getPath(Language.getFileTranslation(key) + '.$SOUND_EXT', SOUND, path, modsAllowed);

    		//trace('precaching sound: $file');
    		if(!currentTrackedSounds.exists(file))
    		{
    			#if sys
    			if(FileSystem.exists(file))
    				currentTrackedSounds.set(file, Sound.fromFile(file));
    			#else
    			if(OpenFlAssets.exists(file, SOUND))
    				currentTrackedSounds.set(file, OpenFlAssets.getSound(file));
    			#end
    			else if(beepOnNull)
    			{
    				trace('SOUND NOT FOUND: $key, PATH: $path');
    				FlxG.log.error('SOUND NOT FOUND: $key, PATH: $path');
    				return FlxAssets.getSound('flixel/sounds/beep');
    			}
    		}
    		localTrackedAssets.push(file);
    		return currentTrackedSounds.get(file);
    	}
    static public function setCurrentLevel(name:String)
    		currentLevel = name.toLowerCase();

    	public static function getPath(file:String, ?type:AssetType = TEXT, ?parentfolder:String, ?modsAllowed:Bool = true):String
    	{
    		#if MODS_ALLOWED
    		if(modsAllowed)
    		{
    			var customFile:String = file;
    			if (parentfolder != null) customFile = '$parentfolder/$file';

    			var modded:String = modFolders(customFile);
    			if(FileSystem.exists(modded)) return modded;
    		}
    		#end

    		if (parentfolder != null)
    			return getFolderPath(file, parentfolder);

    		if (currentLevel != null && currentLevel != 'shared')
    		{
    			var levelPath = getFolderPath(file, currentLevel);
    			if (OpenFlAssets.exists(levelPath, type))
    				return levelPath;
    		}
    		return getSharedPath(file);
    	}
    public function set_maxCacheSizeBytes():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.set_maxCacheSizeBytes");
    }
    public function set_preserveLoadedAssets():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.set_preserveLoadedAssets");
    }
    public function set_suppressEviction():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.set_suppressEviction");
    }
    inline static public function shaderFragment(key:String, ?folder:String)
    		return getPath('shaders/$key.frag', TEXT, folder, true);

    	inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    public function shouldTraceOnce():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.shouldTraceOnce");
    }
    inline static public function sound(key:String, ?modsAllowed:Bool = true):Sound
    		return returnSound('sounds/$key', modsAllowed);

    	inline static public function music(key:String, ?modsAllowed:Bool = true):Sound
    		return returnSound('music/$key', modsAllowed);

    	inline static public function inst(song:String, ?modsAllowed:Bool = true):Sound
    		return returnSound('${formatToSongPath(song)}
    inline static public function soundRandom(key:String, min:Int, max:Int, ?modsAllowed:Bool = true)
    		return sound(key + FlxG.random.int(min, max), modsAllowed);

    	public static var currentTrackedAssets:Map<String, FlxGraphic> = [];
    	static public function image(key:String, ?parentFolder:String = null, ?allowGPU:Bool = true):FlxGraphic
    	{
    		key = Language.getFileTranslation('images/$key') + '.png';
    		var bitmap:BitmapData = null;
    		if (currentTrackedAssets.exists(key))
    		{
    			localTrackedAssets.push(key);
    			return currentTrackedAssets.get(key);
    		}
    		return cacheBitmap(key, parentFolder, bitmap, allowGPU);
    	}
    public function touchAsset():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.touchAsset");
    }
    inline static public function txt(key:String, ?folder:String)
    		return getPath('data/$key.txt', TEXT, folder, true);

    	inline static public function xml(key:String, ?folder:String)
    		return getPath('data/$key.xml', TEXT, folder, true);

    	inline static public function json(key:String, ?folder:String)
    		return getPath('data/$key.json', TEXT, folder, true);

    	inline static public function shaderFragment(key:String, ?folder:String)
    		return getPath('shaders/$key.frag', TEXT, folder, true);

    	inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    public function unregisterCacheEntry():Dynamic {
        throw new haxe.Exception("TODO backend.Paths.unregisterCacheEntry");
    }
    static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
    inline static public function voices(song:String, postfix:String = null, ?modsAllowed:Bool = true):Sound
    	{
    		var songKey:String = '${formatToSongPath(song)}/Voices';
    		if(postfix != null) songKey += '-' + postfix;
    		//trace('songKey test: $songKey');
    		return returnSound(songKey, 'songs', modsAllowed, false);
    	}
    inline static public function xml(key:String, ?folder:String)
    		return getPath('data/$key.xml', TEXT, folder, true);

    	inline static public function json(key:String, ?folder:String)
    		return getPath('data/$key.json', TEXT, folder, true);

    	inline static public function shaderFragment(key:String, ?folder:String)
    		return getPath('shaders/$key.frag', TEXT, folder, true);

    	inline static public function shaderVertex(key:String, ?folder:String)
    		return getPath('shaders/$key.vert', TEXT, folder, true);

    	inline static public function lua(key:String, ?folder:String)
    		return getPath('$key.lua', TEXT, folder, true);

    	static public function video(key:String)
    	{
    		#if MODS_ALLOWED
    		var file:String = modsVideo(key);
    		if(FileSystem.exists(file)) return file;
    		#end
    		return 'assets/videos/$key.$VIDEO_EXT';
    	}
}
