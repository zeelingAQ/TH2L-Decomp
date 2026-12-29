package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SharedObject {

    @:noCompletion private static function __getPath(localPath:String, name:String):String
    	{
    		#if lime
    		var path = System.applicationStorageDirectory + "/" + localPath + "/";

    		name = StringTools.replace(name, "//", "/");
    		name = StringTools.replace(name, "//", "/");

    		if (StringTools.startsWith(name, "/"))
    		{
    			name = name.substr(1);
    		}

    		if (StringTools.endsWith(name, "/"))
    		{
    			name = name.substring(0, name.length - 1);
    		}

    		if (name.indexOf("/") > -1)
    		{
    			var split = name.split("/");
    			name = "";

    			for (i in 0...(split.length - 1))
    			{
    				name += "#" + split[i] + "/";
    			}

    			name += split[split.length - 1];
    		}

    		return path + name + ".sol";
    		#else
    		return name + ".sol";
    		#end
    	}
    @:noCompletion private static function __mkdir(directory:String):Void
    	{
    		// TODO: Move this to Lime somewhere?

    		#if sys
    		directory = StringTools.replace(directory, "\\", "/");
    		var total = "";

    		if (directory.substr(0, 1) == "/")
    		{
    			total = "/";
    		}

    		var parts = directory.split("/");
    		var oldPath = "";

    		if (parts.length > 0 && parts[0].indexOf(":") > -1)
    		{
    			oldPath = Sys.getCwd();
    			Sys.setCwd(parts[0] + "\\");
    			parts.shift();
    		}

    		for (part in parts)
    		{
    			if (part != "." && part != "")
    			{
    				if (total != "" && total != "/")
    				{
    					total += "/";
    				}

    				total += part;

    				if (!FileSystem.exists(total))
    				{
    					FileSystem.createDirectory(total);
    				}
    			}
    		}

    		if (oldPath != "")
    		{
    			Sys.setCwd(oldPath);
    		}
    		#end
    	}
    @:noCompletion private static function __resolveClass(name:String):Class<Dynamic>
    	{
    		if (name != null)
    		{
    			if (StringTools.startsWith(name, "neash."))
    			{
    				name = StringTools.replace(name, "neash.", "openfl.");
    			}

    			if (StringTools.startsWith(name, "native."))
    			{
    				name = StringTools.replace(name, "native.", "openfl.");
    			}

    			if (StringTools.startsWith(name, "flash."))
    			{
    				name = StringTools.replace(name, "flash.", "openfl.");
    			}

    			if (StringTools.startsWith(name, "openfl._v2."))
    			{
    				name = StringTools.replace(name, "openfl._v2.", "openfl.");
    			}

    			if (StringTools.startsWith(name, "openfl._legacy."))
    			{
    				name = StringTools.replace(name, "openfl._legacy.", "openfl.");
    			}

    			return Type.resolveClass(name);
    		}

    		return null;
    	}
    @:noCompletion private static function application_onExit(_):Void
    	{
    		for (sharedObject in __sharedObjects)
    		{
    			sharedObject.flush();
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.net.SharedObject.boot");
    }
    public function clear():Void
    	{
    		data = {};

    		try
    		{
    			#if (js && html5)
    			var storage = Browser.getLocalStorage();

    			if (storage != null)
    			{
    				storage.removeItem(__localPath + ":" + __name);
    			}
    			#else
    			var path = __getPath(__localPath, __name);

    			if (FileSystem.exists(path))
    			{
    				FileSystem.deleteFile(path);
    			}
    			#end
    		}
    		catch (e:Dynamic) {}
    	}
    public function close():Void;
    	public function connect(myConnection:NetConnection, params:String = null):Void;
    	public static function deleteAll(url:String):Int;
    	public function flush(minDiskSpace:Int = 0):SharedObjectFlushStatus;
    	public static function getDiskUsage(url:String):Int;
    	public static function getLocal(name:String, localPath:String = null, secure:Bool = false):SharedObject;
    	public static function getRemote(name:String, remotePath:String = null, persistence:Dynamic = false, secure:Bool = false):SharedObject;
    	public function send(?p1:Dynamic, ?p2:Dynamic, ?p3:Dynamic, ?p4:Dynamic, ?p5:Dynamic):Void;
    	public function setDirty(propertyName:String):Void;
    	public function setProperty(propertyName:String, value:Object = null):Void;
    public function connect(myConnection:NetConnection, params:String = null):Void
    	{
    		openfl.utils._internal.Lib.notImplemented();
    	}
    public function flush(minDiskSpace:Int = 0):SharedObjectFlushStatus
    	{
    		if (Reflect.fields(data).length == 0)
    		{
    			return SharedObjectFlushStatus.FLUSHED;
    		}

    		var encodedData = Serializer.run(data);

    		try
    		{
    			#if (js && html5)
    			var storage = Browser.getLocalStorage();

    			if (storage != null)
    			{
    				storage.removeItem(__localPath + ":" + __name);
    				storage.setItem(__localPath + ":" + __name, encodedData);
    			}
    			#else
    			var path = __getPath(__localPath, __name);
    			var directory = Path.directory(path);

    			if (!FileSystem.exists(directory))
    			{
    				__mkdir(directory);
    			}

    			var output = File.write(path, false);
    			output.writeString(encodedData);
    			output.close();
    			#end
    		}
    		catch (e:Dynamic)
    		{
    			return SharedObjectFlushStatus.PENDING;
    		}

    		return SharedObjectFlushStatus.FLUSHED;
    	}
    public static function getLocal(name:String, localPath:String = null, secure:Bool = false /* note: unsupported**/):SharedObject
    	{
    		var illegalValues = [" ", "~", "%", "&", "\\", ";", ":", "\"", "'", ",", "<", ">", "?", "#"];
    		var allowed = true;

    		if (name == null || name == "")
    		{
    			allowed = false;
    		}
    		else
    		{
    			for (value in illegalValues)
    			{
    				if (name.indexOf(value) > -1)
    				{
    					allowed = false;
    					break;
    				}
    			}
    		}

    		if (!allowed)
    		{
    			throw new Error("Error #2134: Cannot create SharedObject.");
    			return null;
    		}

    		if (__sharedObjects == null)
    		{
    			__sharedObjects = new Map();
    			// Lib.application.onExit.add (application_onExit);
    			#if lime
    			if (Application.current != null)
    			{
    				Application.current.onExit.add(application_onExit);
    			}
    			#end
    		}

    		var id = localPath + "/" + name;

    		if (!__sharedObjects.exists(id))
    		{
    			var encodedData:String = null;

    			try
    			{
    				#if (js && html5)
    				var storage = Browser.getLocalStorage();

    				if (localPath == null)
    				{
    					// Check old default path, first
    					if (storage != null)
    					{
    						encodedData = storage.getItem(Browser.window.location.href + ":" + name);
    						storage.removeItem(Browser.window.location.href + ":" + name);
    					}

    					localPath = Browser.window.location.pathname;
    				}

    				if (storage != null && encodedData == null)
    				{
    					encodedData = storage.getItem(localPath + ":" + name);
    				}
    				#else
    				if (localPath == null) localPath = "";

    				var path = __getPath(localPath, name);

    				if (FileSystem.exists(path))
    				{
    					encodedData = File.getContent(path);
    				}
    				#end
    			}
    			catch (e:Dynamic) {}

    			var sharedObject = new SharedObject();
    			sharedObject.data = {};
    			sharedObject.__localPath = localPath;
    			sharedObject.__name = name;

    			if (encodedData != null && encodedData != "")
    			{
    				try
    				{
    					var unserializer = new Unserializer(encodedData);
    					unserializer.setResolver(cast {resolveEnum: Type.resolveEnum, resolveClass: __resolveClass});
    					sharedObject.data = unserializer.unserialize();
    				}
    				catch (e:Dynamic) {}
    			}

    			__sharedObjects.set(id, sharedObject);
    		}

    		return __sharedObjects.get(id);
    	}
    public static function getRemote(name:String, remotePath:String = null, persistence:Dynamic = false, secure:Bool = false):SharedObject
    	{
    		openfl.utils._internal.Lib.notImplemented();

    		return null;
    	}
    private function get_size():UInt;
    	private function set_client(value:Dynamic):Dynamic;
    	private function set_fps(value:Float):Float;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private static function set_preventBackup(value:Bool):Bool;
    	#end
    }
    #else
    typedef SharedObject = openfl.net.SharedObject;
    #end
    private function new();
    	public function clear():Void;
    	public function close():Void;
    	public function connect(myConnection:NetConnection, params:String = null):Void;
    	public static function deleteAll(url:String):Int;
    	public function flush(minDiskSpace:Int = 0):SharedObjectFlushStatus;
    	public static function getDiskUsage(url:String):Int;
    	public static function getLocal(name:String, localPath:String = null, secure:Bool = false):SharedObject;
    	public static function getRemote(name:String, remotePath:String = null, persistence:Dynamic = false, secure:Bool = false):SharedObject;
    	public function send(?p1:Dynamic, ?p2:Dynamic, ?p3:Dynamic, ?p4:Dynamic, ?p5:Dynamic):Void;
    	public function setDirty(propertyName:String):Void;
    	public function setProperty(propertyName:String, value:Object = null):Void;
    public function send(args:Array<Dynamic>):Void
    	{
    		openfl.utils._internal.Lib.notImplemented();
    	}
    public function setDirty(propertyName:String):Void {}
    public function setProperty(propertyName:String, value:Object = null):Void
    	{
    		if (data != null)
    		{
    			Reflect.setField(data, propertyName, value);
    		}
    	}
}
