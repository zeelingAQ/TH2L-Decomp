package flxanimate.data;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AnimationData {

    static function colorFromString(color:String)
    	{
    		return Std.parseInt( "0x" + color.substring(1));
    	}
    public static function fromColorJson(effect:ColorEffects = null)
    	{
    		var colorEffect = None;


    		if (effect == null) return colorEffect;

    		switch (effect.M)
    		{
    			case Tint, "Tint":
    				colorEffect = Tint(colorFromString(effect.TC), effect.TM);
    			case Alpha, "Alpha":
    				colorEffect = Alpha(effect.AM);
    			case Brightness, "Brightness":
    				colorEffect = Brightness(effect.BRT);
    			case Advanced, "Advanced":
    			{
    				var CT = new ColorTransform();
    				CT.redMultiplier = effect.RM;
    				CT.redOffset = effect.RO;
    				CT.greenMultiplier = effect.GM;
    				CT.greenOffset = effect.GO;
    				CT.blueMultiplier = effect.BM;
    				CT.blueOffset = effect.BO;
    				CT.alphaMultiplier = effect.AM;
    				CT.alphaOffset = effect.AO;
    				colorEffect = Advanced(CT);
    			}
    			default:
    				flixel.FlxG.log.error('color Effect mode "${effect.M}" is invalid or not supported!');
    		}
    		return colorEffect;
    	}
    public static function fromFilterJson(filters:Filters = null)
    	{
    		if (filters == null) return null;

    		var bitmapFilter:Array<BitmapFilter> = [];

    		for (filter in Reflect.fields(filters))
    		{
    			bitmapFilter.unshift(filterFromString(filter.split("_")[0], Reflect.field(filters, filter)));
    		}

    		return bitmapFilter;
    	}
    public static function parseColorEffect(colorEffect:ColorEffect = None)
    	{
    		var CT = null;

    		//if ([None, null].indexOf(colorEffect) == -1)
    		if(colorEffect != None && colorEffect != null)
    		{
    			var params = colorEffect.getParameters();
    			CT = switch (colorEffect.getName())
    			{
    				case "Tint": new FlxTint(params[0], params[1]);
    				case "Alpha": new FlxAlpha(params[0]);
    				case "Brightness": new FlxBrightness(params[0]);
    				case "Advanced": new FlxAdvanced(params[0]);
    				default: new FlxColorEffect();
    			}
    		}


    		return CT;
    	}
    public static function setFieldBool(abstracto:Dynamic, things:Array<String>, set:Dynamic):Dynamic
    	{
    		//TODO: The comment below this comment.
    		// GeoKureli told me that Reflect is shit, but I have literally no option but to use this.
    		// If I have another thing to use that works the same, should replace this lol
    		if (abstracto == null)
    			return null;
    		for (thing in things)
    		{
    			if (Reflect.hasField(abstracto, thing))
    			{
    				Reflect.setField(abstracto, thing, set);
    				return set;
    			}
    		}
    		if(things.length == 0)
    			return null;
    		Reflect.setField(abstracto, things[0], set);
    		return set;
    	}
}
