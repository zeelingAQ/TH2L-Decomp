package hxvlc.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Handle {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.boot");
    }
    public static function dispose():Void
    	{
    		if (sharedInstance == null)
    			return;

    		sharedInstance.destroy();
    		sharedInstance = null;
    	}
    public function get_changeset():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.get_changeset");
    }
    public function get_clock():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.get_clock");
    }
    public function get_compiler():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.get_compiler");
    }
    public function get_version():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.get_version");
    }
    public static function init(?options:Array<String>):Bool
    	{
    		if (!loading)
    		{
    			var result:Bool = true;

    			loading = true;

    			if (sharedInstance == null)
    			{
    				sharedInstance = new Instance(options);

    				if (sharedInstance?.nativeInstance != null)
    				{
    					#if HXVLC_LOGGING
    					sharedInstance.setLog(function(info:haxe.PosInfos, level:Int, msg:String):Void
    					{
    						var message:String = msg;

    						#if HXVLC_SHOW_LOG_TYPE
    						switch (level)
    						{
    							case 0: /** Debug message */
    								message = '[DEBUG] $message';
    							case 2: /** Important informational message */
    								message = '[NOTICE] $message';
    							case 3: /** Warning (potential error) message */
    								message = '[WARNING] $message';
    							case 4: /** Error message */
    								message = '[ERROR] $message';
    						}
    						#end

    						haxe.Log.trace(message, info);
    					});
    					#end
    				}
    				else
    				{
    					sharedInstance = null;

    					final errmsg:String = LibVLC.errmsg();

    					if (errmsg != null && errmsg.length > 0)
    						throw 'Failed to initialize the global instance of LibVLC: $errmsg';
    					else
    						throw 'Failed to initialize the global instance of LibVLC';

    					result = false;
    				}
    			}

    			loading = false;

    			return result;
    		}

    		return false;
    	}
    public static function initAsync(?options:Array<String>, ?finishCallback:Bool->Void):Void
    	{
    		if (loading)
    			return;

    		MainLoop.addThread(function():Void
    		{
    			final success:Bool = init(options);

    			if (finishCallback != null)
    				MainLoop.runInMainThread(finishCallback.bind(success));
    		});
    	}
    public function initWithRetry():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.initWithRetry");
    }
    public function setupEnvVariables():Dynamic {
        throw new haxe.Exception("TODO hxvlc.util.Handle.setupEnvVariables");
    }
}
