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
    @:noCompletion private function __caretBeginningOfNextLine():Void
    	{
    		var lineIndex = getLineIndexOfChar(__caretIndex);

    		if (lineIndex < __textEngine.numLines - 1)
    		{
    			__caretIndex = getLineOffset(lineIndex + 1);
    		}
    		else
    		{
    			__caretIndex = __text.length;
    		}
    	}
    @:noCompletion private function __caretBeginningOfPreviousLine():Void
    	{
    		var lineIndex = getLineIndexOfChar(__caretIndex);

    		if (lineIndex > 0)
    		{
    			var index = getLineOffset(getLineIndexOfChar(__caretIndex));

    			if (__caretIndex == index)
    			{
    				__caretIndex = getLineOffset(lineIndex - 1);
    			}
    			else
    			{
    				__caretIndex = index;
    			}
    		}
    	}
    @:noCompletion private function __caretEndOfLine():Void
    	{
    		var lineIndex;

    		if (__selectionIndex == __caretIndex)
    		{
    			lineIndex = getLineIndexOfChar(__caretIndex);
    		}
    		else
    		{
    			lineIndex = getLineIndexOfChar(Std.int(Math.max(__caretIndex, __selectionIndex)));
    		}

    		if (lineIndex < __textEngine.numLines - 1)
    		{
    			__caretIndex = getLineOffset(lineIndex + 1) - 1;
    		}
    		else
    		{
    			__caretIndex = __text.length;
    		}
    	}
    @:noCompletion private function __caretNextCharacter():Void
    	{
    		if (__caretIndex < __text.length)
    		{
    			__caretIndex++;
    		}
    	}
    @:noCompletion private function __caretNextLine(lineIndex:Null<Int> = null, caretIndex:Null<Int> = null):Void
    	{
    		if (lineIndex == null)
    		{
    			lineIndex = getLineIndexOfChar(__caretIndex);
    		}

    		if (lineIndex < __textEngine.numLines - 1)
    		{
    			if (caretIndex == null)
    			{
    				caretIndex = __caretIndex;
    			}

    			__caretIndex = __getCharIndexOnDifferentLine(caretIndex, lineIndex + 1);
    		}
    		else
    		{
    			__caretIndex = __text.length;
    		}
    	}
    @:noCompletion private function __caretPreviousCharacter():Void
    	{
    		if (__caretIndex > 0)
    		{
    			__caretIndex--;
    		}
    	}
    @:noCompletion private function __caretPreviousLine(lineIndex:Null<Int> = null, caretIndex:Null<Int> = null):Void
    	{
    		if (lineIndex == null)
    		{
    			lineIndex = getLineIndexOfChar(__caretIndex);
    		}

    		if (lineIndex > 0)
    		{
    			if (caretIndex == null)
    			{
    				caretIndex = __caretIndex;
    			}

    			__caretIndex = __getCharIndexOnDifferentLine(caretIndex, lineIndex - 1);
    		}
    		else
    		{
    			__caretIndex = 0;
    		}
    	}
    @:noCompletion private function __disableInput():Void
    	{
    		if (__inputEnabled && stage != null)
    		{
    			#if lime
    			stage.window.textInputEnabled = false;
    			stage.window.onTextInput.remove(window_onTextInput);
    			stage.window.onKeyDown.remove(window_onKeyDown);
    			#end

    			__inputEnabled = false;
    			__stopCursorTimer();
    		}
    	}
    @:noCompletion private override function __dispatch(event:Event):Bool
    	{
    		if (event.eventPhase == AT_TARGET && event.type == MouseEvent.MOUSE_UP)
    		{
    			var event:MouseEvent = cast event;
    			var group = __getGroup(mouseX, mouseY, true);

    			if (group != null)
    			{
    				var url = group.format.url;

    				if (url != null && url != "")
    				{
    					if (StringTools.startsWith(url, "event:"))
    					{
    						dispatchEvent(new TextEvent(TextEvent.LINK, false, false, url.substr(6)));
    					}
    					else
    					{
    						Lib.getURL(new URLRequest(url));
    					}
    				}
    			}
    		}

    		return super.__dispatch(event);
    	}
    @:noCompletion private function __enableInput():Void
    	{
    		#if lime
    		if (stage != null)
    		{
    			stage.window.textInputEnabled = true;

    			if (!__inputEnabled)
    			{
    				stage.window.textInputEnabled = true;

    				if (!stage.window.onTextInput.has(window_onTextInput))
    				{
    					stage.window.onTextInput.add(window_onTextInput);
    					stage.window.onKeyDown.add(window_onKeyDown);
    				}

    				__inputEnabled = true;
    				__startCursorTimer();
    			}
    		}
    		#end
    	}
    @:noCompletion private inline function __getAdvance(position):Float
    	{
    		#if (js && html5)
    		return position;
    		#else
    		return position.advance.x;
    		#end
    	}
    @:noCompletion private override function __getBounds(rect:Rectangle, matrix:Matrix):Void
    	{
    		__updateLayout();

    		var bounds = Rectangle.__pool.get();
    		bounds.copyFrom(__textEngine.bounds);

    		matrix.tx += __offsetX;
    		matrix.ty += __offsetY;

    		bounds.__transform(bounds, matrix);

    		rect.__expand(bounds.x, bounds.y, bounds.width, bounds.height);

    		Rectangle.__pool.release(bounds);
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
    @:noCompletion private function __getCharIndexOnDifferentLine(charIndex:Int, lineIndex:Int):Int
    	{
    		if (charIndex < 0 || charIndex > __text.length) return -1;
    		if (lineIndex < 0 || lineIndex > __textEngine.numLines - 1) return -1;

    		var x:Null<Float> = null, y:Null<Float> = null;

    		for (group in __textEngine.layoutGroups)
    		{
    			if (charIndex >= group.startIndex && charIndex <= group.endIndex)
    			{
    				x = group.offsetX;

    				for (i in 0...(charIndex - group.startIndex))
    				{
    					x += group.getAdvance(i);
    				}

    				if (y != null) return __getPosition(x, y);
    			}

    			if (group.lineIndex == lineIndex)
    			{
    				y = group.offsetY + group.height / 2;

    				for (i in 0...scrollV - 1)
    				{
    					y -= __textEngine.lineHeights[i];
    				}

    				if (x != null) return __getPosition(x, y);
    			}
    		}

    		return -1;
    	}
    @:noCompletion private override function __getCursor():MouseCursor
    	{
    		var group = __getGroup(mouseX, mouseY, true);

    		if (group != null && group.format.url != "")
    		{
    			return BUTTON;
    		}
    		else if (__textEngine.selectable)
    		{
    			return IBEAM;
    		}

    		return null;
    	}
    @:noCompletion private function __getGroup(x:Float, y:Float, precise = false):TextLayoutGroup
    	{
    		__updateLayout();

    		x += scrollH;

    		for (i in 0...scrollV - 1)
    		{
    			y += __textEngine.lineHeights[i];
    		}

    		if (!precise && y > __textEngine.textHeight) y = __textEngine.textHeight;

    		var firstGroup = true;
    		var group, nextGroup;

    		for (i in 0...__textEngine.layoutGroups.length)
    		{
    			group = __textEngine.layoutGroups[i];

    			if (i < __textEngine.layoutGroups.length - 1)
    			{
    				nextGroup = __textEngine.layoutGroups[i + 1];
    			}
    			else
    			{
    				nextGroup = null;
    			}

    			if (firstGroup)
    			{
    				if (y < group.offsetY) y = group.offsetY;
    				if (x < group.offsetX) x = group.offsetX;
    				firstGroup = false;
    			}

    			if ((y >= group.offsetY && y <= group.offsetY + group.height) || (!precise && nextGroup == null))
    			{
    				if ((x >= group.offsetX && x <= group.offsetX + group.width)
    					|| (!precise && (nextGroup == null || nextGroup.lineIndex != group.lineIndex)))
    				{
    					return group;
    				}
    			}
    		}

    		return null;
    	}
    @:noCompletion private function __getPosition(x:Float, y:Float):Int
    	{
    		var group = __getGroup(x, y);

    		if (group == null)
    		{
    			return __text.length;
    		}

    		var advance = 0.0;

    		for (i in 0...group.positions.length)
    		{
    			advance += group.getAdvance(i);

    			if (x <= group.offsetX + advance)
    			{
    				if (x <= group.offsetX + (advance - group.getAdvance(i)) + (group.getAdvance(i) / 2))
    				{
    					return group.startIndex + i;
    				}
    				else
    				{
    					return (group.startIndex + i < group.endIndex) ? group.startIndex + i + 1 : group.endIndex;
    				}
    			}
    		}

    		return group.endIndex;
    	}
    @:noCompletion private override function __hitTest(x:Float, y:Float, shapeFlag:Bool, stack:Array<DisplayObject>, interactiveOnly:Bool,
    			hitObject:DisplayObject):Bool
    	{
    		if (!hitObject.visible || __isMask || (interactiveOnly && !mouseEnabled)) return false;
    		if (mask != null && !mask.__hitTestMask(x, y)) return false;

    		__getRenderTransform();
    		__updateLayout();

    		var px = __renderTransform.__transformInverseX(x, y);
    		var py = __renderTransform.__transformInverseY(x, y);

    		if (__textEngine.bounds.contains(px, py))
    		{
    			if (stack != null)
    			{
    				stack.push(hitObject);
    			}

    			return true;
    		}

    		return false;
    	}
    @:noCompletion private override function __hitTestMask(x:Float, y:Float):Bool
    	{
    		__getRenderTransform();
    		__updateLayout();

    		var px = __renderTransform.__transformInverseX(x, y);
    		var py = __renderTransform.__transformInverseY(x, y);

    		if (__textEngine.bounds.contains(px, py))
    		{
    			return true;
    		}

    		return false;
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
    @:noCompletion private function __startTextInput():Void
    	{
    		if (__caretIndex < 0)
    		{
    			__caretIndex = __text.length;
    			__selectionIndex = __caretIndex;
    		}

    		var enableInput = #if (js && html5) (DisplayObject.__supportDOM ? __renderedOnCanvasWhileOnDOM : true) #else true #end;

    		if (enableInput)
    		{
    			__enableInput();
    		}
    	}
    @:noCompletion private function __stopCursorTimer():Void
    	{
    		if (__cursorTimer != null)
    		{
    			__cursorTimer.stop();
    			__cursorTimer = null;
    		}

    		if (__showCursor)
    		{
    			__showCursor = false;
    			__dirty = true;
    			__setRenderDirty();
    		}
    	}
    @:noCompletion private function __stopTextInput():Void
    	{
    		var disableInput = #if (js && html5) (DisplayObject.__supportDOM ? __renderedOnCanvasWhileOnDOM : true) #else true #end;

    		if (disableInput)
    		{
    			__disableInput();
    		}
    	}
    @:noCompletion private function __updateLayout():Void
    	{
    		if (__layoutDirty)
    		{
    			var cacheWidth = __textEngine.width;
    			__textEngine.update();

    			if (__textEngine.autoSize != NONE)
    			{
    				if (__textEngine.width != cacheWidth)
    				{
    					switch (__textEngine.autoSize)
    					{
    						case RIGHT:
    							x += cacheWidth - __textEngine.width;

    						case CENTER:
    							x += (cacheWidth - __textEngine.width) / 2;

    						default:
    					}
    				}

    				__textEngine.getBounds();
    			}

    			__layoutDirty = false;
    		}
    	}
    @:noCompletion private function __updateMouseDrag():Void
    	{
    		if (stage == null) return;

    		if (mouseX > this.width - 1)
    		{
    			scrollH += Std.int(Math.max(Math.min((mouseX - this.width) * .1, 10), 1));
    		}
    		else if (mouseX < 1)
    		{
    			scrollH -= Std.int(Math.max(Math.min(mouseX * -.1, 10), 1));
    		}

    		__mouseScrollVCounter++;

    		if (__mouseScrollVCounter > stage.frameRate / 10)
    		{
    			if (mouseY > this.height - 2)
    			{
    				scrollV = Std.int(Math.min(scrollV + Math.max(Math.min((mouseY - this.height) * .03, 5), 1), maxScrollV));
    			}
    			else if (mouseY < 2)
    			{
    				scrollV -= Std.int(Math.max(Math.min(mouseY * -.03, 5), 1));
    			}
    			__mouseScrollVCounter = 0;
    		}
    		stage_onMouseMove(null);
    	}
    @:noCompletion private function __updateScrollH():Void
    	{
    		if (!multiline && type == INPUT)
    		{
    			__layoutDirty = true;
    			__updateLayout();

    			var offsetX = __textEngine.textWidth - __textEngine.width + 4;

    			if (offsetX > 0)
    			{
    				// TODO: Handle __selectionIndex on drag select?
    				// TODO: Update scrollH by one character width at a time when able

    				if (__caretIndex >= text.length)
    				{
    					scrollH = Math.ceil(offsetX);
    				}
    				else
    				{
    					var caret = Rectangle.__pool.get();
    					__getCharBoundaries(__caretIndex, caret);

    					if (caret.x < scrollH)
    					{
    						scrollH = Math.floor(caret.x - 2);
    					}
    					else if (caret.x > scrollH + __textEngine.width)
    					{
    						scrollH = Math.ceil(caret.x - __textEngine.width - 2);
    					}

    					Rectangle.__pool.release(caret);
    				}
    			}
    			else
    			{
    				scrollH = 0;
    			}
    		}
    	}
    @:noCompletion private function __updateScrollV():Void
    	{
    		__layoutDirty = true;
    		__updateLayout();

    		var lineIndex = getLineIndexOfChar(__caretIndex);

    		if (lineIndex == -1 && __caretIndex > 0)
    		{
    			// new paragraph
    			lineIndex = getLineIndexOfChar(__caretIndex - 1) + 1;
    		}

    		if (lineIndex + 1 < scrollV)
    		{
    			scrollV = lineIndex + 1;
    		}
    		else if (lineIndex + 1 > bottomScrollV)
    		{
    			var i = lineIndex, tempHeight = 0.0;

    			while (i >= 0)
    			{
    				if (tempHeight + __textEngine.lineHeights[i] <= height - 4)
    				{
    					tempHeight += __textEngine.lineHeights[i];
    					i--;
    				}
    				else
    					break;
    			}

    			scrollV = i + 2;
    		}
    		else
    		{
    			// TODO: can this be avoided? this doesn't need to hit the setter each time, just a couple times
    			scrollV = scrollV;
    		}
    	}
    @:noCompletion private function __updateText(value:String):Void
    	{
    		#if (js && html5)
    		if (DisplayObject.__supportDOM && __renderedOnCanvasWhileOnDOM)
    		{
    			__forceCachedBitmapUpdate = __text != value;
    		}
    		#end

    		// applies maxChars and restrict on text

    		__textEngine.text = value;
    		__text = __textEngine.text;

    		if (__text.length < __caretIndex)
    		{
    			__selectionIndex = __caretIndex = __text.length;
    		}

    		if (!__displayAsPassword #if (js && html5) || (DisplayObject.__supportDOM && !__renderedOnCanvasWhileOnDOM) #end)
    		{
    			__textEngine.text = __text;
    		}
    		else
    		{
    			var length = text.length;
    			var mask = "";

    			for (i in 0...length)
    			{
    				mask += "*";
    			}

    			__textEngine.text = mask;
    		}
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
    @:noCompletion private function stage_onMouseMove(event:MouseEvent):Void
    	{
    		if (stage == null) return;

    		if (selectable && __selectionIndex >= 0)
    		{
    			__updateLayout();

    			var position = __getPosition(mouseX + scrollH, mouseY);

    			if (position != __caretIndex)
    			{
    				__caretIndex = position;

    				var setDirty = true;

    				#if (js && html5)
    				if (DisplayObject.__supportDOM)
    				{
    					if (__renderedOnCanvasWhileOnDOM)
    					{
    						__forceCachedBitmapUpdate = true;
    					}
    					setDirty = false;
    				}
    				#end

    				if (setDirty)
    				{
    					__dirty = true;
    					__setRenderDirty();
    				}
    			}
    		}
    	}
    @:noCompletion private function stage_onMouseUp(event:MouseEvent):Void
    	{
    		if (stage == null) return;

    		stage.removeEventListener(MouseEvent.MOUSE_MOVE, stage_onMouseMove);
    		stage.removeEventListener(MouseEvent.MOUSE_UP, stage_onMouseUp);

    		if (stage.focus == this)
    		{
    			__getWorldTransform();
    			__updateLayout();

    			var upPos:Int = __getPosition(mouseX + scrollH, mouseY);
    			var leftPos:Int;
    			var rightPos:Int;

    			leftPos = Std.int(Math.min(__selectionIndex, upPos));
    			rightPos = Std.int(Math.max(__selectionIndex, upPos));

    			__selectionIndex = leftPos;
    			__caretIndex = rightPos;

    			if (__inputEnabled)
    			{
    				this_onFocusIn(null);

    				__stopCursorTimer();
    				__startCursorTimer();

    				#if (js && html5)
    				if (DisplayObject.__supportDOM && __renderedOnCanvasWhileOnDOM)
    				{
    					__forceCachedBitmapUpdate = true;
    				}
    				#end
    			}
    		}
    	}
    @:noCompletion private function this_onAddedToStage(event:Event):Void
    	{
    		this_onFocusIn(null);
    	}
    @:noCompletion private function this_onDoubleClick(event:MouseEvent):Void
    	{
    		if (selectable)
    		{
    			__updateLayout();

    			var delimiters:Array<String> = ['\n', '.', '!', '?', ',', ' ', ';', ':', '(', ')', '-', '_', '/'];

    			var txtStr:String = __text;
    			var leftPos:Int = -1;
    			var rightPos:Int = txtStr.length;
    			var pos:Int = 0;
    			var startPos:Int = Std.int(Math.max(__caretIndex, 1));
    			if (txtStr.length > 0 && __caretIndex >= 0 && rightPos >= __caretIndex)
    			{
    				for (c in delimiters)
    				{
    					pos = txtStr.lastIndexOf(c, startPos - 1);
    					if (pos > leftPos) leftPos = pos + 1;

    					pos = txtStr.indexOf(c, startPos);
    					if (pos < rightPos && pos != -1) rightPos = pos;
    				}

    				if (leftPos != rightPos)
    				{
    					setSelection(leftPos, rightPos);

    					var setDirty:Bool = true;
    					#if openfl_html5
    					if (DisplayObject.__supportDOM)
    					{
    						if (__renderedOnCanvasWhileOnDOM)
    						{
    							__forceCachedBitmapUpdate = true;
    						}
    						setDirty = false;
    					}
    					#end
    					if (setDirty)
    					{
    						__dirty = true;
    						__setRenderDirty();
    					}
    				}
    			}
    		}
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
    @:noCompletion private function this_onFocusOut(event:FocusEvent):Void
    	{
    		__stopCursorTimer();

    		// TODO: Better system

    		if (event.relatedObject == null || !(event.relatedObject is TextField))
    		{
    			__stopTextInput();
    		}
    		else
    		{
    			if (stage != null)
    			{
    				#if lime
    				stage.window.onTextInput.remove(window_onTextInput);
    				stage.window.onKeyDown.remove(window_onKeyDown);
    				#end
    			}

    			__inputEnabled = false;
    		}

    		if (__selectionIndex != __caretIndex)
    		{
    			__selectionIndex = __caretIndex;
    			__dirty = true;
    			__setRenderDirty();
    		}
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
    @:noCompletion private function this_onMouseDown(event:MouseEvent):Void
    	{
    		if (!selectable && type != INPUT) return;

    		__updateLayout();

    		__caretIndex = __getPosition(mouseX + scrollH, mouseY);
    		__selectionIndex = __caretIndex;

    		if (!DisplayObject.__supportDOM)
    		{
    			__dirty = true;
    			__setRenderDirty();
    		}

    		stage.addEventListener(MouseEvent.MOUSE_MOVE, stage_onMouseMove);
    		stage.addEventListener(MouseEvent.MOUSE_UP, stage_onMouseUp);
    	}
    @:noCompletion private function this_onMouseWheel(event:MouseEvent):Void
    	{
    		if (mouseWheelEnabled)
    		{
    			scrollV = Std.int(Math.min(scrollV - event.delta, maxScrollV));
    		}
    	}
    @:noCompletion private function window_onKeyDown(key:KeyCode, modifier:KeyModifier):Void
    	{
    		switch (key)
    		{
    			case RETURN, NUMPAD_ENTER:
    				if (__textEngine.multiline)
    				{
    					var te = new TextEvent(TextEvent.TEXT_INPUT, true, true, "\n");

    					dispatchEvent(te);

    					if (!te.isDefaultPrevented())
    					{
    						__replaceSelectedText("\n", true);

    						dispatchEvent(new Event(Event.CHANGE, true));
    					}
    				}

    			case BACKSPACE:
    				if (__selectionIndex == __caretIndex && __caretIndex > 0)
    				{
    					__selectionIndex = __caretIndex - 1;
    				}

    				if (__selectionIndex != __caretIndex)
    				{
    					replaceSelectedText("");
    					__selectionIndex = __caretIndex;

    					dispatchEvent(new Event(Event.CHANGE, true));
    				}

    			case DELETE:
    				if (__selectionIndex == __caretIndex && __caretIndex < __text.length)
    				{
    					__selectionIndex = __caretIndex + 1;
    				}

    				if (__selectionIndex != __caretIndex)
    				{
    					replaceSelectedText("");
    					__selectionIndex = __caretIndex;

    					dispatchEvent(new Event(Event.CHANGE, true));
    				}

    			case LEFT if (selectable):
    				if (modifier.metaKey)
    				{
    					__caretBeginningOfLine();

    					if (!modifier.shiftKey)
    					{
    						__selectionIndex = __caretIndex;
    					}
    				}
    				else if (modifier.shiftKey)
    				{
    					__caretPreviousCharacter();
    				}
    				else
    				{
    					if (__selectionIndex == __caretIndex)
    					{
    						__caretPreviousCharacter();
    					}
    					else
    					{
    						__caretIndex = Std.int(Math.min(__caretIndex, __selectionIndex));
    					}

    					__selectionIndex = __caretIndex;
    				}

    				__updateScrollH();
    				__updateScrollV();
    				__stopCursorTimer();
    				__startCursorTimer();

    			case RIGHT if (selectable):
    				if (modifier.metaKey)
    				{
    					__caretEndOfLine();

    					if (!modifier.shiftKey)
    					{
    						__selectionIndex = __caretIndex;
    					}
    				}
    				else if (modifier.shiftKey)
    				{
    					__caretNextCharacter();
    				}
    				else
    				{
    					if (__selectionIndex == __caretIndex)
    					{
    						__caretNextCharacter();
    					}
    					else
    					{
    						__caretIndex = Std.int(Math.max(__caretIndex, __selectionIndex));
    					}

    					__selectionIndex = __caretIndex;
    				}

    				__updateScrollH();
    				__updateScrollV();

    				__stopCursorTimer();
    				__startCursorTimer();

    			case DOWN if (selectable):
    				if (!__textEngine.multiline) return;

    				if (modifier.shiftKey)
    				{
    					__caretNextLine();
    				}
    				else
    				{
    					if (__selectionIndex == __caretIndex)
    					{
    						__caretNextLine();
    					}
    					else
    					{
    						var lineIndex = getLineIndexOfChar(Std.int(Math.max(__caretIndex, __selectionIndex)));
    						__caretNextLine(lineIndex, Std.int(Math.min(__caretIndex, __selectionIndex)));
    					}

    					__selectionIndex = __caretIndex;
    				}

    				__updateScrollV();

    				__stopCursorTimer();
    				__startCursorTimer();

    			case UP if (selectable):
    				if (!__textEngine.multiline) return;

    				if (modifier.shiftKey)
    				{
    					__caretPreviousLine();
    				}
    				else
    				{
    					if (__selectionIndex == __caretIndex)
    					{
    						__caretPreviousLine();
    					}
    					else
    					{
    						var lineIndex = getLineIndexOfChar(Std.int(Math.min(__caretIndex, __selectionIndex)));
    						__caretPreviousLine(lineIndex, Std.int(Math.min(__caretIndex, __selectionIndex)));
    					}

    					__selectionIndex = __caretIndex;
    				}

    				__updateScrollV();

    				__stopCursorTimer();
    				__startCursorTimer();

    			case HOME if (selectable):
    				__caretBeginningOfLine();
    				__stopCursorTimer();
    				__startCursorTimer();

    			case END if (selectable):
    				__caretEndOfLine();
    				__stopCursorTimer();
    				__startCursorTimer();

    			case C:
    				#if lime
    				if (#if mac modifier.metaKey #elseif js modifier.metaKey || modifier.ctrlKey #else modifier.ctrlKey #end)
    				{
    					if (__caretIndex != __selectionIndex)
    					{
    						Clipboard.text = __text.substring(__caretIndex, __selectionIndex);
    					}
    				}
    				#end

    			case X:
    				#if lime
    				if (#if mac modifier.metaKey #elseif js modifier.metaKey || modifier.ctrlKey #else modifier.ctrlKey #end)
    				{
    					if (__caretIndex != __selectionIndex)
    					{
    						Clipboard.text = __text.substring(__caretIndex, __selectionIndex);

    						replaceSelectedText("");
    						dispatchEvent(new Event(Event.CHANGE, true));
    					}
    				}
    				#end

    			#if !js
    			case V:
    				#if lime
    				if (#if mac modifier.metaKey #else modifier.ctrlKey #end)
    				{
    					if (Clipboard.text != null)
    					{
    						var te = new TextEvent(TextEvent.TEXT_INPUT, true, true, Clipboard.text);

    						dispatchEvent(te);

    						if (!te.isDefaultPrevented())
    						{
    							__replaceSelectedText(Clipboard.text, true);

    							dispatchEvent(new Event(Event.CHANGE, true));
    						}
    					}
    				}
    				else
    				{
    					// TODO: does this need to occur?
    					__textEngine.textFormatRanges[__textEngine.textFormatRanges.length - 1].end = __text.length;
    				}
    				#end
    			#end

    			case A if (selectable):
    				if (#if mac modifier.metaKey #elseif js modifier.metaKey || modifier.ctrlKey #else modifier.ctrlKey #end)
    				{
    					__caretIndex = __text.length;
    					__selectionIndex = 0;
    				}

    			default:
    		}
    	}
    @:noCompletion private function window_onTextInput(value:String):Void
    	{
    		__replaceSelectedText(value, true);

    		// TODO: Dispatch change if at max chars?
    		dispatchEvent(new Event(Event.CHANGE, true));
    	}
}
