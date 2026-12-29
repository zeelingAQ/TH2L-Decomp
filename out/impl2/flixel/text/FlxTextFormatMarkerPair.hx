package flixel.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTextFormatMarkerPair {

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
}
