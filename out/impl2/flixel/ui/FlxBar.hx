package flixel.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBar {
    // ---- 字段（成员表实证，40 个）----
    public var value:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var value:Dynamic;
    public var numDivisions:Dynamic;
    public var frontFrames:Dynamic;
    public var fillDirection:Dynamic;
    public var destroy:Dynamic;
    public var trackParent:Dynamic;
    public var setParent:Dynamic;
    public var stopTrackingParent:Dynamic;
    public var setCallbacks:Dynamic;
    public var setRange:Dynamic;
    public var createFilledBar:Dynamic;
    public var createColoredEmptyBar:Dynamic;
    public var createColoredFilledBar:Dynamic;
    public var createGradientBar:Dynamic;
    public var createGradientEmptyBar:Dynamic;
    public var createGradientFilledBar:Dynamic;
    public var createImageBar:Dynamic;
    public var createImageEmptyBar:Dynamic;
    public var createImageFilledBar:Dynamic;
    public var set_fillDirection:Dynamic;
    public var updateValueFromParent:Dynamic;
    public var updateBar:Dynamic;
    public var updateEmptyBar:Dynamic;
    public var updateFilledBar:Dynamic;
    public var update:Dynamic;
    public var draw:Dynamic;
    public var set_pixels:Dynamic;
    public var toString:Dynamic;
    public var get_percent:Dynamic;
    public var set_percent:Dynamic;
    public var set_value:Dynamic;
    public var get_value:Dynamic;
    public var set_numDivisions:Dynamic;
    public var get_frontFrames:Dynamic;
    public var set_frontFrames:Dynamic;
    public var get_backFrames:Dynamic;
    public var set_backFrames:Dynamic;

    public function createColoredEmptyBar(empty:FlxColor, showBorder:Bool = false, border:FlxColor = FlxColor.WHITE, borderSize:Int = 1):FlxBar
    	{
    		if (FlxG.renderTile)
    		{
    			var emptyKey:String = "empty: " + barWidth + "x" + barHeight + ":" + empty.toHexString();
    			if (showBorder)
    				emptyKey += ",border: " + border.toHexString() + "borderSize: " + borderSize;

    			if (!FlxG.bitmap.checkCache(emptyKey))
    			{
    				var emptyBar:BitmapData = null;

    				if (showBorder)
    				{
    					emptyBar = new BitmapData(barWidth, barHeight, true, border);
    					emptyBar.fillRect(new Rectangle(borderSize, borderSize, barWidth - borderSize * 2, barHeight - borderSize * 2), empty);
    				}
    				else
    				{
    					emptyBar = new BitmapData(barWidth, barHeight, true, empty);
    				}

    				FlxG.bitmap.add(emptyBar, false, emptyKey);
    			}

    			frames = FlxG.bitmap.get(emptyKey).imageFrame;
    		}
    		else
    		{
    			if (showBorder)
    			{
    				_emptyBar = new BitmapData(barWidth, barHeight, true, border);
    				_emptyBar.fillRect(new Rectangle(borderSize, borderSize, barWidth - borderSize * 2, barHeight - borderSize * 2), empty);
    			}
    			else
    			{
    				_emptyBar = new BitmapData(barWidth, barHeight, true, empty);
    			}

    			_emptyBarRect.setTo(0, 0, barWidth, barHeight);
    			updateEmptyBar();
    		}

    		return this;
    	}
    public function createColoredFilledBar(fill:FlxColor, showBorder:Bool = false, border:FlxColor = FlxColor.WHITE, borderSize:Int = 1):FlxBar
    	{
    		if (FlxG.renderTile)
    		{
    			var filledKey:String = "filled: " + barWidth + "x" + barHeight + ":" + fill.toHexString();
    			if (showBorder)
    				filledKey += ",border: " + border.toHexString() + "borderSize: " + borderSize;

    			if (!FlxG.bitmap.checkCache(filledKey))
    			{
    				var filledBar:BitmapData = null;

    				if (showBorder)
    				{
    					filledBar = new BitmapData(barWidth, barHeight, true, border);
    					filledBar.fillRect(new Rectangle(borderSize, borderSize, barWidth - borderSize * 2, barHeight - borderSize * 2), fill);
    				}
    				else
    				{
    					filledBar = new BitmapData(barWidth, barHeight, true, fill);
    				}

    				FlxG.bitmap.add(filledBar, false, filledKey);
    			}

    			frontFrames = FlxG.bitmap.get(filledKey).imageFrame;
    		}
    		else
    		{
    			if (showBorder)
    			{
    				_filledBar = new BitmapData(barWidth, barHeight, true, border);
    				_filledBar.fillRect(new Rectangle(borderSize, borderSize, barWidth - borderSize * 2, barHeight - borderSize * 2), fill);
    			}
    			else
    			{
    				_filledBar = new BitmapData(barWidth, barHeight, true, fill);
    			}

    			_filledBarRect.setTo(0, 0, barWidth, barHeight);
    			updateFilledBar();
    		}
    		return this;
    	}
    public function createFilledBar(empty:FlxColor, fill:FlxColor, showBorder:Bool = false, border:FlxColor = FlxColor.WHITE, borderSize:Int = 1):FlxBar
    	{
    		createColoredEmptyBar(empty, showBorder, border, borderSize);
    		createColoredFilledBar(fill, showBorder, border, borderSize);
    		return this;
    	}
    public function createGradientBar(empty:Array<FlxColor>, fill:Array<FlxColor>, chunkSize:Int = 1, rotation:Int = 180, showBorder:Bool = false,
    			border:FlxColor = FlxColor.WHITE, borderSize:Int = 1):FlxBar
    	{
    		createGradientEmptyBar(empty, chunkSize, rotation, showBorder, border, borderSize);
    		createGradientFilledBar(fill, chunkSize, rotation, showBorder, border, borderSize);
    		return this;
    	}
    public function createGradientEmptyBar(empty:Array<FlxColor>, chunkSize:Int = 1, rotation:Int = 180, showBorder:Bool = false,
    			border:FlxColor = FlxColor.WHITE, borderSize:Int = 1):FlxBar
    	{
    		if (FlxG.renderTile)
    		{
    			var emptyKey:String = "Gradient:" + barWidth + "x" + barHeight + ",colors:[";
    			for (col in empty)
    			{
    				emptyKey += col.toHexString() + ",";
    			}
    			emptyKey += "],chunkSize: " + chunkSize + ",rotation: " + rotation;

    			if (showBorder)
    			{
    				emptyKey += ",border: " + border.toHexString() + "borderSize: " + borderSize;
    			}

    			if (!FlxG.bitmap.checkCache(emptyKey))
    			{
    				var emptyBar:BitmapData = null;

    				if (showBorder)
    				{
    					emptyBar = new BitmapData(barWidth, barHeight, true, border);
    					FlxGradient.overlayGradientOnBitmapData(emptyBar, barWidth - borderSize * 2, barHeight - borderSize * 2, empty, borderSize, borderSize,
    						chunkSize, rotation);
    				}
    				else
    				{
    					emptyBar = FlxGradient.createGradientBitmapData(barWidth, barHeight, empty, chunkSize, rotation);
    				}

    				FlxG.bitmap.add(emptyBar, false, emptyKey);
    			}

    			frames = FlxG.bitmap.get(emptyKey).imageFrame;
    		}
    		else
    		{
    			if (showBorder)
    			{
    				_emptyBar = new BitmapData(barWidth, barHeight, true, border);
    				FlxGradient.overlayGradientOnBitmapData(_emptyBar, barWidth - borderSize * 2, barHeight - borderSize * 2, empty, borderSize, borderSize,
    					chunkSize, rotation);
    			}
    			else
    			{
    				_emptyBar = FlxGradient.createGradientBitmapData(barWidth, barHeight, empty, chunkSize, rotation);
    			}

    			_emptyBarRect.setTo(0, 0, barWidth, barHeight);
    			updateEmptyBar();
    		}

    		return this;
    	}
    public function createGradientFilledBar(fill:Array<FlxColor>, chunkSize:Int = 1, rotation:Int = 180, showBorder:Bool = false,
    			border:FlxColor = FlxColor.WHITE, borderSize:Int = 1):FlxBar
    	{
    		if (FlxG.renderTile)
    		{
    			var filledKey:String = "Gradient:" + barWidth + "x" + barHeight + ",colors:[";
    			for (col in fill)
    			{
    				filledKey += col.toHexString() + ",";
    			}
    			filledKey += "],chunkSize: " + chunkSize + ",rotation: " + rotation;

    			if (showBorder)
    			{
    				filledKey += ",border: " + border.toHexString() + "borderSize: " + borderSize;
    			}

    			if (!FlxG.bitmap.checkCache(filledKey))
    			{
    				var filledBar:BitmapData = null;

    				if (showBorder)
    				{
    					filledBar = new BitmapData(barWidth, barHeight, true, border);
    					FlxGradient.overlayGradientOnBitmapData(filledBar, barWidth - borderSize * 2, barHeight - borderSize * 2, fill, borderSize, borderSize,
    						chunkSize, rotation);
    				}
    				else
    				{
    					filledBar = FlxGradient.createGradientBitmapData(barWidth, barHeight, fill, chunkSize, rotation);
    				}

    				FlxG.bitmap.add(filledBar, false, filledKey);
    			}

    			frontFrames = FlxG.bitmap.get(filledKey).imageFrame;
    		}
    		else
    		{
    			if (showBorder)
    			{
    				_filledBar = new BitmapData(barWidth, barHeight, true, border);
    				FlxGradient.overlayGradientOnBitmapData(_filledBar, barWidth - borderSize * 2, barHeight - borderSize * 2, fill, borderSize, borderSize,
    					chunkSize, rotation);
    			}
    			else
    			{
    				_filledBar = FlxGradient.createGradientBitmapData(barWidth, barHeight, fill, chunkSize, rotation);
    			}

    			_filledBarRect.setTo(0, 0, barWidth, barHeight);
    			updateFilledBar();
    		}

    		return this;
    	}
    public function createImageBar(?empty:FlxGraphicAsset, ?fill:FlxGraphicAsset, emptyBackground:FlxColor = FlxColor.BLACK,
    			fillBackground:FlxColor = FlxColor.LIME):FlxBar
    	{
    		createImageEmptyBar(empty, emptyBackground);
    		createImageFilledBar(fill, fillBackground);
    		return this;
    	}
    public function createImageEmptyBar(?empty:FlxGraphicAsset, emptyBackground:FlxColor = FlxColor.BLACK):FlxBar
    	{
    		if (empty != null)
    		{
    			var emptyGraphic:FlxGraphic = FlxG.bitmap.add(empty);

    			if (FlxG.renderTile)
    			{
    				frames = emptyGraphic.imageFrame;
    			}
    			else
    			{
    				_emptyBar = emptyGraphic.bitmap.clone();

    				barWidth = _emptyBar.width;
    				barHeight = _emptyBar.height;

    				_emptyBarRect.setTo(0, 0, barWidth, barHeight);

    				if (graphic == null || (frame.sourceSize.x != barWidth || frame.sourceSize.y != barHeight))
    				{
    					makeGraphic(barWidth, barHeight, FlxColor.TRANSPARENT, true);
    				}

    				updateEmptyBar();
    			}
    		}
    		else
    		{
    			createColoredEmptyBar(emptyBackground);
    		}

    		return this;
    	}
    public function createImageFilledBar(?fill:FlxGraphicAsset, fillBackground:FlxColor = FlxColor.LIME):FlxBar
    	{
    		if (fill != null)
    		{
    			var filledGraphic:FlxGraphic = FlxG.bitmap.add(fill);

    			if (FlxG.renderTile)
    			{
    				frontFrames = filledGraphic.imageFrame;
    			}
    			else
    			{
    				_filledBar = filledGraphic.bitmap.clone();

    				_filledBarRect.setTo(0, 0, barWidth, barHeight);

    				if (graphic == null || (frame.sourceSize.x != barWidth || frame.sourceSize.y != barHeight))
    				{
    					makeGraphic(barWidth, barHeight, FlxColor.TRANSPARENT, true);
    				}

    				pxPerPercent = (_fillHorizontal) ? (barWidth / _maxPercent) : (barHeight / _maxPercent);
    				updateFilledBar();
    			}
    		}
    		else
    		{
    			createColoredFilledBar(fillBackground);
    		}

    		return this;
    	}
    override public function destroy():Void
    	{
    		positionOffset = FlxDestroyUtil.put(positionOffset);

    		if (FlxG.renderTile)
    		{
    			frontFrames = null;
    			_filledFlxRect = FlxDestroyUtil.put(_filledFlxRect);
    		}
    		else
    		{
    			_emptyBarRect = null;
    			_zeroOffset = null;
    			_emptyBar = FlxDestroyUtil.dispose(_emptyBar);
    			_filledBar = FlxDestroyUtil.dispose(_filledBar);
    		}
    		_filledBarRect = null;
    		_filledBarPoint = null;

    		parent = null;
    		emptyCallback = null;
    		filledCallback = null;

    		super.destroy();
    	}
    override public function draw():Void
    	{
    		super.draw();

    		if (!FlxG.renderTile)
    			return;

    		if (alpha == 0)
    			return;

    		if (percent > 0 && _frontFrame.type != FlxFrameType.EMPTY)
    		{
    			for (camera in getCamerasLegacy())
    			{
    				if (!camera.visible || !camera.exists || !isOnScreen(camera))
    				{
    					continue;
    				}

    				_frontFrame.prepareMatrix(_matrix, FlxFrameAngle.ANGLE_0, checkFlipX(), checkFlipY());
    				_matrix.translate(-origin.x, -origin.y);
    				_matrix.scale(scale.x, scale.y);

    				// rotate matrix if sprite's graphic isn't prerotated
    				if (bakedRotationAngle <= 0)
    				{
    					updateTrig();

    					if (angle != 0)
    						_matrix.rotateWithTrig(_cosAngle, _sinAngle);
    				}

    				getScreenPosition(_point, camera).subtract(offset);
    				_point.add(origin.x, origin.y);
    				_matrix.translate(_point.x, _point.y);

    				if (isPixelPerfectRender(camera))
    				{
    					_matrix.tx = Math.round(_matrix.tx);
    					_matrix.ty = Math.round(_matrix.ty);
    				}

    				camera.drawPixels(_frontFrame, _matrix, colorTransform, blend, antialiasing, shader);
    			}
    		}
    	}
    function get_backFrames():FlxImageFrame
    	{
    		if (FlxG.renderTile)
    		{
    			return cast frames;
    		}
    		return null;
    	}
    function get_frontFrames():FlxImageFrame
    	{
    		if (FlxG.renderTile)
    		{
    			return frontFrames;
    		}
    		return null;
    	}
    function get_percent():Float
    	{
    		if (value > max)
    		{
    			return _maxPercent;
    		}

    		return Math.floor(((value - min) / range) * _maxPercent);
    	}
    function get_value():Float
    	{
    		#if neko
    		if (value == null)
    		{
    			value = min;
    		}
    		#end

    		return value;
    	}
    public function new(x:Float = 0, y:Float = 0, ?direction:FlxBarFillDirection, width:Int = 100, height:Int = 10, ?parentRef:Dynamic, variable:String = "",
    			min:Float = 0, max:Float = 100, showBorder:Bool = false)
    	{
    		super(x, y);

    		direction = (direction == null) ? FlxBarFillDirection.LEFT_TO_RIGHT : direction;

    		barWidth = width;
    		barHeight = height;

    		_filledBarPoint = new Point();
    		_filledBarRect = new Rectangle();
    		if (FlxG.renderBlit)
    		{
    			_zeroOffset = new Point();
    			_emptyBarRect = new Rectangle();
    			makeGraphic(width, height, FlxColor.TRANSPARENT, true);
    		}
    		else
    		{
    			_filledFlxRect = FlxRect.get();
    		}

    		if (parentRef != null)
    		{
    			parent = parentRef;
    			parentVariable = variable;
    		}

    		fillDirection = direction;
    		createFilledBar(0xff005100, 0xff00F400, showBorder);
    		setRange(min, max);
    	}
    public function setCallbacks(onEmpty:Void->Void, onFilled:Void->Void, killOnEmpty:Bool = false):Void
    	{
    		emptyCallback = (onEmpty != null) ? onEmpty : emptyCallback;
    		filledCallback = (onFilled != null) ? onFilled : filledCallback;
    		this.killOnEmpty = killOnEmpty;
    	}
    public function setParent(parentRef:Dynamic, variable:String, track:Bool = false, offsetX:Int = 0, offsetY:Int = 0):Void
    	{
    		parent = parentRef;
    		parentVariable = variable;

    		if (track)
    		{
    			trackParent(offsetX, offsetY);
    		}

    		updateValueFromParent();
    	}
    public function setRange(min:Float, max:Float):Void
    	{
    		if (max <= min)
    		{
    			throw "FlxBar: max cannot be less than or equal to min";
    			return;
    		}

    		this.min = min;
    		this.max = max;
    		this.range = max - min;
    		this.pct = range / _maxPercent;

    		pxPerPercent = (_fillHorizontal) ? (barWidth / _maxPercent) : (barHeight / _maxPercent);

    		if (!Math.isNaN(value))
    		{
    			value = Math.max(min, Math.min(value, max));
    		}
    		else
    		{
    			value = min;
    		}
    	}
    function set_backFrames(value:FlxImageFrame):FlxImageFrame
    	{
    		if (FlxG.renderTile)
    		{
    			frames = value;
    		}
    		else
    		{
    			createImageEmptyBar(value.frame.paint());
    		}
    		return value;
    	}
    function set_fillDirection(direction:FlxBarFillDirection):FlxBarFillDirection
    	{
    		fillDirection = direction;

    		switch (direction)
    		{
    			case LEFT_TO_RIGHT, RIGHT_TO_LEFT, HORIZONTAL_INSIDE_OUT, HORIZONTAL_OUTSIDE_IN:
    				_fillHorizontal = true;

    			case TOP_TO_BOTTOM, BOTTOM_TO_TOP, VERTICAL_INSIDE_OUT, VERTICAL_OUTSIDE_IN:
    				_fillHorizontal = false;
    		}

    		if (range > 0)
    			updateBar();

    		return fillDirection;
    	}
    function set_frontFrames(value:FlxImageFrame):FlxImageFrame
    	{
    		if (FlxG.renderTile)
    		{
    			if (value != null)
    				value.parent.incrementUseCount();

    			if (frontFrames != null)
    				frontFrames.parent.decrementUseCount();

    			frontFrames = value;
    			_frontFrame = (value != null) ? value.frame.copyTo(_frontFrame) : FlxDestroyUtil.destroy(_frontFrame);
    		}
    		else
    		{
    			createImageFilledBar(value.frame.paint());
    		}
    		return value;
    	}
    function set_numDivisions(newValue:Int):Int
    	{
    		numDivisions = (newValue > 0) ? newValue : 100;
    		updateFilledBar();
    		return newValue;
    	}
    function set_percent(newPct:Float):Float
    	{
    		if (newPct >= 0 && newPct <= _maxPercent)
    		{
    			value = pct * newPct;
    		}
    		return newPct;
    	}
    override function set_pixels(pixels:BitmapData):BitmapData
    	{
    		if (FlxG.renderTile)
    		{
    			return pixels; // hack
    		}
    		else
    		{
    			return super.set_pixels(pixels);
    		}
    	}
    function set_value(newValue:Float):Float
    	{
    		value = Math.max(min, Math.min(newValue, max));

    		if (value == min && emptyCallback != null)
    		{
    			emptyCallback();
    		}

    		if (value == max && filledCallback != null)
    		{
    			filledCallback();
    		}

    		if (value == min && killOnEmpty)
    		{
    			kill();
    		}

    		updateBar();
    		return newValue;
    	}
    public function stopTrackingParent(posX:Int, posY:Int):Void
    	{
    		fixedPosition = true;
    		x = posX;
    		y = posY;
    	}
    override public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("min", min),
    			LabelValuePair.weak("max", max),
    			LabelValuePair.weak("range", range),
    			LabelValuePair.weak("%", pct),
    			LabelValuePair.weak("px/%", pxPerPercent),
    			LabelValuePair.weak("value", value)
    		]);
    	}
    public function trackParent(offsetX:Int, offsetY:Int):Void
    	{
    		fixedPosition = false;
    		positionOffset = FlxPoint.get(offsetX, offsetY);

    		if (Reflect.hasField(parent, "scrollFactor"))
    		{
    			scrollFactor.x = parent.scrollFactor.x;
    			scrollFactor.y = parent.scrollFactor.y;
    		}
    	}
    override public function update(elapsed:Float):Void
    	{
    		if (parent != null)
    		{
    			if (Reflect.getProperty(parent, parentVariable) != value)
    			{
    				updateValueFromParent();
    			}

    			if (!fixedPosition)
    			{
    				x = parent.x + positionOffset.x;
    				y = parent.y + positionOffset.y;
    			}
    		}

    		super.update(elapsed);
    	}
    public function updateBar():Void
    	{
    		updateEmptyBar();
    		updateFilledBar();
    	}
    public function updateEmptyBar():Void
    	{
    		if (FlxG.renderBlit)
    		{
    			pixels.copyPixels(_emptyBar, _emptyBarRect, _zeroOffset);
    			dirty = true;
    		}
    	}
    public function updateFilledBar():Void
    	{
    		_filledBarRect.setTo(0, 0, barWidth, barHeight);
    		_filledBarPoint.setTo(0, 0);

    		var fraction:Float = (value - min) / range;
    		var percent:Float = fraction * _maxPercent;
    		var maxScale:Float = (_fillHorizontal) ? barWidth : barHeight;
    		var scaleInterval:Float = maxScale / numDivisions;
    		var interval:Float = Math.round(Std.int(fraction * maxScale / scaleInterval) * scaleInterval);

    		if (_fillHorizontal)
    		{
    			_filledBarRect.width = Std.int(interval);
    		}
    		else
    		{
    			_filledBarRect.height = Std.int(interval);
    		}

    		if (percent > 0)
    		{
    			switch (fillDirection)
    			{
    				case LEFT_TO_RIGHT, TOP_TO_BOTTOM:
    				//	Already handled above

    				case BOTTOM_TO_TOP:
    					_filledBarRect.y = barHeight - _filledBarRect.height;
    					_filledBarPoint.y = barHeight - _filledBarRect.height;

    				case RIGHT_TO_LEFT:
    					_filledBarRect.x = barWidth - _filledBarRect.width;
    					_filledBarPoint.x = barWidth - _filledBarRect.width;

    				case HORIZONTAL_INSIDE_OUT:
    					_filledBarRect.x = Std.int((barWidth / 2) - (_filledBarRect.width / 2));
    					_filledBarPoint.x = Std.int((barWidth / 2) - (_filledBarRect.width / 2));

    				case HORIZONTAL_OUTSIDE_IN:
    					_filledBarRect.width = Std.int(maxScale - interval);
    					_filledBarPoint.x = Std.int((barWidth - _filledBarRect.width) / 2);

    				case VERTICAL_INSIDE_OUT:
    					_filledBarRect.y = Std.int((barHeight / 2) - (_filledBarRect.height / 2));
    					_filledBarPoint.y = Std.int((barHeight / 2) - (_filledBarRect.height / 2));

    				case VERTICAL_OUTSIDE_IN:
    					_filledBarRect.height = Std.int(maxScale - interval);
    					_filledBarPoint.y = Std.int((barHeight - _filledBarRect.height) / 2);
    			}

    			if (FlxG.renderBlit)
    			{
    				pixels.copyPixels(_filledBar, _filledBarRect, _filledBarPoint, null, null, true);
    			}
    			else
    			{
    				if (frontFrames != null)
    				{
    					_filledFlxRect.copyFromFlash(_filledBarRect).round();
    					if (Std.int(percent) > 0)
    					{
    						_frontFrame = frontFrames.frame.clipTo(_filledFlxRect, _frontFrame);
    					}
    				}
    			}
    		}

    		if (FlxG.renderBlit)
    		{
    			dirty = true;
    		}
    	}
    function updateValueFromParent():Void
    	{
    		value = Reflect.getProperty(parent, parentVariable);
    	}
}
