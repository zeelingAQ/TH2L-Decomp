package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SharedObject {

    public function __getPath():Dynamic {
        throw new haxe.Exception("TODO openfl.net.SharedObject.__getPath");
    }
    public function __mkdir():Dynamic {
        throw new haxe.Exception("TODO openfl.net.SharedObject.__mkdir");
    }
    public function __resolveClass():Dynamic {
        throw new haxe.Exception("TODO openfl.net.SharedObject.__resolveClass");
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
