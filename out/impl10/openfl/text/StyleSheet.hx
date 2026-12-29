package openfl.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class StyleSheet {

    @:noCompletion private function __applyStyle(styleName:String, textFormat:TextFormat):Void
    	{
    		styleName = styleName.toLowerCase();
    		if (__styles.exists(styleName))
    		{
    			var style = __styles.get(styleName);
    			__applyStyleObject(style, textFormat);
    		}
    	}
    @:noCompletion private function __applyStyleObject(styleObject:Object, textFormat:TextFormat):Void
    	{
    		if (styleObject != null)
    		{
    			var hex = ~/[0-9A-Fa-f]+/;
    			var numeric = ~/[0-9]+/;
    			if (styleObject.hasOwnProperty("color") && hex.match(styleObject.color))
    			{
    				textFormat.color = Std.parseInt("0x" + hex.matched(0));
    			}
    			// if (formatObject.hasOwnProperty("display"))
    			// {
    			// 	TODO in TextField
    			// 	switch (formatObject.get("display"))
    			// 	{
    			// 		case "inline":
    			// 		case "block":
    			// 		case "none":
    			// 	}
    			// }
    			if (styleObject.hasOwnProperty("fontFamily"))
    			{
    				textFormat.font = __parseFont(styleObject.fontFamily);
    			}
    			if (styleObject.hasOwnProperty("fontSize") && numeric.match(styleObject.fontSize))
    			{
    				textFormat.size = Std.parseInt(numeric.matched(0));
    			}
    			if (styleObject.hasOwnProperty("fontStyle"))
    			{
    				switch (styleObject.fontStyle)
    				{
    					case "normal":
    						textFormat.italic = false;
    					case "italic":
    						textFormat.italic = true;
    					default:
    				}
    			}
    			if (styleObject.hasOwnProperty("fontWeight"))
    			{
    				switch (styleObject.fontWeight)
    				{
    					case "normal":
    						textFormat.bold = false;
    					case "bold":
    						textFormat.bold = true;
    					default:
    				}
    			}
    			// if (formatObject.hasOwnProperty("kerning"))
    			// {
    			// }
    			if (styleObject.hasOwnProperty("leading") && numeric.match(styleObject.leading))
    			{
    				textFormat.leading = Std.parseInt(numeric.matched(0));
    			}
    			if (styleObject.hasOwnProperty("letterSpacing") && numeric.match(styleObject.letterSpacing))
    			{
    				textFormat.letterSpacing = Std.parseFloat(numeric.matched(0));
    			}
    			if (styleObject.hasOwnProperty("marginLeft") && numeric.match(styleObject.marginLeft))
    			{
    				textFormat.leftMargin = Std.parseInt(numeric.matched(0));
    			}
    			if (styleObject.hasOwnProperty("marginRight") && numeric.match(styleObject.marginRight))
    			{
    				textFormat.rightMargin = Std.parseInt(numeric.matched(0));
    			}
    			if (styleObject.hasOwnProperty("textAlign"))
    			{
    				switch (styleObject.textAlign)
    				{
    					case "left":
    						textFormat.align = TextFormatAlign.LEFT;
    					case "right":
    						textFormat.align = TextFormatAlign.RIGHT;
    					case "center":
    						textFormat.align = TextFormatAlign.CENTER;
    					case "justify":
    						textFormat.align = TextFormatAlign.JUSTIFY;
    					default:
    				}
    			}
    			if (styleObject.hasOwnProperty("textDecoration"))
    			{
    				switch (styleObject.textDecoration)
    				{
    					case "none":
    						textFormat.underline = false;
    					case "underline":
    						textFormat.underline = true;
    					default:
    				}
    			}
    			if (styleObject.hasOwnProperty("textIndent") && numeric.match(styleObject.textIndent))
    			{
    				textFormat.blockIndent = Std.parseInt(numeric.matched(0));
    			}
    		}
    	}
    @:noCompletion private function __parseFont(fontFamily:String):String
    	{
    		if (fontFamily == null) return null;
    		if (fontFamily.indexOf(",") > -1) fontFamily = fontFamily.substr(0, fontFamily.indexOf(","));
    		switch (fontFamily)
    		{
    			case "mono":
    				return "_typewriter";
    			case "sans-serif":
    				return "_sans";
    			case "serif":
    				return "_serif";
    			default:
    				return fontFamily;
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.text.StyleSheet.boot");
    }
    public function clear():Void
    	{
    		__styleNamesDirty = false;
    		__styleNames = null;
    		__styles = new Map();
    	}
    public function getStyle(styleName:String):Object
    	{
    		styleName = styleName.toLowerCase();
    		if (__styles.exists(styleName))
    		{
    			return __styles.get(styleName);
    		}
    		else
    		{
    			return null;
    		}
    	}
    private function get_styleNames() : Array<Dynamic>;
    	function parseCSS(CSSText : String) : Void;
    	function setStyle(styleName : String, styleObject : flash.utils.Object) : Void;
    	function transform(formatObject : flash.utils.Object) : TextFormat;
    }
    public function new()
    	{
    		super();
    		clear();
    	}
    public function parseCSS(CSSText:String):Void
    	{
    		var parser = new CSSParser(["silent" => true]);
    		var ast = parser.parse(CSSText);
    		if (ast != null)
    		{
    			var rules:Array<Map<String, Dynamic>> = cast ast.get("rules");
    			for (rule in rules)
    			{
    				var styleName:String = rule.exists("selectors") ? rule.get("selectors") : null;
    				if (styleName != null)
    				{
    					styleName = styleName.toLowerCase();
    					if (!__styles.exists(styleName))
    					{
    						__styles.set(styleName, new Object());
    						__styleNamesDirty = true;
    					}

    					var object = __styles.get(styleName);
    					var declarations:Array<Map<String, String>> = rule.get("declarations");
    					if (declarations != null)
    					{
    						for (declaration in declarations)
    						{
    							var property = declaration.get("property");
    							var value = Std.string(declaration.get("value"));
    							if (property != null)
    							{
    								switch (property)
    								{
    									case "font-family":
    										object.fontFamily = StringTools.replace(value, "\"", "");
    									case "font-size":
    										object.fontSize = value;
    									case "font-style":
    										object.fontStyle = value;
    									case "font-weight":
    										object.fontWeight = value;
    									case "letter-spacing":
    										object.letterSpacing = value;
    									case "margin-left":
    										object.marginLeft = value;
    									case "text-align":
    										object.textAlign = value;
    									case "text-decoration":
    										object.textDecoration = value;
    									case "text-indent":
    										object.textIndent = value;
    									default:
    										Reflect.setField(object, property, value);
    								}
    							}
    						}
    					}
    				}
    			}
    		}
    	}
    public function setStyle(styleName:String, styleObject:Object):Void
    	{
    		styleName = styleName.toLowerCase();
    		if (styleObject == null)
    		{
    			if (__styles.exists(styleName))
    			{
    				__styles.remove(styleName);
    			}
    		}
    		else
    		{
    			var object = new Object();
    			for (field in Reflect.fields(styleObject))
    			{
    				Reflect.setField(object, field, Reflect.field(styleObject, field));
    			}
    			__styles.set(styleName, object);
    		}
    	}
    public function transform(formatObject:Object):TextFormat
    	{
    		var format = new TextFormat();
    		__applyStyleObject(formatObject, format);
    		return format;
    	}
}
