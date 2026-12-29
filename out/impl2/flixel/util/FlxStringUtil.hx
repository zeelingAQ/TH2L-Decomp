package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxStringUtil {
    // ---- 字段（成员表实证，27 个）----
    public var formatTicks:Dynamic;
    public var formatTime:Dynamic;
    public var formatArray:Dynamic;
    public var formatStringMap:Dynamic;
    public var formatMoney:Dynamic;
    public var formatBytes:Dynamic;
    public var filterDigits:Dynamic;
    public var htmlFormat:Dynamic;
    public var getClassName:Dynamic;
    public var getEnumName:Dynamic;
    public var formatPackage:Dynamic;
    public var getHost:Dynamic;
    public var getDomain:Dynamic;
    public var sameClassName:Dynamic;
    public var toIntArray:Dynamic;
    public var toFloatArray:Dynamic;
    public var arrayToCSV:Dynamic;
    public var bitmapToCSV:Dynamic;
    public var imageToCSV:Dynamic;
    public var getDebugString:Dynamic;
    public var contains:Dynamic;
    public var remove:Dynamic;
    public var insert:Dynamic;
    public var sortAlphabetically:Dynamic;
    public var isNullOrEmpty:Dynamic;
    public var toUnderscoreCase:Dynamic;
    public var toTitleCase:Dynamic;

    public static function arrayToCSV(data:Array<Int>, width:Int, invert = false):String
    	{
    		return arrayToCSVHelper(invert ? data.map(t->t == 0 ? 1 : 0) : data, width);
    	}
    public function bitmapToCSV():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxStringUtil.bitmapToCSV");
    }
    public static inline function contains(s:String, str:String):Bool
    	{
    		return s.indexOf(str) != -1;
    	}
    public static function filterDigits(Input:String):String
    	{
    		var output = new StringBuf();
    		for (i in 0...Input.length)
    		{
    			var c = Input.charCodeAt(i);
    			if (c >= '0'.code && c <= '9'.code)
    			{
    				output.addChar(c);
    			}
    		}
    		return output.toString();
    	}
    public static function formatArray(AnyArray:Array<Dynamic>):String
    	{
    		var string:String = "";
    		if ((AnyArray != null) && (AnyArray.length > 0))
    		{
    			string = Std.string(AnyArray[0]);
    			var i:Int = 1;
    			var l:Int = AnyArray.length;
    			while (i < l)
    			{
    				string += ", " + Std.string(AnyArray[i++]);
    			}
    		}
    		return string;
    	}
    public static function formatBytes(Bytes:Float, Precision:Int = 2):String
    	{
    		var units:Array<String> = ["Bytes", "kB", "MB", "GB", "TB", "PB"];
    		var curUnit = 0;
    		while (Bytes >= 1024 && curUnit < units.length - 1)
    		{
    			Bytes /= 1024;
    			curUnit++;
    		}
    		return FlxMath.roundDecimal(Bytes, Precision) + units[curUnit];
    	}
    public static function formatMoney(Amount:Float, ShowDecimal:Bool = true, EnglishStyle:Bool = true):String
    	{
    		var isNegative = Amount < 0;
    		Amount = Math.abs(Amount);

    		var string:String = "";
    		var comma:String = "";
    		var amount:Float = Math.ffloor(Amount);
    		while (amount > 0)
    		{
    			if (string.length > 0 && comma.length <= 0)
    				comma = (EnglishStyle ? "," : ".");

    			var zeroes = "";
    			var helper = amount - Math.ffloor(amount / 1000) * 1000;
    			amount = Math.ffloor(amount / 1000);
    			if (amount > 0)
    			{
    				if (helper < 100)
    					zeroes += "0";
    				if (helper < 10)
    					zeroes += "0";
    			}
    			string = zeroes + helper + comma + string;
    		}

    		if (string == "")
    			string = "0";

    		if (ShowDecimal)
    		{
    			amount = Math.ffloor(Amount * 100) - (Math.ffloor(Amount) * 100);
    			string += (EnglishStyle ? "." : ",");
    			if (amount < 10)
    				string += "0";
    			string += amount;
    		}

    		if (isNegative)
    			string = "-" + string;
    		return string;
    	}
    static function formatPackage(s:String, simple:Bool):String
    	{
    		if (s == null)
    			return null;

    		s = s.replace("::", ".");
    		if (simple)
    			s = s.substr(s.lastIndexOf(".") + 1);
    		return s;
    	}
    public static function formatStringMap(AnyMap:Map<String, Dynamic>):String
    	{
    		var string:String = "";
    		for (key in AnyMap.keys())
    		{
    			string += Std.string(key);
    			string += ", ";
    		}

    		return string.substring(0, string.length - 2);
    	}
    public static inline function formatTicks(StartTicks:Int, EndTicks:Int):String
    	{
    		return (Math.abs(EndTicks - StartTicks) / 1000) + "s";
    	}
    public static function formatTime(Seconds:Float, ShowMS:Bool = false):String
    	{
    		var timeString:String = Std.int(Seconds / 60) + ":";
    		var timeStringHelper:Int = Std.int(Seconds) % 60;
    		if (timeStringHelper < 10)
    		{
    			timeString += "0";
    		}
    		timeString += timeStringHelper;
    		if (ShowMS)
    		{
    			timeString += ".";
    			timeStringHelper = Std.int((Seconds - Std.int(Seconds)) * 100);
    			if (timeStringHelper < 10)
    			{
    				timeString += "0";
    			}
    			timeString += timeStringHelper;
    		}

    		return timeString;
    	}
    public static function getClassName(objectOrClass:Dynamic, simple:Bool = false):String
    	{
    		var cl:Class<Dynamic>;
    		if ((objectOrClass is Class))
    			cl = cast objectOrClass;
    		else
    			cl = Type.getClass(objectOrClass);

    		return formatPackage(Type.getClassName(cl), simple);
    	}
    public static function getDebugString(LabelValuePairs:Array<LabelValuePair>):String
    	{
    		var output:String = "(";
    		for (pair in LabelValuePairs)
    		{
    			output += (pair.label + ": ");
    			var value:Dynamic = pair.value;
    			if ((value is Float))
    			{
    				value = FlxMath.roundDecimal(cast value, FlxG.debugger.precision);
    			}
    			output += (value + " | ");
    			pair.put(); // free for recycling
    		}
    		// remove the | of the last item, we don't want that at the end
    		output = output.substr(0, output.length - 2).trim();
    		return (output + ")");
    	}
    public static function getDomain(url:String):String
    	{
    		var host:String = getHost(url);

    		var isLocalhostOrIpAddress:EReg = ~/^(localhost|[0-9.]+|\[[a-f0-9:.]+\])$/i;
    		var domainFromHost:EReg = ~/^(?:[a-z0-9\-]+\.)*([a-z0-9\-]+\.[a-z0-9\-]+)$/i;
    		if (!isLocalhostOrIpAddress.match(host) && domainFromHost.match(host))
    		{
    			var domain = domainFromHost.matched(1);
    			return (domain != null) ? domain.toLowerCase() : "";
    		}

    		return "";
    	}
    public static function getEnumName(enumValueOrEnum:OneOfTwo<EnumValue, Enum<Dynamic>>, simple:Bool = false):String
    	{
    		var e:Enum<Dynamic>;
    		if ((enumValueOrEnum is Enum))
    			e = cast enumValueOrEnum;
    		else
    			e = Type.getEnum(enumValueOrEnum);

    		return formatPackage(Type.getEnumName(e), simple);
    	}
    public static function getHost(url:String):String
    	{
    		var hostFromURL:EReg = ~/^(?:[a-z][a-z0-9+\-.]*:\/\/)?(?:[a-z0-9\-._~%!$&'()*+,;=]+@)?([a-z0-9\-._~%]{3,}|\[[a-f0-9:.]+\])?(?::[0-9]+)?/i;
    		if (hostFromURL.match(url))
    		{
    			var host = hostFromURL.matched(1);
    			return (host != null) ? host.urlDecode().toLowerCase() : "";
    		}

    		return "";
    	}
    public static function htmlFormat(Text:String, Size:Int = 12, Color:String = "FFFFFF", Bold:Bool = false, Italic:Bool = false,
    			Underlined:Bool = false):String
    	{
    		var prefix:String = "<font size='" + Size + "' color='#" + Color + "'>";
    		var suffix:String = "</font>";

    		if (Bold)
    		{
    			prefix = "<b>" + prefix;
    			suffix = suffix + "</b>";
    		}
    		if (Italic)
    		{
    			prefix = "<i>" + prefix;
    			suffix = suffix + "</i>";
    		}
    		if (Underlined)
    		{
    			prefix = "<u>" + prefix;
    			suffix = suffix + "</u>";
    		}

    		return prefix + Text + suffix;
    	}
    public function imageToCSV():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxStringUtil.imageToCSV");
    }
    public static inline function insert(s:String, pos:Int, insertion:String):String
    	{
    		return s.substring(0, pos) + insertion + s.substr(pos);
    	}
    public static inline function isNullOrEmpty(s:String):Bool
    	{
    		return s == null || s.length == 0;
    	}
    public static inline function remove(s:String, sub:String):String
    	{
    		return s.replace(sub, "");
    	}
    public static inline function sameClassName(Obj1:Dynamic, Obj2:Dynamic, Simple:Bool = true):Bool
    	{
    		return (getClassName(Obj1, Simple) == getClassName(Obj2, Simple));
    	}
    public static function sortAlphabetically(list:Array<String>):Array<String>
    	{
    		list.sort(function(a, b)
    		{
    			a = a.toLowerCase();
    			b = b.toLowerCase();
    			if (a < b)
    				return -1;
    			if (a > b)
    				return 1;
    			return 0;
    		});
    		return list;
    	}
    public static function toFloatArray(Data:String):Array<Float>
    	{
    		if ((Data != null) && (Data != ""))
    		{
    			var strArray:Array<String> = Data.split(",");
    			var fArray:Array<Float> = new Array<Float>();
    			for (str in strArray)
    			{
    				fArray.push(Std.parseFloat(str));
    			}
    			return fArray;
    		}
    		return null;
    	}
    public static function toIntArray(Data:String):Array<Int>
    	{
    		if ((Data != null) && (Data != ""))
    		{
    			var strArray:Array<String> = Data.split(",");
    			var iArray:Array<Int> = new Array<Int>();
    			for (str in strArray)
    			{
    				iArray.push(Std.parseInt(str));
    			}
    			return iArray;
    		}
    		return null;
    	}
    public static function toTitleCase(str:String):String 
    	{
    		var exempt:Array<String> = ["a", "an", "the", "at", "by", "for", "in", "of", "on", "to", "up", "and", "as", "but", "or", "nor"];
    		var words:Array<String> = str.toLowerCase().split(" ");

    		for (i in 0...words.length) 
    		{
    			if (isRomanNumeral(words[i]))
    				words[i] = words[i].toUpperCase();
    			else if (i == 0 || exempt.indexOf(words[i]) == -1)
    				words[i] = words[i].charAt(0).toUpperCase() + words[i].substr(1);
    		}

    		return words.join(" ");

    	}
    public static function toUnderscoreCase(str:String):String 
    	{
    		var regex = ~/[^a-z0-9]+/g;
    		return regex.replace(str.toLowerCase(), '_');
    	}
}
