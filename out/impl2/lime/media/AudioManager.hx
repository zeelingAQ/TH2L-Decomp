package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AudioManager {
    // ---- 字段（成员表实证，6 个）----
    public var init:Dynamic;
    public var update:Dynamic;
    public var resume:Dynamic;
    public var shutdown:Dynamic;
    public var suspend:Dynamic;
    public var __deviceEventCallback:Dynamic;

    public function __deviceEventCallback():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioManager.__deviceEventCallback");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioManager.boot");
    }
    public static function init(context:AudioContext = null)
    	{
    		if (AudioManager.context == null)
    		{
    			if (context == null)
    			{
    				AudioManager.context = new AudioContext();
    				context = AudioManager.context;

    				#if !lime_doc_gen
    				if (context.type == OPENAL)
    				{
    					var alc = context.openal;

    					var device = alc.openDevice();
    					var ctx = alc.createContext(device);
    					alc.makeContextCurrent(ctx);
    					alc.processContext(ctx);
    				}
    				#end
    			}

    			AudioManager.context = context;

    			#if (lime_cffi && !macro && lime_openal && (ios || tvos || mac))
    			var timer = new Timer(100);
    			timer.run = function()
    			{
    				NativeCFFI.lime_al_cleanup();
    			};
    			#end
    		}
    	}
    public static function resume():Void
    	{
    		#if !lime_doc_gen
    		if (context != null && context.type == OPENAL)
    		{
    			var alc = context.openal;
    			var currentContext = alc.getCurrentContext();

    			if (currentContext != null)
    			{
    				var device = alc.getContextsDevice(currentContext);
    				alc.resumeDevice(device);
    				alc.processContext(currentContext);
    			}
    		}
    		#end
    	}
    public static function shutdown():Void
    	{
    		#if !lime_doc_gen
    		if (context != null && context.type == OPENAL)
    		{
    			var alc = context.openal;
    			var currentContext = alc.getCurrentContext();

    			if (currentContext != null)
    			{
    				var device = alc.getContextsDevice(currentContext);
    				alc.makeContextCurrent(null);
    				alc.destroyContext(currentContext);

    				if (device != null)
    				{
    					alc.closeDevice(device);
    				}
    			}
    		}
    		#end

    		context = null;
    	}
    public static function suspend():Void
    	{
    		#if !lime_doc_gen
    		if (context != null && context.type == OPENAL)
    		{
    			var alc = context.openal;
    			var currentContext = alc.getCurrentContext();

    			if (currentContext != null)
    			{
    				alc.suspendContext(currentContext);
    				var device = alc.getContextsDevice(currentContext);

    				if (device != null)
    				{
    					alc.pauseDevice(device);
    				}
    			}
    		}
    		#end
    	}
    public function update():Dynamic {
        throw new haxe.Exception("TODO lime.media.AudioManager.update");
    }
}
