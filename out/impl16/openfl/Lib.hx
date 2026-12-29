package openfl;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Lib {
    // ---- 字段（成员表实证，2 个）----
    public var application:Dynamic;
    public var current:Dynamic;

    public function as():Dynamic {
        throw new haxe.Exception("TODO openfl.Lib.as");
    }
    public static function attach(name:String):MovieClip
    	{
    		#if flash
    		return cast flash.Lib.attach(name);
    		#else
    		return new MovieClip();
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.Lib.boot");
    }
    public static function clearInterval(id:UInt):Void
    	{
    		if (__timers.exists(id))
    		{
    			var timer = __timers[id];
    			timer.stop();
    			__timers.remove(id);
    		}
    	}
    public static function clearTimeout(id:UInt):Void
    	{
    		if (__timers.exists(id))
    		{
    			var timer = __timers[id];
    			timer.stop();
    			__timers.remove(id);
    		}
    	}
    public static function getClassByAlias(aliasName:String):Class<Dynamic>
    	{
    		#if flash
    		return untyped __global__["flash.net.getClassByAlias"](aliasName);
    		#else
    		if (!__registeredClassAliases.exists(aliasName))
    		{
    			throw new Error('Class $aliasName could not be found.');
    		}
    		return __registeredClassAliases.get(aliasName);
    		#end
    	}
    public static function getDefinitionByName(name:String):Class<Dynamic>
    	{
    		if (name == null) return null;
    		name = StringTools.replace(name, "::", ".");
    		#if flash
    		if (StringTools.startsWith(name, "openfl."))
    		{
    			var value = Type.resolveClass(name);
    			if (value == null) value = Type.resolveClass(StringTools.replace(name, "openfl.", "flash."));
    			return value;
    		}
    		#end
    		return Type.resolveClass(name);
    	}
    public static function getQualifiedClassName(value:Dynamic):String
    	{
    		if (value == null) return null;
    		var ref = (value is Class) ? value : Type.getClass(value);
    		if (ref == null)
    		{
    			if ((value is Bool) || value == Bool) return "Bool";
    			else if ((value is Int) || value == Int) return "Int";
    			else if ((value is Float) || value == Float) return "Float";
    			// TODO: Array? Map?
    			else
    				return null;
    		}
    		return Type.getClassName(ref);
    	}
    public static function getQualifiedSuperclassName(value:Dynamic):String
    	{
    		if (value == null) return null;
    		var ref = (value is Class) ? value : Type.getClass(value);
    		if (ref == null) return null;
    		var parentRef = Type.getSuperClass(ref);
    		if (parentRef == null) return null;
    		return Type.getClassName(parentRef);
    	}
    public static function getTimer():Int
    	{
    		#if lime
    		#if flash
    		return flash.Lib.getTimer();
    		#else
    		return System.getTimer();
    		#end
    		#else
    		return 0;
    		#end
    	}
    public static function getURL(request:URLRequest, target:String = null):Void
    	{
    		navigateToURL(request, target);
    	}
    public function get_application():Dynamic {
        return application;
    }
    public function get_current():Dynamic {
        return current;
    }
    public static function isXMLName(name:String):Bool
    	{
    		#if flash
    		return untyped __global__["isXMLName"](name);
    		#else
    		if (name == null)
    		{
    			return false;
    		}
    		// can't start with invalid characters
    		if (!~/^[a-zA-Z_]/.match(name))
    		{
    			return false;
    		}
    		// can't start with the string "xml" (case insensitive)
    		if (~/^[xX][mM][lL]/.match(name))
    		{
    			return false;
    		}
    		// can't contain invalid characters
    		if (!~/^[a-zA-Z0-9_\-\.]+$/.match(name))
    		{
    			return false;
    		}
    		return true;
    		#end
    	}
    public static function navigateToURL(request:URLRequest, window:String = null):Void
    	{
    		if (window == null)
    		{
    			window = "_blank";
    		}

    		#if flash
    		return flash.Lib.getURL(request, window);
    		#elseif lime
    		var uri = request.url;

    		if (Type.typeof(request.data) == Type.ValueType.TObject)
    		{
    			var query = "";
    			var fields = Reflect.fields(request.data);

    			for (field in fields)
    			{
    				if (query.length > 0) query += "&";
    				query += StringTools.urlEncode(field) + "=" + StringTools.urlEncode(Std.string(Reflect.field(request.data, field)));
    			}

    			if (uri.indexOf("?") > -1)
    			{
    				uri += "&" + query;
    			}
    			else
    			{
    				uri += "?" + query;
    			}
    		}

    		System.openURL(uri, window);
    		#end
    	}
    @SuppressWarnings("checkstyle:NullableParameter")
    	public static function notImplemented(?posInfo:PosInfos):Void
    	{
    		var api = posInfo.className + "." + posInfo.methodName;

    		if (!__sentWarnings.exists(api))
    		{
    			__sentWarnings.set(api, true);

    			Log.warn(posInfo.methodName + " is not implemented", posInfo);
    		}
    	}
    public static function preventDefaultTouchMove():Void
    	{
    		#if (js && html5)
    		Browser.document.addEventListener("touchmove", function(evt:js.html.Event):Void
    		{
    			evt.preventDefault();
    		}, false);
    		#end
    	}
    public static function registerClassAlias(aliasName:String, classObject:Class<Dynamic>):Void
    	{
    		#if flash
    		untyped __global__["flash.net.registerClassAlias"](aliasName, classObject);
    		#else
    		if (classObject == null)
    		{
    			throw new TypeError("Parameter classObject must be non-null");
    		}
    		if (aliasName == null)
    		{
    			throw new TypeError("Parameter aliasName must be non-null");
    		}
    		__registeredClassAliases.set(aliasName, classObject);
    		__registeredClasses.set(classObject, aliasName);
    		#end
    	}
    public static function sendToURL(request:URLRequest):Void
    	{
    		var urlLoader = new URLLoader();
    		urlLoader.load(request);
    	}
    public static function setInterval(closure:Function, delay:Int, args:Array<Dynamic> = null):UInt
    	{
    		var id = ++__lastTimerID;
    		var timer = new Timer(delay);
    		__timers[id] = timer;
    		timer.run = function()
    		{
    			#if flash
    			Reflect.callMethod(closure, closure, args == null ? [] : args);
    			#else
    			if (Lib.current != null && Lib.current.stage != null && Lib.current.stage.__uncaughtErrorEvents.__enabled)
    			{
    				try
    				{
    					Reflect.callMethod(closure, closure, args == null ? [] : args);
    				}
    				catch (e:Dynamic)
    				{
    					Lib.current.stage.__handleError(e);
    				}
    			}
    			else
    			{
    				Reflect.callMethod(closure, closure, args == null ? [] : args);
    			}
    			#end
    		};
    		return id;
    	}
    public static function setTimeout(closure:Function, delay:Int, args:Array<Dynamic> = null):UInt
    	{
    		var id = ++__lastTimerID;
    		__timers[id] = Timer.delay(function()
    		{
    			__timers.remove(id);
    			#if flash
    			Reflect.callMethod(closure, closure, args == null ? [] : args);
    			#else
    			if (Lib.current != null && Lib.current.stage != null && Lib.current.stage.__uncaughtErrorEvents.__enabled)
    			{
    				try
    				{
    					Reflect.callMethod(closure, closure, args == null ? [] : args);
    				}
    				catch (e:Dynamic)
    				{
    					Lib.current.stage.__handleError(e);
    				}
    			}
    			else
    			{
    				Reflect.callMethod(closure, closure, args == null ? [] : args);
    			}
    			#end
    		}, delay);
    		return id;
    	}
    public static function trace(arg:Dynamic):Void
    	{
    		haxe.Log.trace(arg);
    	}
}
