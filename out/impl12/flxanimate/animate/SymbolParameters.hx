package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SymbolParameters {
    // ---- 字段（成员表实证，6 个）----
    public var type:Dynamic;
    public var loop:Dynamic;
    public var firstFrame:Dynamic;
    public var colorEffect:Dynamic;
    public var blendMode:Dynamic;
    public var filters:Dynamic;

    public function destroy()
    	{
    		instance = null;
    		type = null;
    		reverse = false;
    		firstFrame = 0;
    		name = null;
    		colorEffect = null;
    		transformationPoint = null;

    		if (_filterFrame != null)
    			FlxG.bitmap.remove(_filterFrame.parent);

    		_filterFrame = FlxDestroyUtil.destroy(_filterFrame);
    		_filterCamera = FlxDestroyUtil.destroy(_filterCamera);
    		_filterMatrix = null;
    		FlxG.bitmap.removeByKey(FlxG.bitmap.findKeyForBitmap(_bmp1));
    		_bmp1 = FlxDestroyUtil.dispose(_bmp1);
    		FlxG.bitmap.removeByKey(FlxG.bitmap.findKeyForBitmap(_bmp2));
    		_bmp2 = FlxDestroyUtil.dispose(_bmp2);
    	}
    function set_colorEffect(value:EitherType<ColorEffect, FlxColorEffect>)
    	{
    		if (cacheAsBitmap)
    			_renderDirty = true;

    		if (value == null)
    			value = None;

    		if ((value is ColorEffect))
    		{
    			colorEffect = AnimationData.parseColorEffect(value);
    		}
    		else
    			colorEffect = value;

    		return colorEffect;
    	}
    function get_cacheAsBitmap()
    	{
    		if (type == Graphic) return false;


    		if (filters != null && filters.length > 0 || blendMode != NORMAL) return true;

    		return _cacheAsBitmap;
    	}
    public function new(?name:String = null, ?instance:String = "", ?type:SymbolT = Graphic, ?loop:Loop = Loop)
    	{
    		this.name = name;
    		this.instance = instance;
    		this.type = type;
    		this.loop = loop;
    		firstFrame = 0;
    		transformationPoint = new FlxPoint();
    		colorEffect = None;
    		_curFrame = 0;
    		filters = null;
    		cacheAsBitmapMatrix = new FlxMatrix();
    		_filterMatrix = new FlxMatrix();
    	}
    public function reset()
    	{
    		name = null;
    		type = Graphic;
    		loop = Loop;
    		instance = "";
    		firstFrame = 0;
    		transformationPoint.set();
    		colorEffect = None;
    	}
    public function set_blendMode(v:Dynamic):Dynamic {
        return blendMode = v;
    }
    function set_cacheAsBitmap(value:Bool)
    	{
    		if (type == Graphic) return false;

    		if (value) _renderDirty = true;

    		return _cacheAsBitmap = value;
    	}
    public function set_colorEffect(v:Dynamic):Dynamic {
        return colorEffect = v;
    }
    public function set_filters(v:Dynamic):Dynamic {
        return filters = v;
    }
    public function set_firstFrame(v:Dynamic):Dynamic {
        return firstFrame = v;
    }
    public function set_loop(v:Dynamic):Dynamic {
        return loop = v;
    }
    public function set_type(v:Dynamic):Dynamic {
        return type = v;
    }
    function update(frame:Int)
    	{
    		if (_curFrame != frame)
    		{
    			_renderDirty = true;
    			_curFrame = frame;
    		}

    		@:privateAccess
    		if (colorEffect != null && colorEffect.renderDirty)
    			colorEffect.process();

    		if (filters == null || filters.length == 0 || _renderDirty) return;

    			@:privateAccess
    		for (filter in filters)
    		{
    			if (filter.__renderDirty)
    				_renderDirty = true;
    		}
    	}
    function updateBitmaps(rect:Rectangle)
    	{
    		if (_filterFrame == null || (rect.width > _filterFrame.parent.bitmap.width || rect.height > _filterFrame.parent.bitmap.height))
    		{
    			var wid = (_filterFrame == null || rect.width > _filterFrame.parent.width) ? rect.width * 1.25 : _filterFrame.parent.width;
    			var hei = (_filterFrame == null || rect.height > _filterFrame.parent.height) ? rect.height * 1.25 : _filterFrame.parent.height;
    			if (_filterFrame != null)
    			{
    				_filterFrame.parent.destroy();
    				FlxG.bitmap.removeByKey(FlxG.bitmap.findKeyForBitmap(_bmp1));
    				if (_needSecondBmp)
    					FlxG.bitmap.removeByKey(FlxG.bitmap.findKeyForBitmap(_bmp2));
    			}
    			else
    			{
    				@:privateAccess
    				_filterFrame = new FlxFrame(null);
    			}

    			_filterFrame.parent = FlxG.bitmap.add(new BitmapData(Math.ceil(wid), Math.ceil(hei),0));
    			_bmp1 = new BitmapData(Math.ceil(wid), Math.ceil(hei), 0);
    			FlxGraphic.fromBitmapData(_bmp1);
    			if (_needSecondBmp)
    			{
    				_bmp2 = new BitmapData(Math.ceil(wid), Math.ceil(hei), 0);
    				FlxGraphic.fromBitmapData(_bmp2);
    			}

    			_filterFrame.frame = new FlxRect(0, 0, wid, hei);
    			_filterFrame.sourceSize.set(rect.width, rect.height);
    			@:privateAccess
    			_filterFrame.cacheFrameMatrix();
    		}
    		else
    		{
    			_bmp1.fillRect(_bmp1.rect, 0);
    			_filterFrame.parent.bitmap.fillRect(_filterFrame.parent.bitmap.rect, 0);
    			if (_needSecondBmp)
    				_bmp2.fillRect(_bmp2.rect, 0);
    			else if (_bmp2 != null)
    			{
    				FlxG.bitmap.removeByKey(FlxG.bitmap.findKeyForBitmap(_bmp2));
    				_bmp2 = null;
    			}

    		}

    		_needSecondBmp = false;
    	}
}
