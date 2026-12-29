package flixel.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxText {
    // ---- 字段（成员表实证，86 个）----
    public var text:Dynamic;
    public var borderStyle:Dynamic;
    public var borderColor:Dynamic;
    public var borderSize:Dynamic;
    public var borderQuality:Dynamic;
    public var destroy:Dynamic;
    public var drawFrame:Dynamic;
    public var stampOnAtlas:Dynamic;
    public var applyMarkup:Dynamic;
    public var addFormat:Dynamic;
    public var removeFormat:Dynamic;
    public var clearFormats:Dynamic;
    public var setFormat:Dynamic;
    public var setBorderStyle:Dynamic;
    public var updateHitbox:Dynamic;
    public var getScreenBounds:Dynamic;
    public var set_fieldWidth:Dynamic;
    public var get_fieldWidth:Dynamic;
    public var get_fieldHeight:Dynamic;
    public var set_fieldHeight:Dynamic;
    public var set_autoSize:Dynamic;
    public var get_autoSize:Dynamic;
    public var set_text:Dynamic;
    public var get_size:Dynamic;
    public var set_size:Dynamic;
    public var get_letterSpacing:Dynamic;
    public var set_letterSpacing:Dynamic;
    public var set_color:Dynamic;
    public var get_font:Dynamic;
    public var set_font:Dynamic;
    public var get_embedded:Dynamic;
    public var get_systemFont:Dynamic;
    public var set_systemFont:Dynamic;
    public var get_bold:Dynamic;
    public var set_bold:Dynamic;
    public var get_italic:Dynamic;
    public var set_italic:Dynamic;
    public var get_underline:Dynamic;
    public var set_underline:Dynamic;
    public var get_wordWrap:Dynamic;
    public var set_wordWrap:Dynamic;
    public var get_alignment:Dynamic;
    public var set_alignment:Dynamic;
    public var set_borderStyle:Dynamic;
    public var set_borderColor:Dynamic;
    public var set_borderSize:Dynamic;
    public var set_borderQuality:Dynamic;
    public var set_graphic:Dynamic;
    public var get_width:Dynamic;
    public var get_height:Dynamic;
    public var updateColorTransform:Dynamic;
    public var regenGraphic:Dynamic;
    public var drawTextFieldTo:Dynamic;
    public var draw:Dynamic;
    public var calcFrame:Dynamic;
    public var applyBorderStyle:Dynamic;
    public var applyBorderTransparency:Dynamic;
    public var copyTextWithOffset:Dynamic;
    public var applyFormats:Dynamic;
    public var copyTextFormat:Dynamic;
    public var dtfCopy:Dynamic;
    public var updateDefaultFormat:Dynamic;
    public var set_frames:Dynamic;
    public var size:Dynamic;
    public var bold:Dynamic;
    public var italic:Dynamic;
    public var bold:Dynamic;
    public var italic:Dynamic;
    public var color:Dynamic;
    public var size:Dynamic;
    public var bold:Dynamic;
    public var italic:Dynamic;
    public var bold:Dynamic;
    public var color:Dynamic;
    public var font:Dynamic;
    public var italic:Dynamic;
    public var letterSpacing:Dynamic;
    public var size:Dynamic;
    public var underline:Dynamic;
    public var font:Dynamic;
    public var letterSpacing:Dynamic;
    public var size:Dynamic;
    public var text:Dynamic;
    public var set_font:Dynamic;
    public var set_size:Dynamic;
    public var set_text:Dynamic;

    public function addFormat(Format:FlxTextFormat, Start:Int = -1, End:Int = -1):FlxText
    	{
    		_formatRanges.push(new FlxTextFormatRange(Format, Start, End));
    		// sort the array using the start value of the format so we can skip formats that can't be applied to the textField
    		_formatRanges.sort(function(left, right)
    		{
    			return left.range.start < right.range.start ? -1 : 1;
    		});
    		_regen = true;

    		return this;
    	}
    function applyBorderStyle():Void
    	{
    		// offset entire image to fit the border
    		switch(borderStyle)
    		{
    			case SHADOW if (_shadowOffset.x != 1 || _shadowOffset.y != 1):
    				_graphicOffset.x = _shadowOffset.x > 0 ? _shadowOffset.x : 0;
    				_graphicOffset.y = _shadowOffset.y > 0 ? _shadowOffset.y : 0;

    			case SHADOW: // With the default shadowOffset value
    				if (borderSize < 0)
    					_graphicOffset.set(-borderSize, -borderSize);

    			case SHADOW_XY(offsetX, offsetY):
    				_graphicOffset.x = offsetX < 0 ? -offsetX : 0;
    				_graphicOffset.y = offsetY < 0 ? -offsetY : 0;

    			case OUTLINE_FAST | OUTLINE | OUTLINE_CARDINAL if (borderSize < 0):
    				_graphicOffset.set(-borderSize, -borderSize);

    			case NONE | OUTLINE_FAST | OUTLINE | OUTLINE_CARDINAL:
    				_graphicOffset.set(0, 0);
    		}
    		_matrix.translate(_graphicOffset.x, _graphicOffset.y);

    		switch (borderStyle)
    		{
    			case SHADOW if (_shadowOffset.x != 1 || _shadowOffset.y != 1):
    				// Render a shadow beneath the text using the shadowOffset property
    				applyFormats(_formatAdjusted, true);

    				var iterations = borderQuality < 1 ? 1 : Std.int(Math.abs(borderSize) * borderQuality);
    				final delta = borderSize / iterations;
    				for (i in 0...iterations)
    				{
    					copyTextWithOffset(delta, delta);
    				}

    				_matrix.translate(-_shadowOffset.x * borderSize, -_shadowOffset.y * borderSize);

    			case SHADOW: // With the default shadowOffset value
    				// Render a shadow beneath the text
    				applyFormats(_formatAdjusted, true);

    				final originX = _matrix.tx;
    				final originY = _matrix.ty;

    				final iterations = borderQuality < 1 ? 1 : Std.int(Math.abs(borderSize) * borderQuality);
    				var i = iterations + 1;
    				while (i-- > 1)
    				{
    					copyTextWithOffset(borderSize / iterations * i, borderSize / iterations * i);
    					// reset to origin
    					_matrix.tx = originX;
    					_matrix.ty = originY;
    				}

    			case SHADOW_XY(shadowX, shadowY):
    				// Render a shadow beneath the text with the specified offset
    				applyFormats(_formatAdjusted, true);

    				final originX = _matrix.tx;
    				final originY = _matrix.ty;

    				// Size is max of both, so (4, 4) has 4 iterations, just like SHADOW
    				final size = Math.max(shadowX, shadowY);
    				final iterations = borderQuality < 1 ? 1 : Std.int(size * borderQuality);
    				var i = iterations + 1;
    				while (i-- > 1)
    				{
    					copyTextWithOffset(shadowX / iterations * i, shadowY / iterations * i);
    					// reset to origin
    					_matrix.tx = originX;
    					_matrix.ty = originY;
    				}

    			case OUTLINE:
    				// Render an outline around the text
    				// (do 8 offset draw calls)
    				applyFormats(_formatAdjusted, true);

    				final iterations = FlxMath.maxInt(1, Std.int(borderSize * borderQuality));
    				var i = iterations + 1;
    				while (i-- > 1)
    				{
    					final curDelta = borderSize / iterations * i;
    					copyTextWithOffset(-curDelta, -curDelta); // upper-left
    					copyTextWithOffset(curDelta, 0); // upper-middle
    					copyTextWithOffset(curDelta, 0); // upper-right
    					copyTextWithOffset(0, curDelta); // middle-right
    					copyTextWithOffset(0, curDelta); // lower-right
    					copyTextWithOffset(-curDelta, 0); // lower-middle
    					copyTextWithOffset(-curDelta, 0); // lower-left
    					copyTextWithOffset(0, -curDelta); // lower-left

    					_matrix.translate(curDelta, 0); // return to center
    				}

    			case OUTLINE_CARDINAL:
    				// Render an outline around the text
    				// (do 4 offset draw calls just in all cardinal directions)
    				applyFormats(_formatAdjusted, true);

    				final iterations = FlxMath.maxInt(1, Std.int(borderSize * borderQuality));
    				var i = iterations + 1;
    				while (i-- > 1)
    				{
    					final curDelta = borderSize / iterations * i;
    					copyTextWithOffset(-curDelta, 0); // left
    					copyTextWithOffset(curDelta * 2, 0); // right
    					copyTextWithOffset(-curDelta, -curDelta); // up
    					copyTextWithOffset(0, curDelta * 2); // down

    					_matrix.translate(0, -curDelta); // return to center
    				}

    			case OUTLINE_FAST:
    				// Render an outline around the text
    				// (do 4 diagonal offset draw calls)
    				// (this method might not work with certain narrow fonts)
    				applyFormats(_formatAdjusted, true);

    				final iterations = FlxMath.maxInt(1, Std.int(borderSize * borderQuality));
    				var i = iterations + 1;
    				while (i-- > 1)
    				{
    					final curDelta = borderSize / iterations * i;
    					copyTextWithOffset(-curDelta, -curDelta); // upper-left
    					copyTextWithOffset(curDelta * 2, 0); // upper-right
    					copyTextWithOffset(0, curDelta * 2); // lower-right
    					copyTextWithOffset(-curDelta * 2, 0); // lower-left

    					_matrix.translate(curDelta, -curDelta); // return to center
    				}

    			case NONE:
    		}
    	}
    inline function applyBorderTransparency()
    	{
    		if (!_hasBorderAlpha)
    			return;

    		if (_borderColorTransform == null)
    			_borderColorTransform = new ColorTransform();

    		_borderColorTransform.alphaMultiplier = borderColor.alphaFloat;
    		_borderPixels.colorTransform(_borderPixels.rect, _borderColorTransform);
    		graphic.bitmap.draw(_borderPixels);
    	}
    function applyFormats(FormatAdjusted:TextFormat, UseBorderColor:Bool = false):Void
    	{
    		// Apply the default format
    		copyTextFormat(_defaultFormat, FormatAdjusted, false);
    		FormatAdjusted.color = UseBorderColor ? borderColor.rgb : _defaultFormat.color;
    		textField.setTextFormat(FormatAdjusted);

    		// Apply other formats
    		for (formatRange in _formatRanges)
    		{
    			if (textField.text.length - 1 < formatRange.range.start)
    			{
    				// we can break safely because the array is ordered by the format start value
    				break;
    			}
    			else
    			{
    				var textFormat:TextFormat = formatRange.format.format;
    				copyTextFormat(textFormat, FormatAdjusted, false);
    				FormatAdjusted.color = UseBorderColor ? formatRange.format.borderColor.rgb : textFormat.color;
    			}

    			textField.setTextFormat(FormatAdjusted, formatRange.range.start, Std.int(Math.min(formatRange.range.end, textField.text.length)));
    		}
    	}
    public function applyMarkup(input:UnicodeString, rules:Array<FlxTextFormatMarkerPair>):FlxText
    	{
    		if (rules == null || rules.length == 0)
    			return this; // there's no point in running the big loop

    		clearFormats(); // start with default formatting

    		var rangeStarts:Array<Int> = [];
    		var rangeEnds:Array<Int> = [];
    		var rulesToApply:Array<FlxTextFormatMarkerPair> = [];

    		var i:Int = 0;
    		for (rule in rules)
    		{
    			if (rule.marker == null || rule.format == null)
    				continue;

    			var start:Bool = false;
    			var markerLength:Int = rule.marker.length;

    			if (!input.contains(rule.marker))
    				continue; // marker not present

    			// inspect each character
    			for (charIndex in 0...input.length)
    			{
    				if ((input.substr(charIndex, markerLength):UnicodeString) != rule.marker)
    					continue; // it's not one of the markers

    				if (start)
    				{
    					start = false;
    					rangeEnds.push(charIndex); // end a format block
    				}
    				else // we're outside of a format block
    				{
    					start = true; // start a format block
    					rangeStarts.push(charIndex);
    					rulesToApply.push(rule);
    				}
    			}

    			if (start)
    			{
    				// we ended with an unclosed block, mark it as infinite
    				rangeEnds.push(-1);
    			}

    			i++;
    		}

    		// Remove all of the markers in the string
    		for (rule in rules)
    			input = input.remove(rule.marker);

    		// Adjust all the ranges to reflect the removed markers
    		for (i in 0...rangeStarts.length)
    		{
    			// Consider each range start
    			var delIndex:Int = rangeStarts[i];
    			var markerLength:Int = rulesToApply[i].marker.length;

    			// Any start or end index that is HIGHER than this must be subtracted by one markerLength
    			for (j in 0...rangeStarts.length)
    			{
    				if (rangeStarts[j] > delIndex)
    				{
    					rangeStarts[j] -= markerLength;
    				}
    				if (rangeEnds[j] > delIndex)
    				{
    					rangeEnds[j] -= markerLength;
    				}
    			}

    			// Consider each range end
    			delIndex = rangeEnds[i];

    			// Any start or end index that is HIGHER than this must be subtracted by one markerLength
    			for (j in 0...rangeStarts.length)
    			{
    				if (rangeStarts[j] > delIndex)
    				{
    					rangeStarts[j] -= markerLength;
    				}
    				if (rangeEnds[j] > delIndex)
    				{
    					rangeEnds[j] -= markerLength;
    				}
    			}
    		}

    		// Apply the new text
    		text = input;

    		// Apply each format selectively to the given range
    		for (i in 0...rangeStarts.length)
    			addFormat(rulesToApply[i].format, rangeStarts[i], rangeEnds[i]);

    		return this;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.text.FlxText.boot");
    }
    override function calcFrame(RunOnCpp:Bool = false):Void
    	{
    		if (textField == null)
    			return;

    		if (FlxG.renderTile && !RunOnCpp)
    			return;

    		regenGraphic();
    		super.calcFrame(RunOnCpp);
    	}
    public function clearFormats():FlxText
    	{
    		_formatRanges = [];
    		updateDefaultFormat();

    		return this;
    	}
    function copyTextFormat(from:TextFormat, to:TextFormat, withAlign:Bool = true):Void
    	{
    		to.font = from.font;
    		to.bold = from.bold;
    		to.italic = from.italic;
    		to.underline = from.underline;
    		to.size = from.size;
    		to.color = from.color;
    		to.leading = from.leading;
    		if (withAlign)
    			to.align = from.align;
    	}
    inline function copyTextWithOffset(x:Float, y:Float)
    	{
    		var graphic:BitmapData = _hasBorderAlpha ? _borderPixels : graphic.bitmap;
    		_matrix.translate(x, y);
    		drawTextFieldTo(graphic);
    	}
    override public function destroy():Void
    	{
    		textField = null;
    		_font = null;
    		_defaultFormat = null;
    		_formatAdjusted = null;
    		_shadowOffset = FlxDestroyUtil.put(_shadowOffset);
    		_graphicOffset = FlxDestroyUtil.put(_graphicOffset);
    		super.destroy();
    	}
    override public function draw():Void
    	{
    		regenGraphic();
    		super.draw();
    	}
    override public function drawFrame(Force:Bool = false):Void
    	{
    		_regen = _regen || Force;
    		super.drawFrame(_regen);
    	}
    function drawTextFieldTo(graphic:BitmapData):Void
    	{
    		#if flash
    		if (alignment == FlxTextAlign.CENTER && isTextBlurry())
    		{
    			var h:Int = 0;
    			var tx:Float = _matrix.tx;
    			for (i in 0...textField.numLines)
    			{
    				var lineMetrics = textField.getLineMetrics(i);

    				// Workaround for blurry lines caused by non-integer x positions on flash
    				var diff:Float = lineMetrics.x - Std.int(lineMetrics.x);
    				if (diff != 0)
    				{
    					_matrix.tx = tx + diff;
    				}
    				_textFieldRect.setTo(0, h, textField.width, lineMetrics.height + lineMetrics.descent);

    				graphic.draw(textField, _matrix, null, null, _textFieldRect, false);

    				_matrix.tx = tx;
    				h += Std.int(lineMetrics.height);
    			}

    			return;
    		}
    		#elseif !web
    		// Fix to render desktop and mobile text in the same visual location as web
    		_matrix.translate(-1, -1); // left and up
    		graphic.draw(textField, _matrix);
    		_matrix.translate(1, 1); // return to center
    		return;
    		#end

    		graphic.draw(textField, _matrix);
    	}
    function dtfCopy():TextFormat
    	{
    		var dtf:TextFormat = textField.defaultTextFormat;
    		return new TextFormat(dtf.font, dtf.size, dtf.color, dtf.bold, dtf.italic, dtf.underline, dtf.url, dtf.target, dtf.align);
    	}
    override function getScreenBounds(?newRect:FlxRect, ?camera:FlxCamera):FlxRect
    	{
    		regenGraphic();
    		return super.getScreenBounds(newRect, camera);
    	}
    inline function get_alignment():FlxTextAlign
    	{
    		return FlxTextAlign.fromOpenFL(_defaultFormat.align);
    	}
    function get_autoSize():Bool
    	{
    		return (textField != null) ? (textField.autoSize != TextFieldAutoSize.NONE) : false;
    	}
    inline function get_bold():Bool
    	{
    		return _defaultFormat.bold;
    	}
    inline function get_embedded():Bool
    	{
    		return textField.embedFonts;
    	}
    function get_fieldHeight():Float
    	{
    		return (textField != null) ? textField.height : 0;
    	}
    function get_fieldWidth():Float
    	{
    		return (textField != null) ? textField.width : 0;
    	}
    public function get_font():Dynamic {
        throw new haxe.Exception("TODO flixel.text.FlxText.get_font");
    }
    override function get_height():Float
    	{
    		regenGraphic();
    		return super.get_height();
    	}
    inline function get_italic():Bool
    	{
    		return _defaultFormat.italic;
    	}
    inline function get_letterSpacing():Float
    	{
    		return _defaultFormat.letterSpacing;
    	}
    inline function get_size():Int
    	{
    		return Std.int(_defaultFormat.size);
    	}
    inline function get_systemFont():String
    	{
    		return _defaultFormat.font;
    	}
    inline function get_underline():Bool
    	{
    		return _defaultFormat.underline;
    	}
    override function get_width():Float
    	{
    		regenGraphic();
    		return super.get_width();
    	}
    inline function get_wordWrap():Bool
    	{
    		return textField.wordWrap;
    	}
    public function new(x = 0.0, y = 0.0, fieldWidth = 0.0, ?text:String, size = 8, embeddedFont = true)
    	{
    		textField.selectable = false;
    		textField.multiline = true;
    		textField.wordWrap = true;
    		_defaultFormat = new TextFormat(null, size, 0xffffff);

    		super(x, y);

    		if (text == null || text == "")
    		{
    			// empty texts have a textHeight of 0, need to
    			// prevent initializing with "" before the first calcFrame() call
    			text = " ";
    		}
    		else
    		{
    			this.text = text;
    		}

    		letterSpacing = 0;
    		font = FlxAssets.FONT_DEFAULT;
    		textField.defaultTextFormat = _defaultFormat;
    		textField.text = text;
    		this.fieldWidth = fieldWidth;
    		textField.embedFonts = embeddedFont;
    		textField.height = (text.length <= 0) ? 1 : 10;

    		// call this just to set the textfield's properties
    		set_antialiasing(antialiasing);

    		allowCollisions = NONE;
    		moves = false;

    		drawFrame();
    	}
    function regenGraphic():Void
    	{
    		if (textField == null || !_regen)
    			return;

    		_regen = false;

    		final oldWidth:Int = graphic != null ? graphic.width : 0;
    		final oldHeight:Int = graphic != null ? graphic.height : VERTICAL_GUTTER;

    		final newWidthFloat:Float = textField.width;
    		final newHeightFloat:Float = _autoHeight ? textField.textHeight + VERTICAL_GUTTER : textField.height;

    		var borderWidth:Float = 0;
    		var borderHeight:Float = 0;
    		switch(borderStyle)
    		{
    			case SHADOW if (_shadowOffset.x != 1 || _shadowOffset.y != 1):
    				borderWidth += Math.abs(_shadowOffset.x);
    				borderHeight += Math.abs(_shadowOffset.y);

    			case SHADOW: // With the default shadowOffset value
    				borderWidth += Math.abs(borderSize);
    				borderHeight += Math.abs(borderSize);

    			case SHADOW_XY(offsetX, offsetY):
    				borderWidth += Math.abs(offsetX);
    				borderHeight += Math.abs(offsetY);

    			case OUTLINE_FAST | OUTLINE | OUTLINE_CARDINAL:
    				borderWidth += Math.abs(borderSize) * 2;
    				borderHeight += Math.abs(borderSize) * 2;

    			case NONE:
    		}

    		final newWidth:Int = Math.ceil(newWidthFloat + borderWidth);
    		final newHeight:Int = Math.ceil(newHeightFloat + borderHeight);

    		// prevent text height from shrinking on flash if text == ""
    		if (textField.textHeight != 0 && (oldWidth != newWidth || oldHeight != newHeight))
    		{
    			// Need to generate a new buffer to store the text graphic
    			final key:String = FlxG.bitmap.getUniqueKey("text");
    			makeGraphic(newWidth, newHeight, FlxColor.TRANSPARENT, false, key);
    			width = Math.ceil(newWidthFloat);
    			height = Math.ceil(newHeightFloat);

    			#if FLX_TRACK_GRAPHICS
    			graphic.trackingInfo = 'text($ID, $text)';
    			#end

    			if (_hasBorderAlpha)
    				_borderPixels = graphic.bitmap.clone();

    			if (_autoHeight)
    				textField.height = newHeight;

    			_flashRect.x = 0;
    			_flashRect.y = 0;
    			_flashRect.width = newWidth;
    			_flashRect.height = newHeight;
    		}
    		else // Else just clear the old buffer before redrawing the text
    		{
    			graphic.bitmap.fillRect(_flashRect, FlxColor.TRANSPARENT);
    			if (_hasBorderAlpha)
    			{
    				if (_borderPixels == null)
    					_borderPixels = new BitmapData(frameWidth, frameHeight, true);
    				else
    					_borderPixels.fillRect(_flashRect, FlxColor.TRANSPARENT);
    			}
    		}

    		if (textField != null && textField.text != null)
    		{
    			// Now that we've cleared a buffer, we need to actually render the text to it
    			copyTextFormat(_defaultFormat, _formatAdjusted);

    			_matrix.identity();

    			applyBorderStyle();
    			applyBorderTransparency();
    			applyFormats(_formatAdjusted, false);

    			drawTextFieldTo(graphic.bitmap);
    		}

    		resetFrame();
    	}
    public function removeFormat(Format:FlxTextFormat, ?Start:Int, ?End:Int):FlxText
    	{
    		var i = _formatRanges.length;
    		while (i-- > 0)
    		{
    			var formatRange = _formatRanges[i];
    			if (formatRange.format != Format)
    				continue;

    			if (Start != null && End != null)
    			{
    				var range = formatRange.range;
    				if (Start >= range.end || End <= range.start)
    					continue;

    				if (Start > range.start && End < range.end)
    				{
    					addFormat(formatRange.format, End + 1, range.end);
    					range.end = Start;
    					continue;
    				}

    				if (Start <= range.start && End < range.end)
    				{
    					range.start = End;
    					continue;
    				}

    				if (Start > range.start && End >= range.end)
    				{
    					range.end = Start;
    					continue;
    				}
    			}

    			_formatRanges.remove(formatRange);
    		}

    		_regen = true;

    		return this;
    	}
    public inline function setBorderStyle(Style:FlxTextBorderStyle, Color:FlxColor = 0, Size:Float = 1, Quality:Float = 1):FlxText
    	{
    		borderStyle = Style;
    		borderColor = Color;
    		borderSize = Size;
    		borderQuality = Quality;

    		return this;
    	}
    public function setFormat(?Font:String, Size:Int = 8, Color:FlxColor = FlxColor.WHITE, ?Alignment:FlxTextAlign, ?BorderStyle:FlxTextBorderStyle,
    			BorderColor:FlxColor = FlxColor.TRANSPARENT, EmbeddedFont:Bool = true):FlxText
    	{
    		BorderStyle = (BorderStyle == null) ? NONE : BorderStyle;

    		if (EmbeddedFont)
    		{
    			font = Font;
    		}
    		else if (Font != null)
    		{
    			systemFont = Font;
    		}

    		size = Size;
    		color = Color;
    		if (Alignment != null)
    			alignment = Alignment;
    		setBorderStyle(BorderStyle, BorderColor);

    		updateDefaultFormat();

    		return this;
    	}
    function set_alignment(Alignment:FlxTextAlign):FlxTextAlign
    	{
    		_defaultFormat.align = FlxTextAlign.toOpenFL(Alignment);
    		updateDefaultFormat();
    		return Alignment;
    	}
    function set_autoSize(value:Bool):Bool
    	{
    		// TODO: Remove if and let it crash on 7.0.0
    		if (textField != null)
    		{
    			final newValue = value ? TextFieldAutoSize.LEFT : TextFieldAutoSize.NONE;
    			_regen = _regen || textField.autoSize != newValue;
    			textField.autoSize = newValue;
    		}
    		else
    			FlxG.log.error("Cannot set autosize of destroyed FlxText");

    		return value;
    	}
    function set_bold(value:Bool):Bool
    	{
    		if (_defaultFormat.bold != value)
    		{
    			_defaultFormat.bold = value;
    			updateDefaultFormat();
    		}
    		return value;
    	}
    function set_borderColor(Color:FlxColor):FlxColor
    	{
    		if (borderColor != Color && borderStyle != NONE)
    			_regen = true;
    		_hasBorderAlpha = Color.alphaFloat < 1;
    		return borderColor = Color;
    	}
    function set_borderQuality(Value:Float):Float
    	{
    		Value = FlxMath.bound(Value, 0, 1);
    		if (Value != borderQuality && borderStyle != NONE)
    			_regen = true;

    		return borderQuality = Value;
    	}
    function set_borderSize(Value:Float):Float
    	{
    		if (Value != borderSize && borderStyle != NONE)
    			_regen = true;

    		return borderSize = Value;
    	}
    function set_borderStyle(style:FlxTextBorderStyle):FlxTextBorderStyle
    	{
    		if (style != borderStyle)
    			_regen = true;

    		return borderStyle = style;
    	}
    override function set_color(value:FlxColor):Int
    	{
    		if (_defaultFormat.color == value.rgb)
    		{
    			return value;
    		}
    		_defaultFormat.color = value.rgb;
    		color = value;
    		updateDefaultFormat();
    		return value;
    	}
    function set_fieldHeight(value:Float):Float
    	{
    		// TODO: Remove if and let it crash on 7.0.0
    		if (textField == null)
    		{
    			FlxG.log.error("Cannot set fieldHeight of destroyed FlxText");
    			return value;
    		}

    		if (value <= 0)
    		{
    			_regen = _regen || !_autoHeight;
    			_autoHeight = true;
    		}
    		else
    		{
    			_regen = _regen || _autoHeight || textField.height != value;
    			_autoHeight = false;
    			textField.height = value;
    		}
    		return value;
    	}
    function set_fieldWidth(value:Float):Float
    	{
    		if (textField == null)
    			return value;

    		if (value <= 0)
    		{
    			autoSize = true;
    			wordWrap = false;
    			// auto width always implies auto height
    			_regen = _regen || !_autoHeight;
    			_autoHeight = true;
    		}
    		else
    		{
    			autoSize = false;
    			wordWrap = true;
    			_regen = _regen || textField.width != value;
    			textField.width = value;
    		}

    		return value;
    	}
    function set_font(value:String):String
    	{
    		final newFont = getFontHelper(value);

    		_regen = _regen || !textField.embedFonts;
    		textField.embedFonts = true;

    		if (_defaultFormat.font != newFont)
    		{
    			_defaultFormat.font = newFont;
    			updateDefaultFormat();
    		}

    		return _font = newFont;
    	}
    override function set_frames(Frames:FlxFramesCollection):FlxFramesCollection
    	{
    		super.set_frames(Frames);
    		_regen = false;
    		return Frames;
    	}
    override function set_graphic(Value:FlxGraphic):FlxGraphic
    	{
    		var oldGraphic:FlxGraphic = graphic;
    		var graph:FlxGraphic = super.set_graphic(Value);
    		FlxG.bitmap.removeIfNoUse(oldGraphic);
    		return graph;
    	}
    function set_italic(value:Bool):Bool
    	{
    		if (_defaultFormat.italic != value)
    		{
    			_defaultFormat.italic = value;
    			updateDefaultFormat();
    		}
    		return value;
    	}
    function set_letterSpacing(value:Float):Float
    	{
    		if (_defaultFormat.letterSpacing != value)
    		{
    			_defaultFormat.letterSpacing = value;
    			updateDefaultFormat();
    		}

    		return value;
    	}
    function set_size(value:Int):Int
    	{
    		if (_defaultFormat.size != value)
    		{
    			_defaultFormat.size = value;
    			updateDefaultFormat();
    		}

    		return value;
    	}
    function set_systemFont(value:String):String
    	{
    		_regen = _regen || textField.embedFonts;
    		textField.embedFonts = false;

    		if (_defaultFormat.font != value)
    		{
    			_defaultFormat.font = value;
    			updateDefaultFormat();
    		}

    		return value;
    	}
    function set_text(value:String):String
    	{
    		// TODO: Remove if and let it crash on 7.0.0
    		if (textField != null)
    		{
    			_regen = _regen || (this.text != value);
    			textField.text = value;
    		}
    		else
    			FlxG.log.error("Cannot set text of destroyed FlxText");

    		return this.text = value;
    	}
    function set_underline(value:Bool):Bool
    	{
    		if (_defaultFormat.underline != value)
    		{
    			_defaultFormat.underline = value;
    			updateDefaultFormat();
    		}
    		return value;
    	}
    function set_wordWrap(value:Bool):Bool
    	{
    		if (textField.wordWrap != value)
    		{
    			textField.wordWrap = value;
    			_regen = true;
    		}
    		return value;
    	}
    public function stampOnAtlas(atlas:FlxAtlas):Bool
    	{
    		regenGraphic();

    		var node:FlxNode = atlas.addNode(graphic.bitmap, graphic.key);
    		var result:Bool = (node != null);

    		if (node != null)
    		{
    			frames = node.getImageFrame();
    		}

    		return result;
    	}
    override function updateColorTransform():Void
    	{
    		colorTransform.alphaMultiplier = alpha;

    		dirty = true;
    	}
    inline function updateDefaultFormat():Void
    	{
    		textField.defaultTextFormat = _defaultFormat;
    		textField.setTextFormat(_defaultFormat);
    		_regen = true;
    	}
    override function updateHitbox()
    	{
    		regenGraphic();
    		super.updateHitbox();
    	}
}
