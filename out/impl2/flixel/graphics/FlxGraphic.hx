package flixel.graphics;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxGraphic {
    // ---- 字段（成员表实证，37 个）----
    public var bitmap:Dynamic;
    public var destroyOnNoUse:Dynamic;
    public var imageFrame:Dynamic;
    public var get__imageFrame:Dynamic;
    public var set__imageFrame:Dynamic;
    public var get__useCount:Dynamic;
    public var set__useCount:Dynamic;
    public var get__destroyOnNoUse:Dynamic;
    public var set__destroyOnNoUse:Dynamic;
    public var dump:Dynamic;
    public var undump:Dynamic;
    public var onContext:Dynamic;
    public var onAssetsReload:Dynamic;
    public var destroy:Dynamic;
    public var addFrameCollection:Dynamic;
    public var getFramesCollections:Dynamic;
    public var getEmptyFrame:Dynamic;
    public var getBitmapFromSystem:Dynamic;
    public var get_isLoaded:Dynamic;
    public var get_isDestroyed:Dynamic;
    public var get_canBeDumped:Dynamic;
    public var incrementUseCount:Dynamic;
    public var decrementUseCount:Dynamic;
    public var checkUseCount:Dynamic;
    public var set_destroyOnNoUse:Dynamic;
    public var get_imageFrame:Dynamic;
    public var get_atlasFrames:Dynamic;
    public var set_bitmap:Dynamic;
    public var fromAssetKey:Dynamic;
    public var fromClass:Dynamic;
    public var fromBitmapData:Dynamic;
    public var fromFrame:Dynamic;
    public var fromFrames:Dynamic;
    public var fromGraphic:Dynamic;
    public var fromRectangle:Dynamic;
    public var getBitmap:Dynamic;
    public var createGraphic:Dynamic;

    public function addFrameCollection(collection:FlxFramesCollection):Void
    	{
    		if (collection.type != null)
    		{
    			final collections = getFramesCollections(collection.type);
    			if (collections.contains(collection))
    				FlxG.log.warn('Attempting to add already added collection');
    			else
    				collections.push(collection);
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.FlxGraphic.boot");
    }
    function checkUseCount()
    	{
    		if (useCount <= 0 && destroyOnNoUse && !persist)
    			FlxG.bitmap.remove(this);
    	}
    static function createGraphic(Bitmap:BitmapData, Key:String, Unique:Bool = false, Cache:Bool = true):FlxGraphic
    	{
    		Bitmap = FlxGraphic.getBitmap(Bitmap, Unique);
    		var graphic:FlxGraphic = null;

    		if (Cache)
    		{
    			graphic = new FlxGraphic(Key, Bitmap);
    			graphic.unique = Unique;
    			FlxG.bitmap.addGraphic(graphic);
    		}
    		else
    		{
    			graphic = new FlxGraphic(null, Bitmap);
    		}

    		return graphic;
    	}
    public function decrementUseCount()
    	{
    		useCount--;

    		checkUseCount();
    	}
    public function destroy():Void
    	{
    		bitmap = FlxDestroyUtil.dispose(bitmap);

    		shader = null;

    		assetsClass = null;
    		imageFrame = FlxDestroyUtil.destroy(imageFrame);

    		if (frameCollections == null) // no need to destroy frame collections if it's already null
    			return;

    		var collections:Array<FlxFramesCollection>;
    		for (type => collections in frameCollections)
    			FlxDestroyUtil.destroyArray(collections);

    		frameCollections = null;
    		frameCollectionTypes = null;
    	}
    public function dump():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.FlxGraphic.dump");
    }
    public static function fromAssetKey(Source:String, Unique:Bool = false, ?Key:String, Cache:Bool = true):FlxGraphic
    	{
    		var bitmap:BitmapData = null;

    		if (!Cache)
    		{
    			bitmap = FlxG.assets.getBitmapData(Source);
    			if (bitmap == null)
    				return null;
    			return createGraphic(bitmap, Key, Unique, Cache);
    		}

    		var key:String = FlxG.bitmap.generateKey(Source, Key, Unique);
    		var graphic:FlxGraphic = FlxG.bitmap.get(key);
    		if (graphic != null)
    			return graphic;

    		bitmap = FlxG.assets.getBitmapData(Source);
    		if (bitmap == null)
    			return null;

    		graphic = createGraphic(bitmap, key, Unique);
    		graphic.assetsKey = Source;
    		return graphic;
    	}
    public static function fromBitmapData(Source:BitmapData, Unique:Bool = false, ?Key:String, Cache:Bool = true):FlxGraphic
    	{
    		if (!Cache)
    			return createGraphic(Source, Key, Unique, Cache);

    		var key:String = FlxG.bitmap.findKeyForBitmap(Source);

    		var assetKey:String = null;
    		var assetClass:Class<BitmapData> = null;
    		var graphic:FlxGraphic = null;
    		if (key != null)
    		{
    			graphic = FlxG.bitmap.get(key);
    			assetKey = graphic.assetsKey;
    			assetClass = graphic.assetsClass;
    		}

    		key = FlxG.bitmap.generateKey(key, Key, Unique);
    		graphic = FlxG.bitmap.get(key);
    		if (graphic != null)
    			return graphic;

    		graphic = createGraphic(Source, key, Unique);
    		graphic.assetsKey = assetKey;
    		graphic.assetsClass = assetClass;
    		return graphic;
    	}
    public static function fromClass(Source:Class<BitmapData>, Unique:Bool = false, ?Key:String, Cache:Bool = true):FlxGraphic
    	{
    		var bitmap:BitmapData = null;
    		if (!Cache)
    		{
    			bitmap = FlxAssets.getBitmapFromClass(Source);
    			return createGraphic(bitmap, Key, Unique, Cache);
    		}

    		var key:String = FlxG.bitmap.getKeyForClass(Source);
    		key = FlxG.bitmap.generateKey(key, Key, Unique);
    		var graphic:FlxGraphic = FlxG.bitmap.get(key);
    		if (graphic != null)
    			return graphic;

    		bitmap = FlxAssets.getBitmapFromClass(Source);
    		graphic = createGraphic(bitmap, key, Unique);
    		graphic.assetsClass = Source;
    		return graphic;
    	}
    public static function fromFrame(Source:FlxFrame, Unique:Bool = false, ?Key:String, Cache:Bool = true):FlxGraphic
    	{
    		var key:String = Source.name;
    		if (key == null)
    			key = Source.frame.toString();
    		key = Source.parent.key + ":" + key;
    		key = FlxG.bitmap.generateKey(key, Key, Unique);
    		var graphic:FlxGraphic = FlxG.bitmap.get(key);
    		if (graphic != null)
    			return graphic;

    		var bitmap:BitmapData = Source.paint();
    		graphic = createGraphic(bitmap, key, Unique, Cache);
    		var image:FlxImageFrame = FlxImageFrame.fromGraphic(graphic);
    		image.getByIndex(0).name = Source.name;
    		return graphic;
    	}
    public static inline function fromFrames(Source:FlxFramesCollection, Unique:Bool = false, ?Key:String):FlxGraphic
    	{
    		return fromGraphic(Source.parent, Unique, Key);
    	}
    public static function fromGraphic(Source:FlxGraphic, Unique:Bool = false, ?Key:String):FlxGraphic
    	{
    		if (!Unique)
    			return Source;

    		var key:String = FlxG.bitmap.generateKey(Source.key, Key, Unique);
    		var graphic:FlxGraphic = createGraphic(Source.bitmap, key, Unique);
    		graphic.unique = Unique;
    		graphic.assetsClass = Source.assetsClass;
    		graphic.assetsKey = Source.assetsKey;
    		return FlxG.bitmap.addGraphic(graphic);
    	}
    public static function fromRectangle(Width:Int, Height:Int, Color:FlxColor, Unique:Bool = false, ?Key:String):FlxGraphic
    	{
    		var systemKey:String = Width + "x" + Height + ":" + Color;
    		var key:String = FlxG.bitmap.generateKey(systemKey, Key, Unique);

    		var graphic:FlxGraphic = FlxG.bitmap.get(key);
    		if (graphic != null)
    			return graphic;

    		var bitmap = new BitmapData(Width, Height, true, Color);
    		return createGraphic(bitmap, key);
    	}
    static inline function getBitmap(Bitmap:BitmapData, Unique:Bool = false):BitmapData
    	{
    		return Unique ? Bitmap.clone() : Bitmap;
    	}
    function getBitmapFromSystem():BitmapData
    	{
    		var newBitmap:BitmapData = null;
    		if (assetsClass != null)
    			newBitmap = FlxAssets.getBitmapFromClass(assetsClass);
    		else if (assetsKey != null)
    			newBitmap = FlxG.assets.getBitmapData(assetsKey);

    		if (newBitmap != null)
    			return FlxGraphic.getBitmap(newBitmap, unique);

    		return null;
    	}
    public inline function getEmptyFrame(size:FlxPoint):FlxFrame
    	{
    		var frame = new FlxFrame(this);
    		frame.type = FlxFrameType.EMPTY;
    		frame.frame = FlxRect.get();
    		frame.sourceSize.copyFrom(size);
    		return frame;
    	}
    public inline function getFramesCollections(type:FlxFrameCollectionType):Array<Dynamic>
    	{
    		if (this.isDestroyed)
    		{
    			FlxG.log.warn('Invalid call to getFramesCollections on a destroyed graphic');
    			return [];
    		}

    		var collections:Array<Dynamic> = frameCollections.get(type);
    		if (collections == null)
    		{
    			collections = new Array<FlxFramesCollection>();
    			frameCollections.set(type, collections);
    		}
    		return collections;
    	}
    inline function get__destroyOnNoUse() return destroyOnNoUse;
    	inline function set__destroyOnNoUse(value:Bool) return destroyOnNoUse = value;
    	/**
    	 * `FlxGraphic` constructor
    	 *
    	 * @param   Key       Key string for this graphic object, with which you can get it from bitmap cache.
    	 * @param   Bitmap    `BitmapData` for this graphic object.
    	 * @param   Persist   Whether or not this graphic stay in the cache after resetting it.
    	 *                    Default value is `false`, which means that this graphic will be destroyed at the cache reset.
    	 */
    	function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    inline function get__imageFrame() return imageFrame;
    	inline function set__imageFrame(value:FlxImageFrame) return imageFrame = value;

    	@:deprecated('_useCount is deprecated, use incrementUseCount and decrementUseCount')
    	var _useCount(get, set):Int;
    	inline function get__useCount() return useCount;
    	inline function set__useCount(value:Int) return useCount = value;

    	@:deprecated('_destroyOnNoUse is deprecated, use destroyOnNoUse')
    	var _destroyOnNoUse(get, set):Bool;
    	inline function get__destroyOnNoUse() return destroyOnNoUse;
    	inline function set__destroyOnNoUse(value:Bool) return destroyOnNoUse = value;
    	/**
    	 * `FlxGraphic` constructor
    	 *
    	 * @param   Key       Key string for this graphic object, with which you can get it from bitmap cache.
    	 * @param   Bitmap    `BitmapData` for this graphic object.
    	 * @param   Persist   Whether or not this graphic stay in the cache after resetting it.
    	 *                    Default value is `false`, which means that this graphic will be destroyed at the cache reset.
    	 */
    	function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    inline function get__useCount() return useCount;
    	inline function set__useCount(value:Int) return useCount = value;

    	@:deprecated('_destroyOnNoUse is deprecated, use destroyOnNoUse')
    	var _destroyOnNoUse(get, set):Bool;
    	inline function get__destroyOnNoUse() return destroyOnNoUse;
    	inline function set__destroyOnNoUse(value:Bool) return destroyOnNoUse = value;
    	/**
    	 * `FlxGraphic` constructor
    	 *
    	 * @param   Key       Key string for this graphic object, with which you can get it from bitmap cache.
    	 * @param   Bitmap    `BitmapData` for this graphic object.
    	 * @param   Persist   Whether or not this graphic stay in the cache after resetting it.
    	 *                    Default value is `false`, which means that this graphic will be destroyed at the cache reset.
    	 */
    	function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    function get_atlasFrames():FlxAtlasFrames
    	{
    		return FlxAtlasFrames.findFrame(this, null);
    	}
    inline function get_canBeDumped():Bool
    	{
    		return canBeRefreshed;
    	}
    function get_imageFrame():FlxImageFrame
    	{
    		if (imageFrame == null)
    			imageFrame = FlxImageFrame.fromRectangle(this);

    		return imageFrame;
    	}
    inline function get_isDestroyed()
    	{
    		return shader == null;
    	}
    inline function get_isLoaded()
    	{
    		return bitmap != null && !bitmap.rect.isEmpty();
    	}
    public function incrementUseCount():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.FlxGraphic.incrementUseCount");
    }
    function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    public function onAssetsReload():Void
    	{
    		if (!canBeRefreshed)
    			return;

    		refresh();
    	}
    public function onContext():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.FlxGraphic.onContext");
    }
    inline function set__destroyOnNoUse(value:Bool) return destroyOnNoUse = value;
    	/**
    	 * `FlxGraphic` constructor
    	 *
    	 * @param   Key       Key string for this graphic object, with which you can get it from bitmap cache.
    	 * @param   Bitmap    `BitmapData` for this graphic object.
    	 * @param   Persist   Whether or not this graphic stay in the cache after resetting it.
    	 *                    Default value is `false`, which means that this graphic will be destroyed at the cache reset.
    	 */
    	function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    inline function set__imageFrame(value:FlxImageFrame) return imageFrame = value;

    	@:deprecated('_useCount is deprecated, use incrementUseCount and decrementUseCount')
    	var _useCount(get, set):Int;
    	inline function get__useCount() return useCount;
    	inline function set__useCount(value:Int) return useCount = value;

    	@:deprecated('_destroyOnNoUse is deprecated, use destroyOnNoUse')
    	var _destroyOnNoUse(get, set):Bool;
    	inline function get__destroyOnNoUse() return destroyOnNoUse;
    	inline function set__destroyOnNoUse(value:Bool) return destroyOnNoUse = value;
    	/**
    	 * `FlxGraphic` constructor
    	 *
    	 * @param   Key       Key string for this graphic object, with which you can get it from bitmap cache.
    	 * @param   Bitmap    `BitmapData` for this graphic object.
    	 * @param   Persist   Whether or not this graphic stay in the cache after resetting it.
    	 *                    Default value is `false`, which means that this graphic will be destroyed at the cache reset.
    	 */
    	function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    inline function set__useCount(value:Int) return useCount = value;

    	@:deprecated('_destroyOnNoUse is deprecated, use destroyOnNoUse')
    	var _destroyOnNoUse(get, set):Bool;
    	inline function get__destroyOnNoUse() return destroyOnNoUse;
    	inline function set__destroyOnNoUse(value:Bool) return destroyOnNoUse = value;
    	/**
    	 * `FlxGraphic` constructor
    	 *
    	 * @param   Key       Key string for this graphic object, with which you can get it from bitmap cache.
    	 * @param   Bitmap    `BitmapData` for this graphic object.
    	 * @param   Persist   Whether or not this graphic stay in the cache after resetting it.
    	 *                    Default value is `false`, which means that this graphic will be destroyed at the cache reset.
    	 */
    	function new(key:String, bitmap:BitmapData, ?persist:Bool)
    	{
    		this.key = key;
    		this.persist = (persist != null) ? persist : defaultPersist;

    		frameCollections = new Map<FlxFrameCollectionType, Array<Dynamic>>();
    		frameCollectionTypes = new Array<FlxFrameCollectionType>();
    		this.bitmap = bitmap;

    		shader = new FlxShader();
    	}
    function set_bitmap(value:BitmapData):BitmapData
    	{
    		if (value != null)
    		{
    			bitmap = value;
    			width = bitmap.width;
    			height = bitmap.height;

    			#if FLX_OPENGL_AVAILABLE
    			var max:Int = FlxG.bitmap.maxTextureSize;
    			if (max > 0)
    			{
    				if (width > max || height > max)
    					FlxG.log.warn('Graphic dimensions (${width}x${height}) exceed the maximum allowed size (${max}x${max}), which may cause rendering issues.');
    			}
    			#end
    		}

    		return value;
    	}
    function set_destroyOnNoUse(value:Bool):Bool
    	{
    		this.destroyOnNoUse = value;

    		checkUseCount();

    		return value;
    	}
    public function undump():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.FlxGraphic.undump");
    }
}
