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

    public function __allowMouseFocus():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__allowMouseFocus");
    }
    public function __caretBeginningOfLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretBeginningOfLine");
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
    public function __caretNextCharacter():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretNextCharacter");
    }
    public function __caretNextLine():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretNextLine");
    }
    public function __caretPreviousCharacter():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__caretPreviousCharacter");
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
    public function __getAdvance():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getAdvance");
    }
    public function __getBounds():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getBounds");
    }
    public function __getCharBoundaries():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__getCharBoundaries");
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
    public function __replaceSelectedText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__replaceSelectedText");
    }
    public function __replaceText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__replaceText");
    }
    public function __startCursorTimer():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__startCursorTimer");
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
    public function __updateTransforms():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.__updateTransforms");
    }
    public function appendText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.appendText");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.boot");
    }
    public function getCharBoundaries():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getCharBoundaries");
    }
    public function getCharIndexAtPoint():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getCharIndexAtPoint");
    }
    public function getFirstCharInParagraph():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getFirstCharInParagraph");
    }
    public function getLineIndexAtPoint():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getLineIndexAtPoint");
    }
    public function getLineIndexOfChar():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getLineIndexOfChar");
    }
    public function getLineLength():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getLineLength");
    }
    public function getLineMetrics():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getLineMetrics");
    }
    public function getLineOffset():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getLineOffset");
    }
    public function getLineText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getLineText");
    }
    public function getParagraphLength():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getParagraphLength");
    }
    public function getTextFormat():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.getTextFormat");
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
    public function get_defaultTextFormat():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_defaultTextFormat");
    }
    public function get_displayAsPassword():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_displayAsPassword");
    }
    public function get_embedFonts():Dynamic {
        return embedFonts;
    }
    public function get_gridFitType():Dynamic {
        return gridFitType;
    }
    public function get_height():Dynamic {
        return height;
    }
    public function get_htmlText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_htmlText");
    }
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
    public function get_mouseWheelEnabled():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_mouseWheelEnabled");
    }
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
    public function get_selectionBeginIndex():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_selectionBeginIndex");
    }
    public function get_selectionEndIndex():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_selectionEndIndex");
    }
    public function get_sharpness():Dynamic {
        return sharpness;
    }
    public function get_styleSheet():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_styleSheet");
    }
    public function get_tabEnabled():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_tabEnabled");
    }
    public function get_text():Dynamic {
        return text;
    }
    public function get_textColor():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.get_textColor");
    }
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
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.new");
    }
    public function replaceSelectedText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.replaceSelectedText");
    }
    public function replaceText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.replaceText");
    }
    public function setSelection():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.setSelection");
    }
    public function setTextFormat():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.setTextFormat");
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
    public function set_defaultTextFormat():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.set_defaultTextFormat");
    }
    public function set_displayAsPassword():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.set_displayAsPassword");
    }
    public function set_embedFonts(v:Dynamic):Dynamic {
        return embedFonts = v;
    }
    public function set_gridFitType(v:Dynamic):Dynamic {
        return gridFitType = v;
    }
    public function set_height(v:Dynamic):Dynamic {
        return height = v;
    }
    public function set_htmlText():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.set_htmlText");
    }
    public function set_maxChars(v:Dynamic):Dynamic {
        return maxChars = v;
    }
    public function set_mouseWheelEnabled():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.set_mouseWheelEnabled");
    }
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
    public function set_styleSheet():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.set_styleSheet");
    }
    public function set_text(v:Dynamic):Dynamic {
        return text = v;
    }
    public function set_textColor():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.set_textColor");
    }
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
    public function this_onAddedToStage():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onAddedToStage");
    }
    public function this_onDoubleClick():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onDoubleClick");
    }
    public function this_onEnterFrame():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onEnterFrame");
    }
    public function this_onFocusIn():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onFocusIn");
    }
    public function this_onFocusOut():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onFocusOut");
    }
    public function this_onKeyDown():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onKeyDown");
    }
    public function this_onMouseDown():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onMouseDown");
    }
    public function this_onMouseWheel():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.this_onMouseWheel");
    }
    public function window_onKeyDown():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.window_onKeyDown");
    }
    public function window_onTextInput():Dynamic {
        throw new haxe.Exception("TODO openfl.text.TextField.window_onTextInput");
    }
}
