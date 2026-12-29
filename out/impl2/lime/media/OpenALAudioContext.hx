package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OpenALAudioContext {

    public function buffer3f(buffer:ALBuffer, param:Int, value1:Float, value2:Float, value3:Float):Void
    	{
    		AL.buffer3f(buffer, param, value1, value2, value3);
    	}
    public function buffer3i(buffer:ALBuffer, param:Int, value1:Int, value2:Int, value3:Int):Void
    	{
    		AL.buffer3i(buffer, param, value1, value2, value3);
    	}
    public function bufferData(buffer:ALBuffer, format:Int, data:ArrayBufferView, size:Int, freq:Int):Void
    	{
    		AL.bufferData(buffer, format, data, size, freq);
    	}
    public function bufferf(buffer:ALBuffer, param:Int, value:Float):Void
    	{
    		AL.bufferf(buffer, param, value);
    	}
    public function bufferfv(buffer:ALBuffer, param:Int, values:Array<Float>):Void
    	{
    		AL.bufferfv(buffer, param, values);
    	}
    public function bufferi(buffer:ALBuffer, param:Int, value:Int):Void
    	{
    		AL.bufferi(buffer, param, value);
    	}
    public function bufferiv(buffer:ALBuffer, param:Int, values:Array<Int>):Void
    	{
    		AL.bufferiv(buffer, param, values);
    	}
    public function closeDevice(device:ALDevice):Bool
    	{
    		return ALC.closeDevice(device);
    	}
    public function createBuffer():ALBuffer
    	{
    		return AL.createBuffer();
    	}
    public function createContext(device:ALDevice, attrlist:Array<Int> = null):ALContext
    	{
    		return ALC.createContext(device, attrlist);
    	}
    public function createSource():ALSource
    	{
    		return AL.createSource();
    	}
    public function deleteBuffer(buffer:ALBuffer):Void
    	{
    		AL.deleteBuffer(buffer);
    	}
    public function deleteBuffers(buffers:Array<ALBuffer>):Void
    	{
    		AL.deleteBuffers(buffers);
    	}
    public function deleteSource(source:ALSource):Void
    	{
    		AL.deleteSource(source);
    	}
    public function deleteSources(sources:Array<ALSource>):Void
    	{
    		AL.deleteSources(sources);
    	}
    public function destroyContext(context:ALContext):Void
    	{
    		if (context == null) return;
    		ALC.destroyContext(context);
    	}
    public function disable(capability:Int):Void
    	{
    		AL.disable(capability);
    	}
    public function distanceModel(distanceModel:Int):Void
    	{
    		AL.distanceModel(distanceModel);
    	}
    public function dopplerFactor(value:Float):Void
    	{
    		AL.dopplerFactor(value);
    	}
    public function dopplerVelocity(value:Float):Void
    	{
    		AL.dopplerVelocity(value);
    	}
    public function enable(capability:Int):Void
    	{
    		AL.enable(capability);
    	}
    public function eventCallbackSOFT():Dynamic {
        throw new haxe.Exception("TODO lime.media.OpenALAudioContext.eventCallbackSOFT");
    }
    public function eventControlSOFT():Dynamic {
        throw new haxe.Exception("TODO lime.media.OpenALAudioContext.eventControlSOFT");
    }
    public function genBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.media.OpenALAudioContext.genBuffer");
    }
    public function genBuffers(n:Int):Array<ALBuffer>
    	{
    		return AL.genBuffers(n);
    	}
    public function genSource():Dynamic {
        throw new haxe.Exception("TODO lime.media.OpenALAudioContext.genSource");
    }
    public function genSources(n:Int):Array<ALSource>
    	{
    		return AL.genSources(n);
    	}
    public function getBoolean(param:Int):Bool
    	{
    		return AL.getBoolean(param);
    	}
    public function getBooleanv(param:Int, count:Int = 1):Array<Bool>
    	{
    		return AL.getBooleanv(param, count);
    	}
    public function getBuffer3f(buffer:ALBuffer, param:Int):Array<Float>
    	{
    		return AL.getBuffer3f(buffer, param);
    	}
    public function getBuffer3i(buffer:ALBuffer, param:Int):Array<Int>
    	{
    		return AL.getBuffer3i(buffer, param);
    	}
    public function getBufferf(buffer:ALBuffer, param:Int):Float
    	{
    		return AL.getBufferf(buffer, param);
    	}
    public function getBufferfv(buffer:ALBuffer, param:Int, count:Int = 1):Array<Float>
    	{
    		return AL.getBufferfv(buffer, param, count);
    	}
    public function getBufferi(buffer:ALBuffer, param:Int):Int
    	{
    		return AL.getBufferi(buffer, param);
    	}
    public function getBufferiv(buffer:ALBuffer, param:Int, count:Int = 1):Array<Int>
    	{
    		return AL.getBufferiv(buffer, param, count);
    	}
    public function getContextsDevice(context:ALContext):ALDevice
    	{
    		if (context == null) return null;
    		return ALC.getContextsDevice(context);
    	}
    public function getCurrentContext():ALContext
    	{
    		return ALC.getCurrentContext();
    	}
    public function getDouble(param:Int):Float
    	{
    		return AL.getDouble(param);
    	}
    public function getDoublev(param:Int, count:Int = 1):Array<Float>
    	{
    		return AL.getDoublev(param, count);
    	}
    public function getEnumValue(ename:String):Int
    	{
    		return AL.getEnumValue(ename);
    	}
    public function getError(device:ALDevice = null):Int
    	{
    		if (device == null)
    		{
    			return AL.getError();
    		}
    		else
    		{
    			return ALC.getError(device);
    		}
    	}
    public function getErrorString(device:ALDevice = null):String
    	{
    		if (device == null)
    		{
    			return AL.getErrorString();
    		}
    		else
    		{
    			return ALC.getErrorString(device);
    		}
    	}
    public function getFloat(param:Int):Float
    	{
    		return AL.getFloat(param);
    	}
    public function getFloatv(param:Int, count:Int = 1):Array<Float>
    	{
    		return AL.getFloatv(param, count);
    	}
    public function getInteger(param:Int):Int
    	{
    		return AL.getInteger(param);
    	}
    public function getIntegerv(param:Int, count:Int = 1, device:ALDevice = null):Array<Int>
    	{
    		if (device == null)
    		{
    			return AL.getIntegerv(param, count);
    		}
    		else
    		{
    			return ALC.getIntegerv(device, param, count);
    		}
    	}
    public function getListener3f(param:Int):Array<Float>
    	{
    		return AL.getListener3f(param);
    	}
    public function getListener3i(param:Int):Array<Int>
    	{
    		return AL.getListener3i(param);
    	}
    public function getListenerf(param:Int):Float
    	{
    		return AL.getListenerf(param);
    	}
    public function getListenerfv(param:Int, count:Int = 1):Array<Float>
    	{
    		return AL.getListenerfv(param, count);
    	}
    public function getListeneri(param:Int):Int
    	{
    		return AL.getListeneri(param);
    	}
    public function getListeneriv(param:Int, count:Int = 1):Array<Int>
    	{
    		return AL.getListeneriv(param, count);
    	}
    public function getProcAddress(fname:String):Dynamic
    	{
    		return AL.getProcAddress(fname);
    	}
    public function getSource3f(source:ALSource, param:Int):Array<Float>
    	{
    		return AL.getSource3f(source, param);
    	}
    public function getSource3i(source:ALSource, param:Int):Array<Int>
    	{
    		return AL.getSource3i(source, param);
    	}
    public function getSourcef(source:ALSource, param:Int):Float
    	{
    		return AL.getSourcef(source, param);
    	}
    public function getSourcefv(source:ALSource, param:Int, count:Int = 1):Array<Float>
    	{
    		return AL.getSourcefv(source, param);
    	}
    public function getSourcei(source:ALSource, param:Int):Dynamic
    	{
    		return AL.getSourcei(source, param);
    	}
    public function getSourceiv(source:ALSource, param:Int, count:Int = 1):Array<Int>
    	{
    		return AL.getSourceiv(source, param, count);
    	}
    public function getString(param:Int, device:ALDevice = null):String
    	{
    		if (device == null)
    		{
    			return AL.getString(param);
    		}
    		else
    		{
    			return ALC.getString(device, param);
    		}
    	}
    public function isBuffer(buffer:ALBuffer):Bool
    	{
    		return AL.isBuffer(buffer);
    	}
    public function isEnabled(capability:Int):Bool
    	{
    		return AL.isEnabled(capability);
    	}
    public function isExtensionPresent(extname:String):Bool
    	{
    		return AL.isExtensionPresent(extname);
    	}
    public function isSource(source:ALSource):Bool
    	{
    		return AL.isSource(source);
    	}
    public function listener3f(param:Int, value1:Float, value2:Float, value3:Float):Void
    	{
    		AL.listener3f(param, value1, value2, value3);
    	}
    public function listener3i(param:Int, value1:Int, value2:Int, value3:Int):Void
    	{
    		AL.listener3i(param, value1, value2, value3);
    	}
    public function listenerf(param:Int, value:Float):Void
    	{
    		AL.listenerf(param, value);
    	}
    public function listenerfv(param:Int, values:Array<Float>):Void
    	{
    		AL.listenerfv(param, values);
    	}
    public function listeneri(param:Int, value:Int):Void
    	{
    		AL.listeneri(param, value);
    	}
    public function listeneriv(param:Int, values:Array<Int>):Void
    	{
    		AL.listeneriv(param, values);
    	}
    public function makeContextCurrent(context:ALContext):Bool
    	{
    		return ALC.makeContextCurrent(context);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.media.OpenALAudioContext.new");
    }
    public function openDevice(deviceName:String = null):ALDevice
    	{
    		return ALC.openDevice(deviceName);
    	}
    public function pauseDevice(device:ALDevice):Void
    	{
    		ALC.pauseDevice(device);
    	}
    public function processContext(context:ALContext):Void
    	{
    		ALC.processContext(context);
    	}
    public function reopenDeviceSOFT():Dynamic {
        throw new haxe.Exception("TODO lime.media.OpenALAudioContext.reopenDeviceSOFT");
    }
    public function resumeDevice(device:ALDevice):Void
    	{
    		ALC.resumeDevice(device);
    	}
    public function source3f(source:ALSource, param:Int, value1:Float, value2:Float, value3:Float):Void
    	{
    		AL.source3f(source, param, value1, value2, value3);
    	}
    public function source3i(source:ALSource, param:Int, value1:Int, value2:Int, value3:Int):Void
    	{
    		AL.source3i(source, param, value1, value2, value3);
    	}
    public function sourcePause(source:ALSource):Void
    	{
    		AL.sourcePause(source);
    	}
    public function sourcePausev(sources:Array<ALSource>):Void
    	{
    		AL.sourcePausev(sources);
    	}
    public function sourcePlay(source:ALSource):Void
    	{
    		AL.sourcePlay(source);
    	}
    public function sourcePlayv(sources:Array<ALSource>):Void
    	{
    		AL.sourcePlayv(sources);
    	}
    public function sourceQueueBuffer(source:ALSource, buffer:ALBuffer):Void
    	{
    		AL.sourceQueueBuffer(source, buffer);
    	}
    public function sourceQueueBuffers(source:ALSource, nb:Int, buffers:Array<ALBuffer>):Void
    	{
    		AL.sourceQueueBuffers(source, nb, buffers);
    	}
    public function sourceRewind(source:ALSource):Void
    	{
    		AL.sourceRewind(source);
    	}
    public function sourceRewindv(sources:Array<ALSource>):Void
    	{
    		AL.sourceRewindv(sources);
    	}
    public function sourceStop(source:ALSource):Void
    	{
    		AL.sourceStop(source);
    	}
    public function sourceStopv(sources:Array<ALSource>):Void
    	{
    		AL.sourceStopv(sources);
    	}
    public function sourceUnqueueBuffer(source:ALSource):ALBuffer
    	{
    		return AL.sourceUnqueueBuffer(source);
    	}
    public function sourceUnqueueBuffers(source:ALSource, nb:Int):Array<ALBuffer>
    	{
    		return AL.sourceUnqueueBuffers(source, nb);
    	}
    public function sourcef(source:ALSource, param:Int, value:Float):Void
    	{
    		AL.sourcef(source, param, value);
    	}
    public function sourcefv(source:ALSource, param:Int, values:Array<Float>):Void
    	{
    		AL.sourcefv(source, param, values);
    	}
    public function sourcei(source:ALSource, param:Int, value:Dynamic):Void
    	{
    		AL.sourcei(source, param, value);
    	}
    public function sourceiv(source:ALSource, param:Int, values:Array<Int>):Void
    	{
    		AL.sourceiv(source, param, values);
    	}
    public function speedOfSound(value:Float):Void
    	{
    		AL.speedOfSound(value);
    	}
    public function suspendContext(context:ALContext):Void
    	{
    		ALC.suspendContext(context);
    	}
}
