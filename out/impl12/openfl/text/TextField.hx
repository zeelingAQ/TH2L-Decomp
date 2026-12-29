package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TextField {
    // ---- 字段（成员表实证，30 个）----
    public var length:Dynamic;
    public var text:Dynamic;
    public var type:Dynamic;
    public var x:Dynamic;
    public var y:Dynamic;
    public var antiAliasType:Dynamic;
    public var autoSize:Dynamic;
    public var background:Dynamic;
    public var backgroundColor:Dynamic;
    public var border:Dynamic;
    public var borderColor:Dynamic;
    public var bottomScrollV:Dynamic;
    public var caretIndex:Dynamic;
    public var embedFonts:Dynamic;
    public var gridFitType:Dynamic;
    public var height:Dynamic;
    public var maxChars:Dynamic;
    public var maxScrollH:Dynamic;
    public var maxScrollV:Dynamic;
    public var multiline:Dynamic;
    public var numLines:Dynamic;
    public var restrict:Dynamic;
    public var scrollH:Dynamic;
    public var scrollV:Dynamic;
    public var selectable:Dynamic;
    public var sharpness:Dynamic;
    public var textHeight:Dynamic;
    public var textWidth:Dynamic;
    public var width:Dynamic;
    public var wordWrap:Dynamic;

    @:noCompletion private function __allowMouseFocus():Bool
    	{
    		// mouse focus is still allowed when tabEnabled is false
    		// which is different from other interactive objects
    		return mouseEnabled;
    	}
    @:noCompletion private function __caretBeginningOfLine():Void
    	{
    		__caretIndex = getLineOffset(getLineIndexOfChar(__caretIndex));
    	}
    public function __caretBeginningOfNextLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretBeginningOfNextLine");
    }
    public function __caretBeginningOfPreviousLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretBeginningOfPreviousLine");
    }
    public function __caretEndOfLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretEndOfLine");
    }
    @:noCompletion private function __caretNextCharacter():Void
    	{
    		if (__caretIndex < __text.length)
    		{
    			__caretIndex++;
    		}
    	}
    public function __caretNextLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretNextLine");
    }
    @:noCompletion private function __caretPreviousCharacter():Void
    	{
    		if (__caretIndex > 0)
    		{
    			__caretIndex--;
    		}
    	}
    public function __caretPreviousLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretPreviousLine");
    }
    public function __disableInput():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__disableInput");
    }
    public function __dispatch():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__dispatch");
    }
    public function __enableInput():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__enableInput");
    }
    @:noCompletion private inline function __getAdvance(position):Float
    	{
    		#if (js && html5)
    		return position;
    		#else
    		return position.advance.x;
    		#end
    	}
    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getBounds");
    }
    public function getCharBoundaries(charIndex:Int):Rectangle
    	{
    		if (charIndex < 0 || charIndex > __text.length - 1) return null;

    		var rect = new Rectangle();

    		if (__getCharBoundaries(charIndex, rect))
    		{
    			return rect;
    		}
    		else
    		{
    			return null;
    		}
    	}
    public function __getCharIndexOnDifferentLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getCharIndexOnDifferentLine");
    }
    public function __getCursor():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getCursor");
    }
    public function __getGroup():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getGroup");
    }
    public function __getPosition():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getPosition");
    }
    public function __hitTest():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__hitTest");
    }
    public function __hitTestMask():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__hitTestMask");
    }
    public function replaceSelectedText(value:String):Void
    	{
    		__replaceSelectedText(value, false);
    	}
    public function replaceText(beginIndex:Int, endIndex:Int, newText:String):Void
    	{
    		__replaceText(beginIndex, endIndex, newText, false);
    	}
    @:noCompletion private function __startCursorTimer():Void
    	{
    		if (type == INPUT)
    		{
    			if (__inputEnabled)
    			{
    				__cursorTimer = Timer.delay(__startCursorTimer, 600);
    				__showCursor = !__showCursor;
    			}
    			__dirty = true;
    			__setRenderDirty();
    		}
    		else if (selectable)
    		{
    			__dirty = true;
    			__setRenderDirty();
    		}
    	}
    public function __startTextInput():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__startTextInput");
    }
    public function __stopCursorTimer():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__stopCursorTimer");
    }
    public function __stopTextInput():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__stopTextInput");
    }
    public function __updateLayout():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__updateLayout");
    }
    public function __updateMouseDrag():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__updateMouseDrag");
    }
    public function __updateScrollH():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__updateScrollH");
    }
    public function __updateScrollV():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__updateScrollV");
    }
    public function __updateText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__updateText");
    }
    @:noCompletion private function __updateTransforms(overrideTransform:Matrix = null):Void
    	{
    		this.__updateTransforms(overrideTransform);
    		__renderTransform.__translateTransformed(__offsetX, __offsetY);
    	}
    public function appendText(text:String):Void
    	{
    		if (text == null || text == "") return;

    		__dirty = true;
    		__layoutDirty = true;
    		__setRenderDirty();

    		__updateText(__text + text);

    		__textEngine.textFormatRanges[__textEngine.textFormatRanges.length - 1].end = __text.length;

    		__selectionIndex = __caretIndex = __text.length;
    		__scrollToCaret = true;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.boot");
    }
    public function getCharBoundaries(charIndex:Int):Rectangle
    	{
    		if (charIndex < 0 || charIndex > __text.length - 1) return null;

    		var rect = new Rectangle();

    		if (__getCharBoundaries(charIndex, rect))
    		{
    			return rect;
    		}
    		else
    		{
    			return null;
    		}
    	}
    public function getCharIndexAtPoint(x:Float, y:Float):Int
    	{
    		if (x <= 2 || x > width + 4 || y <= 0 || y > height + 4) return -1;

    		__updateLayout();

    		x += scrollH;

    		for (i in 0...scrollV - 1)
    		{
    			y += __textEngine.lineHeights[i];
    		}

    		for (group in __textEngine.layoutGroups)
    		{
    			if (y >= group.offsetY && y <= group.offsetY + group.height)
    			{
    				if (x >= group.offsetX && x <= group.offsetX + group.width)
    				{
    					var advance = 0.0;

    					for (i in 0...group.positions.length)
    					{
    						advance += group.getAdvance(i);

    						if (x <= group.offsetX + advance)
    						{
    							return group.startIndex + i;
    						}
    					}

    					return group.endIndex;
    				}
    			}
    		}

    		return -1;
    	}
    public function getFirstCharInParagraph(charIndex:Int):Int
    	{
    		if (charIndex < 0 || charIndex > text.length) return -1;
    		if (__textEngine.lineBreaks.length == 0) return 0;

    		for (i in 0...__textEngine.lineBreaks.length)
    		{
    			if (charIndex <= __textEngine.lineBreaks[i])
    			{
    				return i == 0 ? 0 : __textEngine.lineBreaks[i - 1] + 1;
    			}
    		}

    		return __textEngine.lineBreaks[__textEngine.lineBreaks.length - 1] + 1;
    	}
    public function getLineIndexAtPoint(x:Float, y:Float):Int
    	{
    		__updateLayout();

    		if (x <= 2 || x > width + 4 || y <= 0 || y > height + 4) return -1;

    		for (i in 0...scrollV - 1)
    		{
    			y += __textEngine.lineHeights[i];
    		}

    		for (group in __textEngine.layoutGroups)
    		{
    			if (y >= group.offsetY && y <= group.offsetY + group.height)
    			{
    				return group.lineIndex;
    			}
    		}

    		return -1;
    	}
    public function getLineIndexOfChar(charIndex:Int):Int
    	{
    		if (charIndex < 0 || charIndex > __text.length) return -1;

    		__updateLayout();

    		for (group in __textEngine.layoutGroups)
    		{
    			if (group.startIndex <= charIndex && group.endIndex >= charIndex)
    			{
    				return group.lineIndex;
    			}
    		}

    		return -1;
    	}
    public function getLineLength(lineIndex:Int):Int
    	{
    		__updateLayout();

    		if (lineIndex < 0 || lineIndex > __textEngine.numLines - 1) return 0;

    		var startIndex = -1;
    		var endIndex = -1;

    		for (group in __textEngine.layoutGroups)
    		{
    			if (group.lineIndex == lineIndex)
    			{
    				if (startIndex == -1) startIndex = group.startIndex;
    			}
    			else if (group.lineIndex == lineIndex + 1)
    			{
    				endIndex = group.startIndex;
    				break;
    			}
    		}

    		if (endIndex == -1) endIndex = __text.length;
    		return endIndex - startIndex;
    	}
    public function getLineMetrics(lineIndex:Int):TextLineMetrics
    	{
    		__updateLayout();

    		var ascender = __textEngine.lineAscents[lineIndex];
    		var descender = __textEngine.lineDescents[lineIndex];
    		var leading = __textEngine.lineLeadings[lineIndex];
    		var lineHeight = __textEngine.lineHeights[lineIndex];
    		var lineWidth = __textEngine.lineWidths[lineIndex];

    		// TODO: Handle START and END based on language (don't assume LTR)

    		var rightMargin = __textFormat.rightMargin != null ? __textFormat.rightMargin : 0;
    		var margin = switch (__textFormat.align)
    		{
    			case LEFT, JUSTIFY, START: 2;
    			case RIGHT, END: (__textEngine.width - rightMargin - lineWidth) - 2;
    			case CENTER: (__textEngine.width - rightMargin - lineWidth) / 2;
    		}

    		return new TextLineMetrics(margin, lineWidth, lineHeight, ascender, descender, leading);
    	}
    public function getLineOffset(lineIndex:Int):Int
    	{
    		__updateLayout();

    		if (lineIndex < 0)
    		{
    			throw new RangeError();
    		}
    		if (lineIndex > __textEngine.numLines - 1) return -1;

    		for (group in __textEngine.layoutGroups)
    		{
    			if (group.lineIndex == lineIndex)
    			{
    				return group.startIndex;
    			}
    		}

    		return 0;
    	}
    public function getLineText(lineIndex:Int):String
    	{
    		__updateLayout();

    		if (lineIndex < 0)
    		{
    			throw new RangeError();
    		}
    		if (lineIndex > __textEngine.numLines - 1) return null;

    		var startIndex = -1;
    		var endIndex = -1;

    		for (group in __textEngine.layoutGroups)
    		{
    			if (group.lineIndex == lineIndex)
    			{
    				if (startIndex == -1) startIndex = group.startIndex;
    			}
    			else if (group.lineIndex == lineIndex + 1)
    			{
    				endIndex = group.startIndex;
    				break;
    			}
    		}

    		if (endIndex == -1) endIndex = __text.length;

    		return __textEngine.text.substring(startIndex, endIndex);
    	}
    public function getParagraphLength(charIndex:Int):Int
    	{
    		if (charIndex < 0 || charIndex > text.length) return -1;

    		var startIndex = getFirstCharInParagraph(charIndex);

    		if (charIndex >= text.length) return text.length - startIndex + 1;

    		var endIndex = __textEngine.getLineBreakIndex(charIndex) + 1;

    		if (endIndex == 0) endIndex = __text.length;
    		return endIndex - startIndex;
    	}
    public function getTextFormat(beginIndex:Int = -1, endIndex:Int = -1):TextFormat
    	{
    		var format:TextFormat = null;

    		if (beginIndex >= text.length || beginIndex < -1 || endIndex > text.length || endIndex < -1)
    			throw new RangeError("The supplied index is out of bounds");

    		if (beginIndex == -1) beginIndex = 0;
    		if (endIndex == -1) endIndex = text.length;

    		if (beginIndex >= endIndex) return new TextFormat();

    		for (group in __textEngine.textFormatRanges)
    		{
    			if ((group.start <= beginIndex && group.end > beginIndex) || (group.start < endIndex && group.end >= endIndex))
    			{
    				if (format == null)
    				{
    					format = group.format.clone();
    				}
    				else
    				{
    					if (group.format.font != format.font) format.font = null;
    					if (group.format.size != format.size) format.size = null;
    					if (group.format.color != format.color) format.color = null;
    					if (group.format.bold != format.bold) format.bold = null;
    					if (group.format.italic != format.italic) format.italic = null;
    					if (group.format.underline != format.underline) format.underline = null;
    					if (group.format.url != format.url) format.url = null;
    					if (group.format.target != format.target) format.target = null;
    					if (group.format.align != format.align) format.align = null;
    					if (group.format.leftMargin != format.leftMargin) format.leftMargin = null;
    					if (group.format.rightMargin != format.rightMargin) format.rightMargin = null;
    					if (group.format.indent != format.indent) format.indent = null;
    					if (group.format.leading != format.leading) format.leading = null;
    					if (group.format.blockIndent != format.blockIndent) format.blockIndent = null;
    					if (group.format.bullet != format.bullet) format.bullet = null;
    					if (group.format.kerning != format.kerning) format.kerning = null;
    					if (group.format.letterSpacing != format.letterSpacing) format.letterSpacing = null;
    					if (group.format.tabStops != format.tabStops) format.tabStops = null;
    				}
    			}
    		}

    		if (format == null) format = new TextFormat();
    		return format;
    	}
    public function get_antiAliasType():Dynamic {
        return antiAliasType;
    }
    public function get_autoSize():Dynamic {
        return autoSize;
    }
    public function get_background():Dynamic {
        return background;
    }
    public function get_backgroundColor():Dynamic {
        return backgroundColor;
    }
    public function get_border():Dynamic {
        return border;
    }
    public function get_borderColor():Dynamic {
        return borderColor;
    }
    public function get_bottomScrollV():Dynamic {
        return bottomScrollV;
    }
    public function get_caretIndex():Dynamic {
        return caretIndex;
    }
    private function get_defaultTextFormat():TextFormat;
    	private function get_displayAsPassword():Bool;
    	private function get_embedFonts():Bool;
    	private function get_gridFitType():GridFitType;
    	private function get_htmlText():String;
    	private function get_length():Int;
    	private function get_maxChars():Int;
    	private function get_maxScrollH():Int;
    	private function get_maxScrollV():Int;
    	private function get_mouseWheelEnabled():Bool;
    	private function get_multiline():Bool;
    	private function get_numLines():Int;
    	private function get_restrict():String;
    	private function get_scrollH():Int;
    	private function get_scrollV():Int;
    	private function get_selectable():Bool;
    	private function get_selectedText():String;
    	private function get_selectionBeginIndex():Int;
    	private function get_selectionEndIndex():Int;
    	private function get_sharpness():Float;
    	private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    private function get_displayAsPassword():Bool;
    	private function get_embedFonts():Bool;
    	private function get_gridFitType():GridFitType;
    	private function get_htmlText():String;
    	private function get_length():Int;
    	private function get_maxChars():Int;
    	private function get_maxScrollH():Int;
    	private function get_maxScrollV():Int;
    	private function get_mouseWheelEnabled():Bool;
    	private function get_multiline():Bool;
    	private function get_numLines():Int;
    	private function get_restrict():String;
    	private function get_scrollH():Int;
    	private function get_scrollV():Int;
    	private function get_selectable():Bool;
    	private function get_selectedText():String;
    	private function get_selectionBeginIndex():Int;
    	private function get_selectionEndIndex():Int;
    	private function get_sharpness():Float;
    	private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function get_embedFonts():Dynamic {
        return embedFonts;
    }
    public function get_gridFitType():Dynamic {
        return gridFitType;
    }
    public function get_height():Dynamic {
        return height;
    }
    private function get_htmlText():String;
    	private function get_length():Int;
    	private function get_maxChars():Int;
    	private function get_maxScrollH():Int;
    	private function get_maxScrollV():Int;
    	private function get_mouseWheelEnabled():Bool;
    	private function get_multiline():Bool;
    	private function get_numLines():Int;
    	private function get_restrict():String;
    	private function get_scrollH():Int;
    	private function get_scrollV():Int;
    	private function get_selectable():Bool;
    	private function get_selectedText():String;
    	private function get_selectionBeginIndex():Int;
    	private function get_selectionEndIndex():Int;
    	private function get_sharpness():Float;
    	private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function get_length():Dynamic {
        return length;
    }
    public function get_maxChars():Dynamic {
        return maxChars;
    }
    public function get_maxScrollH():Dynamic {
        return maxScrollH;
    }
    public function get_maxScrollV():Dynamic {
        return maxScrollV;
    }
    private function get_mouseWheelEnabled():Bool;
    	private function get_multiline():Bool;
    	private function get_numLines():Int;
    	private function get_restrict():String;
    	private function get_scrollH():Int;
    	private function get_scrollV():Int;
    	private function get_selectable():Bool;
    	private function get_selectedText():String;
    	private function get_selectionBeginIndex():Int;
    	private function get_selectionEndIndex():Int;
    	private function get_sharpness():Float;
    	private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function get_multiline():Dynamic {
        return multiline;
    }
    public function get_numLines():Dynamic {
        return numLines;
    }
    public function get_restrict():Dynamic {
        return restrict;
    }
    public function get_scrollH():Dynamic {
        return scrollH;
    }
    public function get_scrollV():Dynamic {
        return scrollV;
    }
    public function get_selectable():Dynamic {
        return selectable;
    }
    private function get_selectionBeginIndex():Int;
    	private function get_selectionEndIndex():Int;
    	private function get_sharpness():Float;
    	private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    private function get_selectionEndIndex():Int;
    	private function get_sharpness():Float;
    	private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function get_sharpness():Dynamic {
        return sharpness;
    }
    private function get_styleSheet():StyleSheet;
    	private function get_text():String;
    	private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    @:noCompletion private function get_tabEnabled():Bool
    	{
    		return (__tabEnabled == null ? __textEngine.type == INPUT : __tabEnabled);
    	}
    public function get_text():Dynamic {
        return text;
    }
    private function get_textColor():UInt;
    	private function get_textHeight():Float;
    	private function get_textInteractionMode():TextInteractionMode;
    	private function get_textWidth():Float;
    	private function get_thickness():Float;
    	private function get_type():TextFieldType;
    	private function get_useRichTextClipboard():Bool;
    	private function get_wordWrap():Bool;
    	private function set_alwaysShowSelection(value:Bool):Bool;
    	private function set_antiAliasType(value:AntiAliasType):AntiAliasType;
    	private function set_autoSize(value:TextFieldAutoSize):TextFieldAutoSize;
    	private function set_background(value:Bool):Bool;
    	private function set_backgroundColor(value:UInt):UInt;
    	private function set_border(value:Bool):Bool;
    	private function set_borderColor(value:UInt):UInt;
    	private function set_condenseWhite(value:Bool):Bool;
    	private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function get_textHeight():Dynamic {
        return textHeight;
    }
    public function get_textWidth():Dynamic {
        return textWidth;
    }
    public function get_type():Dynamic {
        return type;
    }
    public function get_width():Dynamic {
        return width;
    }
    public function get_wordWrap():Dynamic {
        return wordWrap;
    }
    public function get_x():Dynamic {
        return x;
    }
    public function get_y():Dynamic {
        return y;
    }
    public function new()
    	{
    		super();

    		__wordSelection = false;
    		__drawableType = TEXT_FIELD;
    		__caretIndex = 0;
    		__selectionIndex = 0;
    		__displayAsPassword = false;
    		__passwordChar = "*";
    		__graphics = new Graphics(this);
    		#if (js && html5)
    		// Graphics adds an implicit moveTo(0, 0) for HTML Canvas, but we need
    		// an empty command buffer for TextField or it won't render correctly.
    		// calling clear() adds moveTo(0, 0) as the first command again, so just
    		// clear the command buffer directly.
    		__graphics.__commands.clear();
    		#end
    		__textEngine = new TextEngine(this);
    		__layoutDirty = true;
    		__offsetX = 0;
    		__offsetY = 0;
    		__mouseWheelEnabled = true;
    		__text = "";

    		if (__defaultTextFormat == null)
    		{
    			__defaultTextFormat = new TextFormat("Times New Roman", 12, 0x000000, false, false, false, "", "", TextFormatAlign.LEFT, 0, 0, 0, 0);
    			__defaultTextFormat.blockIndent = 0;
    			__defaultTextFormat.bullet = false;
    			__defaultTextFormat.letterSpacing = 0;
    			__defaultTextFormat.kerning = false;
    		}

    		__textFormat = __defaultTextFormat.clone();
    		__textEngine.textFormatRanges.push(new TextFormatRange(__textFormat, 0, 0));

    		addEventListener(MouseEvent.MOUSE_DOWN, this_onMouseDown);
    		addEventListener(FocusEvent.FOCUS_IN, this_onFocusIn);
    		addEventListener(FocusEvent.FOCUS_OUT, this_onFocusOut);
    		addEventListener(KeyboardEvent.KEY_DOWN, this_onKeyDown);
    		addEventListener(MouseEvent.MOUSE_WHEEL, this_onMouseWheel);
    	}
    public function replaceSelectedText(value:String):Void
    	{
    		__replaceSelectedText(value, false);
    	}
    public function replaceText(beginIndex:Int, endIndex:Int, newText:String):Void
    	{
    		__replaceText(beginIndex, endIndex, newText, false);
    	}
    public function setSelection(beginIndex:Int, endIndex:Int):Void
    	{
    		__selectionIndex = beginIndex;
    		__caretIndex = endIndex;

    		__updateScrollV();
    		__updateScrollH();

    		if (stage != null && stage.focus == this)
    		{
    			__stopCursorTimer();
    			// we should call __startCursorTimer() even if type != INPUT or
    			// __inputEnabled is false. if a TextField is selectable, but not
    			// currently accepting input, __startCursorTimer() marks it dirty
    			// to show selection
    			__startCursorTimer();
    		}
    	}
    public function setTextFormat(format:TextFormat, beginIndex:Int = -1, endIndex:Int = -1):Void
    	{
    		var max = text.length;
    		var range:TextFormatRange;

    		if (beginIndex == -1)
    		{
    			if (endIndex == -1) endIndex = max;
    			beginIndex = 0;
    		}
    		else if (endIndex == -1)
    		{
    			endIndex = beginIndex + 1;
    		}

    		if (beginIndex == endIndex) return;
    		if (beginIndex < 0 || endIndex <= 0 || endIndex < beginIndex || beginIndex >= max || endIndex > max) throw new RangeError();

    		// there are 11 cases that have to be handled
    		// the order and logic of cases really matters!!
    		//	beginIndex == 0 && endIndex == max -> replace all format ranges with new one
    		//	existing range.end < beginIndex -> continue
    		//	existing range.start >= endIndex -> done
    		//	existing range encompassed by beginIndex...endIndex ->
    		//		existing range == new range -> merge new format into existing
    		//		range.start == beginIndex -> existing.start = endIndex, insert new before existing
    		//		range.end == endIndex -> existing.end = beginIndex, insert new after existing
    		//		else -> split existing into two (existing.end = beginIndex; newExisting.start = endIndex), insert new in between
    		//	existing range completely encompasses beginIndex...endIndex
    		// 		if they start with the same index -> overwrite
    		// 		else -> delete existing
    		//	existing range encompasses beginIndex but not endIndex -> existing.start = endIndex
    		//	existing range encompasses endIndex but not beginIndex -> existing.end = beginIndex, insert new

    		if (beginIndex == 0 && endIndex == max)
    		{
    			// set text format for the whole textfield
    			__textEngine.textFormatRanges.length = 1;

    			range = __textEngine.textFormatRanges[0];
    			range.start = 0;
    			range.end = max;
    			range.format.__merge(format);
    		}
    		else
    		{
    			var index = 0;
    			var newRange:TextFormatRange;

    			while (index < __textEngine.textFormatRanges.length)
    			{
    				range = __textEngine.textFormatRanges[index];

    				if (range.end <= beginIndex)
    				{
    					// skip until relevant format ranges
    					index++;
    				}
    				else if (range.start >= endIndex)
    				{
    					// stop iterating if set format range has been handled
    					break;
    				}
    				else if (range.start <= beginIndex && range.end >= endIndex)
    				{
    					if (range.start == beginIndex && range.end == endIndex)
    					{
    						// set format range matches an existing range exactly
    						range.format = range.format.clone();
    						range.format.__merge(format);
    						break;
    					}
    					else if (range.start == beginIndex)
    					{
    						// existing range encompasses set format range, with start == beginIndex
    						newRange = new TextFormatRange(range.format.clone(), beginIndex, endIndex);
    						newRange.format.__merge(format);
    						__textEngine.textFormatRanges.insertAt(index, newRange);
    						range.start = endIndex;
    						index += 2;
    					}
    					else if (range.end == endIndex)
    					{
    						// existing range encompasses set format range, with end == endIndex
    						newRange = new TextFormatRange(range.format.clone(), beginIndex, endIndex);
    						newRange.format.__merge(format);
    						__textEngine.textFormatRanges.insertAt(index + 1, newRange);

    						range.end = beginIndex;
    						break;
    					}
    					else
    					{
    						// existing range completely encompasses set format range
    						newRange = new TextFormatRange(range.format.clone(), beginIndex, endIndex);
    						newRange.format.__merge(format);
    						__textEngine.textFormatRanges.insertAt(index + 1, newRange);

    						newRange = new TextFormatRange(range.format.clone(), endIndex, range.end);
    						__textEngine.textFormatRanges.insertAt(index + 2, newRange);

    						range.end = beginIndex;
    						break;
    					}
    				}
    				else if (range.start >= beginIndex && range.end <= endIndex)
    				{
    					// set format range completely encompasses this existing range
    					if (range.start == beginIndex)
    					{
    						// deleted range would disappear and not be replaced in this case
    						range.format = range.format.clone();
    						range.format.__merge(format);
    						range.end = endIndex;
    					}
    					else
    					{
    						// delete range
    						__textEngine.textFormatRanges.removeAt(index);
    					}
    				}
    				else if (range.start > beginIndex && range.end > beginIndex)
    				{
    					// set format range is within the first part of the range
    					range.start = endIndex;
    					break;
    				}
    				else if (range.start < beginIndex && range.end <= endIndex)
    				{
    					// set format range is within the second part of the range
    					newRange = new TextFormatRange(range.format.clone(), beginIndex, endIndex);
    					newRange.format.__merge(format);
    					__textEngine.textFormatRanges.insertAt(index + 1, newRange);
    					range.end = beginIndex;
    					index += 2;
    				}
    				else
    				{
    					// should never happen, throw an error
    					index++;
    					Log.warn("You found a bug in OpenFL's text code! Please save a copy of your project and create an issue on GitHub so we can fix this.");
    				}
    			}
    			/*
    				// robust catchers for myriad edge cases
    				// TODO: should this be here? it would force getLayoutGroups() to never soft fail and report there's a text bug
    				if (__textEngine.textFormatRanges.length == 0)
    				{
    					newRange = new TextFormatRange(defaultTextFormat.clone(), 0, endIndex);
    					newRange.format.__merge(format);
    					__textEngine.textFormatRanges.push(newRange);
    				}
    				else if (__textEngine.textFormatRanges[__textEngine.textFormatRanges.length - 1].end < __text.length)
    				{
    					newRange = new TextFormatRange(defaultTextFormat.clone(), __textEngine.textFormatRanges[__textEngine.textFormatRanges.length - 1].end, __text.length);
    					newRange.format.__merge(format);
    					__textEngine.textFormatRanges.push(newRange);
    				}
    				else if (__textEngine.textFormatRanges[0].start > 0)
    				{
    					newRange = new TextFormatRange(defaultTextFormat.clone(), 0, __textEngine.textFormatRanges[0].start);
    					newRange.format.__merge(format);
    					__textEngine.textFormatRanges.unshift(newRange);
    				}
    			 */
    		}

    		__dirty = true;
    		__layoutDirty = true;
    		__setRenderDirty();
    	}
    public function set_antiAliasType(v:Dynamic):Dynamic {
        return antiAliasType = v;
    }
    public function set_autoSize(v:Dynamic):Dynamic {
        return autoSize = v;
    }
    public function set_background(v:Dynamic):Dynamic {
        return background = v;
    }
    public function set_backgroundColor(v:Dynamic):Dynamic {
        return backgroundColor = v;
    }
    public function set_border(v:Dynamic):Dynamic {
        return border = v;
    }
    public function set_borderColor(v:Dynamic):Dynamic {
        return borderColor = v;
    }
    private function set_defaultTextFormat(value:TextFormat):TextFormat;
    	private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    private function set_displayAsPassword(value:Bool):Bool;
    	private function set_embedFonts(value:Bool):Bool;
    	private function set_gridFitType(value:GridFitType):GridFitType;
    	private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function set_embedFonts(v:Dynamic):Dynamic {
        return embedFonts = v;
    }
    public function set_gridFitType(v:Dynamic):Dynamic {
        return gridFitType = v;
    }
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    private function set_htmlText(value:String):String;
    	private function set_maxChars(value:Int):Int;
    	private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function set_maxChars(v:Dynamic):Dynamic {
        return maxChars = v;
    }
    private function set_mouseWheelEnabled(value:Bool):Bool;
    	private function set_multiline(value:Bool):Bool;
    	private function set_restrict(value:String):String;
    	private function set_scrollH(value:Int):Int;
    	private function set_scrollV(value:Int):Int;
    	private function set_selectable(value:Bool):Bool;
    	private function set_sharpness(value:Float):Float;
    	private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function set_multiline(v:Dynamic):Dynamic {
        return multiline = v;
    }
    public function set_restrict(v:Dynamic):Dynamic {
        return restrict = v;
    }
    public function set_scrollH(v:Dynamic):Dynamic {
        return scrollH = v;
    }
    public function set_scrollV(v:Dynamic):Dynamic {
        return scrollV = v;
    }
    public function set_selectable(v:Dynamic):Dynamic {
        return selectable = v;
    }
    public function set_sharpness(v:Dynamic):Dynamic {
        return sharpness = v;
    }
    private function set_styleSheet(value:StyleSheet):StyleSheet;
    	private function set_text(value:String):String;
    	private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function set_text(v:Dynamic):Dynamic {
        return text = v;
    }
    private function set_textColor(value:UInt):UInt;
    	private function set_thickness(value:Float):Float;
    	private function set_type(value:TextFieldType):TextFieldType;
    	private function set_useRichTextClipboard(value:Bool):Bool;
    	private function set_wordWrap(value:Bool):Bool;
    	#end
    }
    #else
    typedef TextField = openfl.text.TextField;
    #end
    public function set_type(v:Dynamic):Dynamic {
        return type = v;
    }
    public function set_width(v:Dynamic):Dynamic {
        return width = v;
    }
    public function set_wordWrap(v:Dynamic):Dynamic {
        return wordWrap = v;
    }
    public function set_x(v:Dynamic):Dynamic {
        return x = v;
    }
    public function set_y(v:Dynamic):Dynamic {
        return y = v;
    }
    public function stage_onMouseMove():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.stage_onMouseMove");
    }
    public function stage_onMouseUp():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.stage_onMouseUp");
    }
    @:noCompletion private function this_onAddedToStage(event:Event):Void
    	{
    		this_onFocusIn(null);
    	}
    public function this_onDoubleClick():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onDoubleClick");
    }
    @:noCompletion private function this_onEnterFrame(e:Event):Void
    	{
    		__updateMouseDrag();
    		// can we use the render loop instead?
    	}
    @:noCompletion private function this_onFocusIn(event:FocusEvent):Void
    	{
    		if (type == INPUT && stage != null && stage.focus == this)
    		{
    			__startTextInput();
    		}
    		else if (type != INPUT && selectable && stage != null && stage.focus == this)
    		{
    			__startCursorTimer();
    		}
    	}
    public function this_onFocusOut():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onFocusOut");
    }
    @:noCompletion private function this_onKeyDown(event:KeyboardEvent):Void
    	{
    		#if (lime && !openfl_doc_gen)
    		if (selectable && type != INPUT && event.keyCode == Keyboard.C && (event.commandKey || event.ctrlKey))
    		{
    			if (__caretIndex != __selectionIndex && !displayAsPassword)
    			{
    				Clipboard.text = __text.substring(__caretIndex, __selectionIndex);
    			}
    		}
    		#end
    	}
    public function this_onMouseDown():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onMouseDown");
    }
    @:noCompletion private function this_onMouseWheel(event:MouseEvent):Void
    	{
    		if (mouseWheelEnabled)
    		{
    			scrollV = Std.int(Math.min(scrollV - event.delta, maxScrollV));
    		}
    	}
    public function window_onKeyDown():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.window_onKeyDown");
    }
    public function window_onTextInput():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.window_onTextInput");
    }
}
