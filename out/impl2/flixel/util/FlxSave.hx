package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSave {
    // ---- 字段（成员表实证，15 个）----
    public var destroy:Dynamic;
    public var bind:Dynamic;
    public var mergeDataFrom:Dynamic;
    public var mergeData:Dynamic;
    public var close:Dynamic;
    public var flush:Dynamic;
    public var erase:Dynamic;
    public var checkStatus:Dynamic;
    public var get_name:Dynamic;
    public var get_path:Dynamic;
    public var get_isBound:Dynamic;
    public var isEmpty:Dynamic;
    public var hasInvalidChars:Dynamic;
    public var validate:Dynamic;
    public var validateAndWarn:Dynamic;

    public function bind(name:String, ?path:String, ?backupParser:(String, Exception)->Null<Any>):Bool
    	{
    		destroy();

    		name = validateAndWarn(name, "name");
    		if (path != null)
    			path = validateAndWarn(path, "path");

    		try
    		{
    			switch FlxSharedObject.getLocal(name, path)
    			{
    				case SUCCESS(sharedObject):
    					_sharedObject = sharedObject;
    					data = _sharedObject.data;
    					status = BOUND(name, path);
    					return true;
    				#if !flash
    				case FAILURE(PARSING(rawData, exception), sharedObject) if (backupParser != null):
    					// Use the provided backup parser
    					final parsedData = backupParser(rawData, exception);
    					if (parsedData == null)
    					{
    						status = LOAD_ERROR(PARSING(rawData, exception));
    						return false;
    					}

    					_sharedObject = sharedObject;
    					data = parsedData;
    					@:privateAccess
    					sharedObject.data = parsedData;
    					status = BOUND(name, path);
    					return true;
    				#end
    				case FAILURE(type, sharedObject):
    					_sharedObject = sharedObject;
    					status = LOAD_ERROR(type);
    					return false;
    			}
    		}
    		catch (e)
    		{
    			FlxG.log.error('Error:${e.message} name:"$name", path:"$path".');
    			destroy();
    			return false;
    		}
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxSave.boot");
    }
    function checkStatus():Bool
    	{
    		switch (status)
    		{
    			case BOUND(name, path):
    				return true;
    			case EMPTY:
    				FlxG.log.warn("You must call save.bind() before you can read or write data.");
    			case SAVE_ERROR(STORAGE):
    				FlxG.log.error("FlxSave is requesting extra storage space");
    			case SAVE_ERROR(ENCODING(e)):
    				FlxG.log.error('There was an problem encoding the save data: ${e.message}');
    			case LOAD_ERROR(IO(e)):
    				FlxG.log.error('IO ERROR: ${e.message}');
    			case LOAD_ERROR(INVALID_NAME(name, reason)):
    				FlxG.log.error('Invalid name:"$name", ${reason == null ? "" : reason}.');
    			case LOAD_ERROR(INVALID_PATH(path, reason)):
    				FlxG.log.error('Invalid path:"$path", ${reason == null ? "" : reason}.');
    			case LOAD_ERROR(PARSING(rawData, e)):
    				FlxG.log.error('Error parsing "$rawData", ${e.message}.');
    			case found:
    				throw 'Unexpected status: $found';
    		}
    		return false;
    	}
    public function close(minFileSize:Int = 0):Bool
    	{
    		var success = flush(minFileSize);
    		destroy();
    		return success;
    	}
    public function destroy():Void
    	{
    		_sharedObject = null;
    		status = EMPTY;
    		data = null;
    	}
    public function erase():Bool
    	{
    		if (!checkStatus())
    			return false;

    		_sharedObject.clear();
    		data = {};
    		return true;
    	}
    public function flush(minFileSize:Int = 0):Bool
    	{
    		if (!checkStatus())
    			return false;

    		try
    		{
    			final result = _sharedObject.flush(minFileSize);

    			if (result != FLUSHED)
    				status = SAVE_ERROR(STORAGE);
    		}
    		catch (e)
    		{
    			status = SAVE_ERROR(ENCODING(e));
    		}

    		checkStatus();

    		return isBound;
    	}
    inline function get_isBound()
    	{
    		return status.match(BOUND(_, _));
    	}
    function get_name()
    	{
    		return switch (status)
    		{
    			// can't use the pattern var `name` or it will break in 4.0.5
    			case BOUND(n, _): n;
    			default: null;
    		}
    	}
    function get_path()
    	{
    		return switch (status)
    		{
    			// can't use the pattern var `path` or it will break in 4.0.5
    			case BOUND(_, p): p;
    			default: null;
    		}
    	}
    static function hasInvalidChars(str:String)
    	{
    		#if html5
    		// most chars are fine on browsers
    		return true;
    		#else
    		return invalidChars.match(str);
    		#end
    	}
    public function isEmpty()
    	{
    		return data == null || Reflect.fields(data).length == 0;
    	}
    public function mergeData(sourceData:Dynamic, overwrite = false, minFileSize = 0)
    	{
    		var hasAnyField = false;
    		for (field in Reflect.fields(sourceData))
    		{
    			hasAnyField = true;
    			// Don't overwrite any existing data in the new save
    			if (overwrite || !Reflect.hasField(data, field))
    				Reflect.setField(data, field, Reflect.field(sourceData, field));
    		}

    		// save changes, if there are any
    		if (hasAnyField)
    			return flush(minFileSize);

    		return true;
    	}
    public function mergeDataFrom(name:String, ?path:String, overwrite = false, eraseSave = true, minFileSize = 0):Bool
    	{
    		if (!checkStatus())
    			return false;

    		final oldSave = new FlxSave();
    		// check old save location
    		if (oldSave.bind(name, path))
    		{
    			final success = mergeData(oldSave.data, overwrite, minFileSize);

    			if (eraseSave)
    				oldSave.erase();
    			oldSave.destroy();

    			// save changes, if there are any
    			return success;
    		}

    		oldSave.destroy();

    		return false;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.util.FlxSave.new");
    }
    static function validate(str:String)
    	{
    		#if html5
    		// most chars are fine on browsers
    		return str;
    		#else
    		return invalidChars.split(str).join("-");
    		#end
    	}
    static function validateAndWarn(str, fieldId:String)
    	{
    		var newStr = validate(str);
    		#if debug
    		if (newStr != str)
    			FlxG.log.warn('FlxSave $fieldId: "$str" contains invalid characters, using "$newStr" instead');
    		#end
    		return newStr;
    	}
}
