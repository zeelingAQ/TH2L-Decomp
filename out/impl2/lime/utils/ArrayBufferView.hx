package lime.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ArrayBufferView {
    // ---- 字段（成员表实证，18 个）----
    public var subarray_lime_utils_Int16Array:Dynamic;
    public var subarray_lime_utils_Float64Array:Dynamic;
    public var subarray_lime_utils_Int8Array:Dynamic;
    public var subarray_lime_utils_UInt8ClampedArray:Dynamic;
    public var subarray_lime_utils_UInt16Array:Dynamic;
    public var subarray_lime_utils_UInt8Array:Dynamic;
    public var subarray_lime_utils_UInt32Array:Dynamic;
    public var subarray_lime_utils_Int32Array:Dynamic;
    public var subarray_lime_utils_Float32Array:Dynamic;
    public var initTypedArray:Dynamic;
    public var initBuffer:Dynamic;
    public var initArray:Dynamic;
    public var set:Dynamic;
    public var cloneBuffer:Dynamic;
    public var bytesForType:Dynamic;
    public var toString:Dynamic;
    public var toByteLength:Dynamic;
    public var copyFromArray:Dynamic;

    function bytesForType(type:TypedArrayType):Int
    	{
    		return switch (type)
    		{
    			case Int8:
    				Int8Array.BYTES_PER_ELEMENT;

    			case Uint8:
    				UInt8Array.BYTES_PER_ELEMENT;

    			case Uint8Clamped:
    				UInt8ClampedArray.BYTES_PER_ELEMENT;

    			case Int16:
    				Int16Array.BYTES_PER_ELEMENT;

    			case Uint16:
    				UInt16Array.BYTES_PER_ELEMENT;

    			case Int32:
    				Int32Array.BYTES_PER_ELEMENT;

    			case Uint32:
    				UInt32Array.BYTES_PER_ELEMENT;

    			case Float32:
    				Float32Array.BYTES_PER_ELEMENT;

    			case Float64:
    				Float64Array.BYTES_PER_ELEMENT;

    			case _: 1;
    		}
    	}
    function cloneBuffer(src:ArrayBuffer, srcByteOffset:Int = 0)
    	{
    		var srcLength = src.length;
    		var cloneLength = srcLength - srcByteOffset;

    		buffer = new ArrayBuffer(cloneLength);
    		buffer.blit(0, src, srcByteOffset, cloneLength);
    	}
    function copyFromArray(array:Array<#if hl Dynamic #else Float #end>, offset:Int = 0)
    	{
    		// Ideally, native semantics could be used, like cpp.NativeArray.blit
    		var i = 0, len = array.length;

    		switch (type)
    		{
    			case Int8:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setInt8(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setInt8(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Int16:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setInt16(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setInt16(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Int32:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setInt32(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setInt32(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Uint8:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setUint8(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setUint8(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Uint16:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setUint16(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setUint16(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Uint32:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setUint32(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setUint32(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Uint8Clamped:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					#if neko
    					var value = array[i];
    					if (value == null) value = 0;
    					ArrayBufferIO.setUint8Clamped(buffer, pos, Std.int(value));
    					#else
    					ArrayBufferIO.setUint8Clamped(buffer, pos, Std.int(array[i]));
    					#end
    					++i;
    				}
    			case Float32:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					ArrayBufferIO.setFloat32(buffer, pos, array[i]);
    					++i;
    				}
    			case Float64:
    				while (i < len)
    				{
    					var pos = (offset + i) * bytesPerElement;
    					ArrayBufferIO.setFloat64(buffer, pos, array[i]);
    					++i;
    				}

    			case None:
    				throw "copyFromArray on a base type ArrayBuffer";
    		}
    	}
    public function initArray():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.initArray");
    }
    function initBuffer(in_buffer:ArrayBuffer, in_byteOffset:Int = 0, len:Null<Int> = null)
    	{
    		if (in_byteOffset < 0) throw TAError.RangeError;
    		if (in_byteOffset % bytesPerElement != 0) throw TAError.RangeError;

    		var bufferByteLength = in_buffer.length;
    		var elementSize = bytesPerElement;
    		var newByteLength = bufferByteLength;

    		if (len == null)
    		{
    			newByteLength = bufferByteLength - in_byteOffset;

    			if (bufferByteLength % bytesPerElement != 0) throw TAError.RangeError;
    			if (newByteLength < 0) throw TAError.RangeError;
    		}
    		else
    		{
    			newByteLength = len * bytesPerElement;

    			var newRange = in_byteOffset + newByteLength;
    			if (newRange > bufferByteLength) throw TAError.RangeError;
    		}

    		buffer = in_buffer;
    		byteOffset = in_byteOffset;
    		byteLength = newByteLength;
    		length = Std.int(newByteLength / bytesPerElement);

    		return this;
    	}
    function initTypedArray(view:ArrayBufferView)
    	{
    		var srcData = view.buffer;
    		var srcLength = view.length;
    		var srcByteOffset = view.byteOffset;
    		var srcElementSize = view.bytesPerElement;
    		var elementSize = bytesPerElement;

    		// same species, so just blit the data
    		// in other words, it shares the same bytes per element etc
    		if (view.type == type)
    		{
    			cloneBuffer(srcData, srcByteOffset);
    		}
    		else
    		{
    			// see :note:1: below use FPHelper!
    			throw("unimplemented");
    		}

    		byteLength = bytesPerElement * srcLength;
    		byteOffset = 0;
    		length = srcLength;

    		return this;
    	}
    function new(elements:Null<Int> = null, in_type:TypedArrayType)
    	{
    		type = in_type;
    		bytesPerElement = bytesForType(type);

    		// other constructor types use
    		// the init calls below
    		if (elements != null && elements != 0)
    		{
    			if (elements < 0) elements = 0;
    			// :note:spec: also has, platform specific max int?
    			// elements = min(elements,maxint);

    			byteOffset = 0;
    			byteLength = toByteLength(elements);
    			buffer = new ArrayBuffer(byteLength);
    			length = elements;
    		}
    	}
    public function set():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.set");
    }
    public function subarray_lime_utils_Float32Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_Float32Array");
    }
    public function subarray_lime_utils_Float64Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_Float64Array");
    }
    public function subarray_lime_utils_Int16Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_Int16Array");
    }
    public function subarray_lime_utils_Int32Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_Int32Array");
    }
    public function subarray_lime_utils_Int8Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_Int8Array");
    }
    public function subarray_lime_utils_UInt16Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_UInt16Array");
    }
    public function subarray_lime_utils_UInt32Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_UInt32Array");
    }
    public function subarray_lime_utils_UInt8Array():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_UInt8Array");
    }
    public function subarray_lime_utils_UInt8ClampedArray():Dynamic {
        throw new haxe.Exception("TODO lime.utils.ArrayBufferView.subarray_lime_utils_UInt8ClampedArray");
    }
    function toByteLength(elemCount:Int):Int
    	{
    		return elemCount * bytesPerElement;
    	}
    function toString()
    	{
    		var name = switch (type)
    		{
    			case Int8: 'Int8Array';
    			case Uint8: 'UInt8Array';
    			case Uint8Clamped: 'UInt8ClampedArray';
    			case Int16: 'Int16Array';
    			case Uint16: 'UInt16Array';
    			case Int32: 'Int32Array';
    			case Uint32: 'UInt32Array';
    			case Float32: 'Float32Array';
    			case Float64: 'Float64Array';
    			case _: 'ArrayBufferView';
    		}

    		return name + ' [byteLength:${this.byteLength}, length:${this.length}]';
    	}
}
