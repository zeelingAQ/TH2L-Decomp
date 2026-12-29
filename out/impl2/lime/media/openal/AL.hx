package lime.media.openal;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AL {
    // ---- 字段（成员表实证，102 个）----
    public var removeDirectFilter:Dynamic;
    public var removeSend:Dynamic;
    public var auxf:Dynamic;
    public var auxfv:Dynamic;
    public var auxi:Dynamic;
    public var auxiv:Dynamic;
    public var bufferData:Dynamic;
    public var buffer3f:Dynamic;
    public var buffer3i:Dynamic;
    public var bufferf:Dynamic;
    public var bufferfv:Dynamic;
    public var bufferi:Dynamic;
    public var bufferiv:Dynamic;
    public var createAux:Dynamic;
    public var createBuffer:Dynamic;
    public var createEffect:Dynamic;
    public var createFilter:Dynamic;
    public var createSource:Dynamic;
    public var deleteBuffer:Dynamic;
    public var deleteBuffers:Dynamic;
    public var deleteSource:Dynamic;
    public var deleteSources:Dynamic;
    public var disable:Dynamic;
    public var distanceModel:Dynamic;
    public var dopplerFactor:Dynamic;
    public var dopplerVelocity:Dynamic;
    public var effectf:Dynamic;
    public var effectfv:Dynamic;
    public var effecti:Dynamic;
    public var effectiv:Dynamic;
    public var enable:Dynamic;
    public var genSource:Dynamic;
    public var genSources:Dynamic;
    public var genBuffer:Dynamic;
    public var genBuffers:Dynamic;
    public var getBoolean:Dynamic;
    public var getBooleanv:Dynamic;
    public var getBuffer3f:Dynamic;
    public var getBuffer3i:Dynamic;
    public var getBufferf:Dynamic;
    public var getBufferfv:Dynamic;
    public var getBufferi:Dynamic;
    public var getBufferiv:Dynamic;
    public var getDouble:Dynamic;
    public var getDoublev:Dynamic;
    public var getEnumValue:Dynamic;
    public var getError:Dynamic;
    public var getErrorString:Dynamic;
    public var getFilteri:Dynamic;
    public var getFloat:Dynamic;
    public var getFloatv:Dynamic;
    public var getInteger:Dynamic;
    public var getIntegerv:Dynamic;
    public var getListener3f:Dynamic;
    public var getListener3i:Dynamic;
    public var getListenerf:Dynamic;
    public var getListenerfv:Dynamic;
    public var getListeneri:Dynamic;
    public var getListeneriv:Dynamic;
    public var getParameter:Dynamic;
    public var getProcAddress:Dynamic;
    public var getSource3f:Dynamic;
    public var getSourcef:Dynamic;
    public var getSource3i:Dynamic;
    public var getSourcefv:Dynamic;
    public var getSourcei:Dynamic;
    public var getSourceiv:Dynamic;
    public var getString:Dynamic;
    public var isBuffer:Dynamic;
    public var isEnabled:Dynamic;
    public var isExtensionPresent:Dynamic;
    public var isAux:Dynamic;
    public var isEffect:Dynamic;
    public var isFilter:Dynamic;
    public var isSource:Dynamic;
    public var listener3f:Dynamic;
    public var listener3i:Dynamic;
    public var listenerf:Dynamic;
    public var listenerfv:Dynamic;
    public var listeneri:Dynamic;
    public var listeneriv:Dynamic;
    public var source3f:Dynamic;
    public var source3i:Dynamic;
    public var sourcef:Dynamic;
    public var sourcefv:Dynamic;
    public var sourcei:Dynamic;
    public var filteri:Dynamic;
    public var filterf:Dynamic;
    public var sourceiv:Dynamic;
    public var sourcePlay:Dynamic;
    public var sourcePlayv:Dynamic;
    public var sourceStop:Dynamic;
    public var sourceStopv:Dynamic;
    public var sourceRewind:Dynamic;
    public var sourceRewindv:Dynamic;
    public var sourcePause:Dynamic;
    public var sourcePausev:Dynamic;
    public var sourceQueueBuffer:Dynamic;
    public var sourceQueueBuffers:Dynamic;
    public var sourceUnqueueBuffer:Dynamic;
    public var sourceUnqueueBuffers:Dynamic;
    public var speedOfSound:Dynamic;

    public static function auxf(aux:CFFIPointer, param:Int, value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_auxf(aux, param, value);
    		#end
    	}
    public static function auxfv(aux:CFFIPointer, param:Int, values:Array<Float>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<hl.F32>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_auxfv(aux, param, values);
    		#end
    	}
    public static function auxi(aux:CFFIPointer, param:Int, value:Dynamic):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_auxi(aux, param, value);
    		#end
    	}
    public static function auxiv(aux:CFFIPointer, param:Int, values:Array<Int>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<Int>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_auxiv(aux, param, values);
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.media.openal.AL.boot");
    }
    public static function buffer3f(buffer:ALBuffer, param:Int, value1:Float, value2:Float, value3:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_buffer3f(buffer, param, value1, value2, value3);
    		#end
    	}
    public static function buffer3i(buffer:ALBuffer, param:Int, value1:Int, value2:Int, value3:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_buffer3i(buffer, param, value1, value2, value3);
    		#end
    	}
    public static function bufferData(buffer:ALBuffer, format:Int, data:ArrayBufferView, size:Int, freq:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_buffer_data(buffer, format, data, size, freq);
    		#end
    	}
    public static function bufferf(buffer:ALBuffer, param:Int, value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_bufferf(buffer, param, value);
    		#end
    	}
    public static function bufferfv(buffer:ALBuffer, param:Int, values:Array<Float>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<hl.F32>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_bufferfv(buffer, param, values);
    		#end
    	}
    public static function bufferi(buffer:ALBuffer, param:Int, value:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_bufferi(buffer, param, value);
    		#end
    	}
    public static function bufferiv(buffer:ALBuffer, param:Int, values:Array<Int>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<Int>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_bufferiv(buffer, param, values);
    		#end
    	}
    public static function createAux():ALAuxiliaryEffectSlot
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_gen_aux();
    		#else
    		return null;
    		#end
    	}
    public static function createBuffer():ALBuffer
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_gen_buffer();
    		#else
    		return null;
    		#end
    	}
    public static function createEffect():ALEffect
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_gen_effect();
    		#else
    		return null;
    		#end
    	}
    public static function createFilter():ALFilter
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_gen_filter();
    		#else
    		return null;
    		#end
    	}
    public static function createSource():ALSource
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_gen_source();
    		#else
    		return null;
    		#end
    	}
    public static function deleteBuffer(buffer:ALBuffer):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_delete_buffer(buffer);
    		#end
    	}
    public static function deleteBuffers(buffers:Array<ALBuffer>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _buffers = new hl.NativeArray<ALBuffer>(buffers.length);
    		for (i in 0...buffers.length)
    			_buffers[i] = buffers[i];
    		var buffers = _buffers;
    		#end
    		NativeCFFI.lime_al_delete_buffers(buffers.length, buffers);
    		#end
    	}
    public static function deleteSource(source:ALSource):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_delete_source(source);
    		#end
    	}
    public static function deleteSources(sources:Array<ALSource>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _sources = new hl.NativeArray<ALSource>(sources.length);
    		for (i in 0...sources.length)
    			_sources[i] = sources[i];
    		var sources = _sources;
    		#end
    		NativeCFFI.lime_al_delete_sources(sources.length, sources);
    		#end
    	}
    public static function disable(capability:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_disable(capability);
    		#end
    	}
    public static function distanceModel(distanceModel:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_distance_model(distanceModel);
    		#end
    	}
    public static function dopplerFactor(value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_doppler_factor(value);
    		#end
    	}
    public static function dopplerVelocity(value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_doppler_velocity(value);
    		#end
    	}
    public static function effectf(effect:CFFIPointer, param:Int, value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_effectf(effect, param, value);
    		#end
    	}
    public static function effectfv(effect:CFFIPointer, param:Int, values:Array<Float>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<hl.F32>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_effectfv(effect, param, values);
    		#end
    	}
    public static function effecti(effect:CFFIPointer, param:Int, value:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_effecti(effect, param, value);
    		#end
    	}
    public static function effectiv(effect:CFFIPointer, param:Int, values:Array<Int>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<Int>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_effectiv(effect, param, values);
    		#end
    	}
    public static function enable(capability:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_enable(capability);
    		#end
    	}
    public static function filterf(filter:ALFilter, param:Int, value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_filterf(filter, param, value);
    		#end
    	}
    public static function filteri(filter:ALFilter, param:Int, value:Dynamic):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_filteri(filter, param, value);
    		#end
    	}
    public function genBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.media.openal.AL.genBuffer");
    }
    public static function genBuffers(n:Int):Array<ALBuffer>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_gen_buffers(n);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public function genSource():Dynamic {
        throw new haxe.Exception("TODO lime.media.openal.AL.genSource");
    }
    public static function genSources(n:Int):Array<ALSource>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_gen_sources(n);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getBoolean(param:Int):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_boolean(param);
    		#else
    		return false;
    		#end
    	}
    public static function getBooleanv(param:Int, count:Int = 1):Array<Bool>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_booleanv(param, 1);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getBuffer3f(buffer:ALBuffer, param:Int):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_buffer3f(buffer, param);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getBuffer3i(buffer:ALBuffer, param:Int):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_buffer3i(buffer, param);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getBufferf(buffer:ALBuffer, param:Int):Float
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_bufferf(buffer, param);
    		#else
    		return 0;
    		#end
    	}
    public static function getBufferfv(buffer:ALBuffer, param:Int, count:Int = 1):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_bufferfv(buffer, param, count);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getBufferi(buffer:ALBuffer, param:Int):Int
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_bufferi(buffer, param);
    		#else
    		return 0;
    		#end
    	}
    public static function getBufferiv(buffer:ALBuffer, param:Int, count:Int = 1):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_bufferiv(buffer, param, count);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getDouble(param:Int):Float
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_double(param);
    		#else
    		return 0;
    		#end
    	}
    public static function getDoublev(param:Int, count:Int = 1):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_doublev(param, count);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getEnumValue(ename:String):Int
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_enum_value(ename);
    		#else
    		return 0;
    		#end
    	}
    public static function getError():Int
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_error();
    		#else
    		return 0;
    		#end
    	}
    public static function getErrorString():String
    	{
    		return switch (getError())
    		{
    			case INVALID_NAME: "INVALID_NAME: Invalid parameter name";
    			case INVALID_ENUM: "INVALID_ENUM: Invalid enum value";
    			case INVALID_VALUE: "INVALID_VALUE: Invalid parameter value";
    			case INVALID_OPERATION: "INVALID_OPERATION: Illegal operation or call";
    			case OUT_OF_MEMORY: "OUT_OF_MEMORY: OpenAL has run out of memory";
    			default: "";
    		}
    	}
    public static function getFilteri(filter:ALFilter, param:Int):Int
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_filteri(filter, param);
    		#else
    		return 0;
    		#end
    	}
    public static function getFloat(param:Int):Float
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_float(param);
    		#else
    		return 0;
    		#end
    	}
    public static function getFloatv(param:Int, count:Int = 1):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_floatv(param, count);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getInteger(param:Int):Int
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_integer(param);
    		#else
    		return 0;
    		#end
    	}
    public static function getIntegerv(param:Int, count:Int = 1):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_integerv(param, count);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getListener3f(param:Int):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_listener3f(param);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getListener3i(param:Int):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_listener3i(param);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getListenerf(param:Int):Float
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_listenerf(param);
    		#else
    		return 0;
    		#end
    	}
    public static function getListenerfv(param:Int, count:Int = 1):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_listenerfv(param, count);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getListeneri(param:Int):Int
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_listeneri(param);
    		#else
    		return 0;
    		#end
    	}
    public static function getListeneriv(param:Int, count:Int = 1):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_listeneriv(param, count);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public function getParameter():Dynamic {
        throw new haxe.Exception("TODO lime.media.openal.AL.getParameter");
    }
    public static function getProcAddress(fname:String):Dynamic
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_proc_address(fname);
    		#else
    		return null;
    		#end
    	}
    public static function getSource3f(source:ALSource, param:Int):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_source3f(source, param);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getSource3i(source:ALSource, param:Int):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_source3i(source, param);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getSourcef(source:ALSource, param:Int):Float
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_sourcef(source, param);
    		#else
    		return 0;
    		#end
    	}
    public static function getSourcefv(source:ALSource, param:Int, count:Int = 1):Array<Float>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_sourcefv(source, param, count);
    		#if hl
    		if (result == null) return [];
    		var _result:Array<Float> = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getSourcei(source:ALSource, param:Int):Dynamic
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_get_sourcei(source, param);
    		#else
    		return 0;
    		#end
    	}
    public static function getSourceiv(source:ALSource, param:Int, count:Int = 1):Array<Int>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_sourceiv(source, param, count);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function getString(param:Int):String
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_get_string(param);
    		#if hl
    		var result = @:privateAccess String.fromUTF8(result);
    		#end
    		return result;
    		#else
    		return null;
    		#end
    	}
    public static function isAux(aux:ALAuxiliaryEffectSlot):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_aux(aux);
    		#else
    		return false;
    		#end
    	}
    public static function isBuffer(buffer:ALBuffer):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_buffer(buffer);
    		#else
    		return false;
    		#end
    	}
    public static function isEffect(effect:ALEffect):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_effect(effect);
    		#else
    		return false;
    		#end
    	}
    public static function isEnabled(capability:Int):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_enabled(capability);
    		#else
    		return false;
    		#end
    	}
    public static function isExtensionPresent(extname:String):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_extension_present(extname);
    		#else
    		return false;
    		#end
    	}
    public static function isFilter(filter:ALFilter):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_filter(filter);
    		#else
    		return false;
    		#end
    	}
    public static function isSource(source:ALSource):Bool
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		return NativeCFFI.lime_al_is_source(source);
    		#else
    		return false;
    		#end
    	}
    public static function listener3f(param:Int, value1:Float, value2:Float, value3:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_listener3f(param, value1, value2, value3);
    		#end
    	}
    public static function listener3i(param:Int, value1:Int, value2:Int, value3:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_listener3i(param, value1, value2, value3);
    		#end
    	}
    public static function listenerf(param:Int, value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_listenerf(param, value);
    		#end
    	}
    public static function listenerfv(param:Int, values:Array<Float>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<hl.F32>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_listenerfv(param, values);
    		#end
    	}
    public static function listeneri(param:Int, value:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_listeneri(param, value);
    		#end
    	}
    public static function listeneriv(param:Int, values:Array<Int>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<Int>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_listeneriv(param, values);
    		#end
    	}
    public static function removeDirectFilter(source:ALSource)
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_remove_direct_filter(source);
    		#end
    	}
    public static function removeSend(source:ALSource, index:Int)
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_remove_send(source, index);
    		#end
    	}
    public static function source3f(source:ALSource, param:Int, value1:Float, value2:Float, value3:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_source3f(source, param, value1, value2, value3);
    		#end
    	}
    public static function source3i(source:ALSource, param:Int, value1:Dynamic, value2:Int, value3:Int):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_source3i(source, param, value1, value2, value3);
    		#end
    	}
    public static function sourcePause(source:ALSource):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_source_pause(source);
    		#end
    	}
    public static function sourcePausev(sources:Array<ALSource>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _sources = new hl.NativeArray<ALSource>(sources.length);
    		for (i in 0...sources.length)
    			_sources[i] = sources[i];
    		var sources = _sources;
    		#end
    		NativeCFFI.lime_al_source_pausev(sources.length, sources);
    		#end
    	}
    public static function sourcePlay(source:ALSource):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_source_play(source);
    		#end
    	}
    public static function sourcePlayv(sources:Array<ALSource>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _sources = new hl.NativeArray<ALSource>(sources.length);
    		for (i in 0...sources.length)
    			_sources[i] = sources[i];
    		var sources = _sources;
    		#end
    		NativeCFFI.lime_al_source_playv(sources.length, sources);
    		#end
    	}
    public static function sourceQueueBuffer(source:ALSource, buffer:ALBuffer):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var buffers:hl.NativeArray<ALBuffer> = new hl.NativeArray<ALBuffer>(1);
    		buffers[0] = buffer;
    		#else
    		var buffers:Array<ALBuffer> = [buffer];
    		#end
    		NativeCFFI.lime_al_source_queue_buffers(source, 1, buffers);
    		#end
    	}
    public static function sourceQueueBuffers(source:ALSource, nb:Int, buffers:Array<ALBuffer>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _buffers = new hl.NativeArray<ALBuffer>(buffers.length);
    		for (i in 0...buffers.length)
    			_buffers[i] = buffers[i];
    		var buffers = _buffers;
    		#end
    		NativeCFFI.lime_al_source_queue_buffers(source, nb, buffers);
    		#end
    	}
    public static function sourceRewind(source:ALSource):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_source_rewind(source);
    		#end
    	}
    public static function sourceRewindv(sources:Array<ALSource>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _sources = new hl.NativeArray<ALSource>(sources.length);
    		for (i in 0...sources.length)
    			_sources[i] = sources[i];
    		var sources = _sources;
    		#end
    		NativeCFFI.lime_al_source_rewindv(sources.length, sources);
    		#end
    	}
    public static function sourceStop(source:ALSource):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_source_stop(source);
    		#end
    	}
    public static function sourceStopv(sources:Array<ALSource>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _sources = new hl.NativeArray<ALSource>(sources.length);
    		for (i in 0...sources.length)
    			_sources[i] = sources[i];
    		var sources = _sources;
    		#end
    		NativeCFFI.lime_al_source_stopv(sources.length, sources);
    		#end
    	}
    public static function sourceUnqueueBuffer(source:ALSource):ALBuffer
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var res = NativeCFFI.lime_al_source_unqueue_buffers(source, 1);
    		return res[0];
    		#else
    		return cast 0;
    		#end
    	}
    public static function sourceUnqueueBuffers(source:ALSource, nb:Int):Array<ALBuffer>
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		var result = NativeCFFI.lime_al_source_unqueue_buffers(source, nb);
    		#if hl
    		if (result == null) return [];
    		var _result = [];
    		for (i in 0...result.length)
    			_result[i] = result[i];
    		return _result;
    		#else
    		return result;
    		#end
    		#else
    		return null;
    		#end
    	}
    public static function sourcef(source:ALSource, param:Int, value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_sourcef(source, param, value);
    		#end
    	}
    public static function sourcefv(source:ALSource, param:Int, values:Array<Float>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<hl.F32>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_sourcefv(source, param, values);
    		#end
    	}
    public static function sourcei(source:ALSource, param:Int, value:Dynamic):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_sourcei(source, param, value);
    		#end
    	}
    public static function sourceiv(source:ALSource, param:Int, values:Array<Int>):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		#if hl
    		var _values = new hl.NativeArray<Int>(values.length);
    		for (i in 0...values.length)
    			_values[i] = values[i];
    		var values = _values;
    		#end
    		NativeCFFI.lime_al_sourceiv(source, param, values);
    		#end
    	}
    public static function speedOfSound(value:Float):Void
    	{
    		#if (lime_cffi && lime_openal && !macro)
    		NativeCFFI.lime_al_speed_of_sound(value);
    		#end
    	}
}
