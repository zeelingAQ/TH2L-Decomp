package flxanimate.format;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PropertyList {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flxanimate.format.PropertyList.boot");
    }
    static public function parse(text:String):Dynamic
    	{
    		var fast = new Access(Xml.parse(text).firstElement());
    		return fast.hasNode.dict ? parseDict(fast.node.dict) : {};
    	}
    static function parseDate(text:String):Date
    	{
    		if (!_dateRegex.match(text))
    		{
    			throw 'Invalid date "' + text + '" (only yyyy-mm-dd and yyyy-mm-ddThh:mm:ssZ supported)';
    		}
    		text = _dateRegex.matched(1);
    		if (_dateRegex.matched(2) != null)
    		{
    			text += ' ' + _dateRegex.matched(2);
    		}
    		return Date.fromString(text);
    	}
    static function parseDict(node:Access):Dynamic
    	{
    		var key:String = null;
    		var result:Dynamic = {};
    		for (childNode in node.elements)
    		{
    			if (childNode.name == 'key')
    			{
    				key = childNode.innerData;
    			}
    			else if (key != null)
    			{
    				Reflect.setField(result, key, parseValue(childNode));
    			}
    		}
    		return result;
    	}
    static function parseValue(node:Access):Dynamic
    	{
    		var value:Dynamic = null;
    		switch (node.name)
    		{
    			case 'array':
    				value = new Array<Dynamic>();
    				for (childNode in node.elements)
    				{
    					value.push(parseValue(childNode));
    				}

    			case 'dict':
    				value = parseDict(node);

    			case 'date':
    				value = parseDate(node.innerData);

    			case 'string':
    				var thing:Dynamic = node.innerData;
    				if (thing.charAt(0) == "{")
    				{
    					thing = StringTools.replace(thing, "{", "");
    					thing = StringTools.replace(thing, "}", "");
    					thing = thing.split(",");
    				}
    				value = thing;
    			case 'data':
    				value = node.innerData;

    			case 'true':
    				value = true;

    			case 'false':
    				value = false;

    			case 'real':
    				value = Std.parseFloat(node.innerData);

    			case 'integer':
    				value = Std.parseInt(node.innerData);
    		}
    		return value;
    	}
    }
}
