package openfl.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ByteArrayData {

    public static function fromBytes(bytes:Bytes):ByteArrayData
    	{
    		var result:ByteArrayData = new ByteArrayData();
    		result.__fromBytes(bytes);
    		return result;
    	}
    @:noCompletion private function __resize(size:Int):Void
    	{
    		if (size > __length)
    		{
    			var bytes = Bytes.alloc(((size + 1) * 3) >> 1);
    			#if sys
    			bytes.fill(__length, size - __length, 0);
    			#end

    			if (__length > 0)
    			{
    				var cacheLength = #if lime_bytes_length_getter l #else length #end;
    				#if lime_bytes_length_getter
    				l
    				#else
    				length
    				#end
    				= __length;
    				bytes.blit(0, this, 0, __length);
    				#if lime_bytes_length_getter
    				l
    				#else
    				length
    				#end
    				= cacheLength;
    			}

    			__setData(bytes);
    		}

    		if (#if lime_bytes_length_getter l #else length #end < size)
    		{
    			#if lime_bytes_length_getter l #else length #end = size;
    		}
    	}
    @:noCompletion private inline function __setData(bytes:Bytes):Void
    	{
    		#if eval
    		// TODO: Not quite correct, but this will probably
    		// not be called while in a macro
    		var count = bytes.length < length ? bytes.length : length;
    		for (i in 0...count)
    			set(i, bytes.get(i));
    		#else
    		b = bytes.b;
    		#end

    		__length = #if lime_bytes_length_getter bytes.l #else bytes.length #end;

    		#if js
    		data = bytes.data;
    		#end
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.ByteArrayData.boot");
    }
    public function clear():Void
    	{
    		// The bytes do not come back when it grows again, unlike those that a shorter length leaves out
    		__setData(Bytes.alloc(0));
    		__length = 0;
    		position = 0;
    	}
    public inline function compress(algorithm:CompressionAlgorithm = null):Void
    	{
    		#if flash
    		return (algorithm == null) ? this.compress() : this.compress(algorithm);
    		#else
    		return this.compress(algorithm);
    		#end
    	}
    public inline function deflate():Void
    	{
    		this.deflate();
    	}
    public static function fromBytes(bytes:Bytes):ByteArrayData
    	{
    		var result:ByteArrayData = new ByteArrayData();
    		result.__fromBytes(bytes);
    		return result;
    	}
    private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end
    	#else
    	static var defaultObjectEncoding(get, set):ObjectEncoding;
    	var bytesAvailable(get, never):UInt;
    	var endian(get, set):Endian;
    	var length(get, set):UInt;
    	var objectEncoding:ObjectEncoding;
    	var position(get, set):UInt;
    	@:require(flash11_4) var shareable(get, set):Bool;
    	private static function get_defaultObjectEncoding():ObjectEncoding;
    	private function get_bytesAvailable():UInt;
    	private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end

    	public function new();

    	#if flash
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapIntAt(byteIndex:Int, expectedValue:Int, newValue:Int):Int;
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapLength(expectedLength:Int, newLength:Int):Int;
    	#end

    	/**
    		Clears the contents of the byte array and resets the `length`
    		and `position` properties to 0. Calling this method explicitly
    		frees up the memory used by the ByteArray instance.

    	**/
    	public function clear():Void;

    	/**
    		Compresses the byte array. The entire byte array is compressed. For
    		content running in Adobe AIR, you can specify a compression algorithm by
    		passing a value (defined in the CompressionAlgorithm class) as the
    		`algorithm` parameter. Flash Player supports only the default
    		algorithm, zlib.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The zlib compressed data format is described at
    		[http://www.ietf.org/rfc/rfc1950.txt](http://www.ietf.org/rfc/rfc1950.txt).

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		The deflate compression algorithm is used in several compression
    		formats, such as zlib, gzip, some zip implementations, and others. When
    		data is compressed using one of those compression formats, in addition to
    		storing the compressed version of the original data, the compression
    		format data (for example, the .zip file) includes metadata information.
    		Some examples of the types of metadata included in various file formats
    		are file name, file modification date/time, original file size, optional
    		comments, checksum data, and more.

    		For example, when a ByteArray is compressed using the zlib algorithm,
    		the resulting ByteArray is structured in a specific format. Certain bytes
    		contain metadata about the compressed data, while other bytes contain the
    		actual compressed version of the original ByteArray data. As defined by
    		the zlib compressed data format specification, those bytes (that is, the
    		portion containing the compressed version of the original data) are
    		compressed using the deflate algorithm. Consequently those bytes are
    		identical to the result of calling
    		`compress(CompressionAlgorithm.DEFLATE)` on the original ByteArray.
    		However, the result from `compress(CompressionAlgorithm.ZLIB)` includes
    		the extra metadata, while the `compress(CompressionAlgorithm.DEFLATE)`
    		result includes only the compressed version of the original ByteArray
    		data and nothing else.

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`compress(CompressionAlgorithm.DEFLATE)`. You must create a
    		ByteArray structured according to the compression format's specification,
    		including the appropriate metadata as well as the compressed data obtained
    		using the deflate format. Likewise, in order to decode data compressed in
    		a format such as gzip or zip, you can't simply call
    		`uncompress(CompressionAlgorithm.DEFLATE)` on that data. First,
    		you must separate the metadata from the compressed data, and you can then
    		use the deflate format to decompress the compressed data.

    	**/
    	public function compress(?algorithm:CompressionAlgorithm):Void;

    	/**
    		Compresses the byte array using the deflate compression algorithm. The
    		entire byte array is compressed.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`deflate()`. You must create a ByteArray structured according
    		to the compression format's specification, including the appropriate
    		metadata as well as the compressed data obtained using the deflate format.
    		Likewise, in order to decode data compressed in a format such as gzip or
    		zip, you can't simply call `inflate()` on that data. First, you
    		must separate the metadata from the compressed data, and you can then use
    		the deflate format to decompress the compressed data.

    	**/
    	public function deflate():Void;

    	/**
    		Decompresses the byte array using the deflate compression algorithm. The
    		byte array must have been compressed using the same algorithm.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to 0.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to decode data compressed in a format that uses the deflate
    		compression algorithm, such as data in gzip or zip format, it will not
    		work to simply call `inflate()` on a ByteArray containing the
    		compression formation data. First, you must separate the metadata that is
    		included as part of the compressed data format from the actual compressed
    		data. For more information, see the `compress()` method
    		description.

    		@throws IOError The data is not valid compressed data; it was not
    						compressed with the same compression algorithm used to
    						compress.
    	**/
    	public function inflate():Void;

    	/**
    		Reads a Boolean value from the byte stream. A single byte is read, and
    		`true` is returned if the byte is nonzero, `false`
    		otherwise.

    		@return Returns `true` if the byte is nonzero,
    				`false` otherwise.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readBoolean():Bool;

    	/**
    		Reads a signed byte from the byte stream.

    		The returned value is in the range -128 to 127.

    		@return An integer between -128 and 127.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readByte():Int;

    	/**
    		Reads the number of data bytes, specified by the `length`
    		parameter, from the byte stream. The bytes are read into the ByteArray
    		object specified by the `bytes` parameter, and the bytes are
    		written into the destination ByteArray starting at the position specified
    		by `offset`.

    		@param bytes  The ByteArray object to read data into.
    		@param offset The offset (position) in `bytes` at which the
    					  read data should be written.
    		@param length The number of bytes to read. The default value of 0 causes
    					  all available data to be read.
    		@throws EOFError   There is not sufficient data available to read.
    		@throws RangeError The value of the supplied offset and length, combined,
    						   is greater than the maximum for a uint.
    	**/
    	public function readBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void;

    	/**
    		Reads an IEEE 754 double-precision(64-bit) floating-point number from the
    		byte stream.

    		@return A double-precision(64-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readDouble():Float;

    	/**
    		Reads an IEEE 754 single-precision(32-bit) floating-point number from the
    		byte stream.

    		@return A single-precision(32-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readFloat():Float;

    	/**
    		Reads a signed 32-bit integer from the byte stream.

    		The returned value is in the range -2147483648 to 2147483647.

    		@return A 32-bit signed integer between -2147483648 and 2147483647.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readInt():Int;

    	/**
    		Reads a signed 64-bit integer from the byte stream.
    		The returned value is in the range −9223372036854775808 to 9223372036854775807.
    		@return A 64-bit signed integer between −9223372036854775808 to 9223372036854775807.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public inline function readInt64():Int64
    	{
    		if (position + 8 > length)
    		{
    			throw new EOFError();
    		}

    		var high:Int;
    		var low:Int;

    		if (endian == LITTLE_ENDIAN)
    		{
    			low = readUnsignedInt();
    			high = readUnsignedInt();
    		}
    		else
    		{
    			high = readUnsignedInt();
    			low = readUnsignedInt();
    		}

    		return Int64.make(high, low);
    	}
    private function get_bytesAvailable():UInt;
    	private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end
    	#else
    	static var defaultObjectEncoding(get, set):ObjectEncoding;
    	var bytesAvailable(get, never):UInt;
    	var endian(get, set):Endian;
    	var length(get, set):UInt;
    	var objectEncoding:ObjectEncoding;
    	var position(get, set):UInt;
    	@:require(flash11_4) var shareable(get, set):Bool;
    	private static function get_defaultObjectEncoding():ObjectEncoding;
    	private function get_bytesAvailable():UInt;
    	private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end

    	public function new();

    	#if flash
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapIntAt(byteIndex:Int, expectedValue:Int, newValue:Int):Int;
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapLength(expectedLength:Int, newLength:Int):Int;
    	#end

    	/**
    		Clears the contents of the byte array and resets the `length`
    		and `position` properties to 0. Calling this method explicitly
    		frees up the memory used by the ByteArray instance.

    	**/
    	public function clear():Void;

    	/**
    		Compresses the byte array. The entire byte array is compressed. For
    		content running in Adobe AIR, you can specify a compression algorithm by
    		passing a value (defined in the CompressionAlgorithm class) as the
    		`algorithm` parameter. Flash Player supports only the default
    		algorithm, zlib.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The zlib compressed data format is described at
    		[http://www.ietf.org/rfc/rfc1950.txt](http://www.ietf.org/rfc/rfc1950.txt).

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		The deflate compression algorithm is used in several compression
    		formats, such as zlib, gzip, some zip implementations, and others. When
    		data is compressed using one of those compression formats, in addition to
    		storing the compressed version of the original data, the compression
    		format data (for example, the .zip file) includes metadata information.
    		Some examples of the types of metadata included in various file formats
    		are file name, file modification date/time, original file size, optional
    		comments, checksum data, and more.

    		For example, when a ByteArray is compressed using the zlib algorithm,
    		the resulting ByteArray is structured in a specific format. Certain bytes
    		contain metadata about the compressed data, while other bytes contain the
    		actual compressed version of the original ByteArray data. As defined by
    		the zlib compressed data format specification, those bytes (that is, the
    		portion containing the compressed version of the original data) are
    		compressed using the deflate algorithm. Consequently those bytes are
    		identical to the result of calling
    		`compress(CompressionAlgorithm.DEFLATE)` on the original ByteArray.
    		However, the result from `compress(CompressionAlgorithm.ZLIB)` includes
    		the extra metadata, while the `compress(CompressionAlgorithm.DEFLATE)`
    		result includes only the compressed version of the original ByteArray
    		data and nothing else.

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`compress(CompressionAlgorithm.DEFLATE)`. You must create a
    		ByteArray structured according to the compression format's specification,
    		including the appropriate metadata as well as the compressed data obtained
    		using the deflate format. Likewise, in order to decode data compressed in
    		a format such as gzip or zip, you can't simply call
    		`uncompress(CompressionAlgorithm.DEFLATE)` on that data. First,
    		you must separate the metadata from the compressed data, and you can then
    		use the deflate format to decompress the compressed data.

    	**/
    	public function compress(?algorithm:CompressionAlgorithm):Void;

    	/**
    		Compresses the byte array using the deflate compression algorithm. The
    		entire byte array is compressed.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`deflate()`. You must create a ByteArray structured according
    		to the compression format's specification, including the appropriate
    		metadata as well as the compressed data obtained using the deflate format.
    		Likewise, in order to decode data compressed in a format such as gzip or
    		zip, you can't simply call `inflate()` on that data. First, you
    		must separate the metadata from the compressed data, and you can then use
    		the deflate format to decompress the compressed data.

    	**/
    	public function deflate():Void;

    	/**
    		Decompresses the byte array using the deflate compression algorithm. The
    		byte array must have been compressed using the same algorithm.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to 0.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to decode data compressed in a format that uses the deflate
    		compression algorithm, such as data in gzip or zip format, it will not
    		work to simply call `inflate()` on a ByteArray containing the
    		compression formation data. First, you must separate the metadata that is
    		included as part of the compressed data format from the actual compressed
    		data. For more information, see the `compress()` method
    		description.

    		@throws IOError The data is not valid compressed data; it was not
    						compressed with the same compression algorithm used to
    						compress.
    	**/
    	public function inflate():Void;

    	/**
    		Reads a Boolean value from the byte stream. A single byte is read, and
    		`true` is returned if the byte is nonzero, `false`
    		otherwise.

    		@return Returns `true` if the byte is nonzero,
    				`false` otherwise.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readBoolean():Bool;

    	/**
    		Reads a signed byte from the byte stream.

    		The returned value is in the range -128 to 127.

    		@return An integer between -128 and 127.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readByte():Int;

    	/**
    		Reads the number of data bytes, specified by the `length`
    		parameter, from the byte stream. The bytes are read into the ByteArray
    		object specified by the `bytes` parameter, and the bytes are
    		written into the destination ByteArray starting at the position specified
    		by `offset`.

    		@param bytes  The ByteArray object to read data into.
    		@param offset The offset (position) in `bytes` at which the
    					  read data should be written.
    		@param length The number of bytes to read. The default value of 0 causes
    					  all available data to be read.
    		@throws EOFError   There is not sufficient data available to read.
    		@throws RangeError The value of the supplied offset and length, combined,
    						   is greater than the maximum for a uint.
    	**/
    	public function readBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void;

    	/**
    		Reads an IEEE 754 double-precision(64-bit) floating-point number from the
    		byte stream.

    		@return A double-precision(64-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readDouble():Float;

    	/**
    		Reads an IEEE 754 single-precision(32-bit) floating-point number from the
    		byte stream.

    		@return A single-precision(32-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readFloat():Float;

    	/**
    		Reads a signed 32-bit integer from the byte stream.

    		The returned value is in the range -2147483648 to 2147483647.

    		@return A 32-bit signed integer between -2147483648 and 2147483647.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readInt():Int;

    	/**
    		Reads a signed 64-bit integer from the byte stream.
    		The returned value is in the range −9223372036854775808 to 9223372036854775807.
    		@return A 64-bit signed integer between −9223372036854775808 to 9223372036854775807.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public inline function readInt64():Int64
    	{
    		if (position + 8 > length)
    		{
    			throw new EOFError();
    		}

    		var high:Int;
    		var low:Int;

    		if (endian == LITTLE_ENDIAN)
    		{
    			low = readUnsignedInt();
    			high = readUnsignedInt();
    		}
    		else
    		{
    			high = readUnsignedInt();
    			low = readUnsignedInt();
    		}

    		return Int64.make(high, low);
    	}
    private static inline function get_defaultEndian():Endian
    	{
    		return BIG_ENDIAN;
    	}
    private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end
    	#else
    	static var defaultObjectEncoding(get, set):ObjectEncoding;
    	var bytesAvailable(get, never):UInt;
    	var endian(get, set):Endian;
    	var length(get, set):UInt;
    	var objectEncoding:ObjectEncoding;
    	var position(get, set):UInt;
    	@:require(flash11_4) var shareable(get, set):Bool;
    	private static function get_defaultObjectEncoding():ObjectEncoding;
    	private function get_bytesAvailable():UInt;
    	private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end

    	public function new();

    	#if flash
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapIntAt(byteIndex:Int, expectedValue:Int, newValue:Int):Int;
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapLength(expectedLength:Int, newLength:Int):Int;
    	#end

    	/**
    		Clears the contents of the byte array and resets the `length`
    		and `position` properties to 0. Calling this method explicitly
    		frees up the memory used by the ByteArray instance.

    	**/
    	public function clear():Void;

    	/**
    		Compresses the byte array. The entire byte array is compressed. For
    		content running in Adobe AIR, you can specify a compression algorithm by
    		passing a value (defined in the CompressionAlgorithm class) as the
    		`algorithm` parameter. Flash Player supports only the default
    		algorithm, zlib.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The zlib compressed data format is described at
    		[http://www.ietf.org/rfc/rfc1950.txt](http://www.ietf.org/rfc/rfc1950.txt).

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		The deflate compression algorithm is used in several compression
    		formats, such as zlib, gzip, some zip implementations, and others. When
    		data is compressed using one of those compression formats, in addition to
    		storing the compressed version of the original data, the compression
    		format data (for example, the .zip file) includes metadata information.
    		Some examples of the types of metadata included in various file formats
    		are file name, file modification date/time, original file size, optional
    		comments, checksum data, and more.

    		For example, when a ByteArray is compressed using the zlib algorithm,
    		the resulting ByteArray is structured in a specific format. Certain bytes
    		contain metadata about the compressed data, while other bytes contain the
    		actual compressed version of the original ByteArray data. As defined by
    		the zlib compressed data format specification, those bytes (that is, the
    		portion containing the compressed version of the original data) are
    		compressed using the deflate algorithm. Consequently those bytes are
    		identical to the result of calling
    		`compress(CompressionAlgorithm.DEFLATE)` on the original ByteArray.
    		However, the result from `compress(CompressionAlgorithm.ZLIB)` includes
    		the extra metadata, while the `compress(CompressionAlgorithm.DEFLATE)`
    		result includes only the compressed version of the original ByteArray
    		data and nothing else.

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`compress(CompressionAlgorithm.DEFLATE)`. You must create a
    		ByteArray structured according to the compression format's specification,
    		including the appropriate metadata as well as the compressed data obtained
    		using the deflate format. Likewise, in order to decode data compressed in
    		a format such as gzip or zip, you can't simply call
    		`uncompress(CompressionAlgorithm.DEFLATE)` on that data. First,
    		you must separate the metadata from the compressed data, and you can then
    		use the deflate format to decompress the compressed data.

    	**/
    	public function compress(?algorithm:CompressionAlgorithm):Void;

    	/**
    		Compresses the byte array using the deflate compression algorithm. The
    		entire byte array is compressed.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`deflate()`. You must create a ByteArray structured according
    		to the compression format's specification, including the appropriate
    		metadata as well as the compressed data obtained using the deflate format.
    		Likewise, in order to decode data compressed in a format such as gzip or
    		zip, you can't simply call `inflate()` on that data. First, you
    		must separate the metadata from the compressed data, and you can then use
    		the deflate format to decompress the compressed data.

    	**/
    	public function deflate():Void;

    	/**
    		Decompresses the byte array using the deflate compression algorithm. The
    		byte array must have been compressed using the same algorithm.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to 0.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to decode data compressed in a format that uses the deflate
    		compression algorithm, such as data in gzip or zip format, it will not
    		work to simply call `inflate()` on a ByteArray containing the
    		compression formation data. First, you must separate the metadata that is
    		included as part of the compressed data format from the actual compressed
    		data. For more information, see the `compress()` method
    		description.

    		@throws IOError The data is not valid compressed data; it was not
    						compressed with the same compression algorithm used to
    						compress.
    	**/
    	public function inflate():Void;

    	/**
    		Reads a Boolean value from the byte stream. A single byte is read, and
    		`true` is returned if the byte is nonzero, `false`
    		otherwise.

    		@return Returns `true` if the byte is nonzero,
    				`false` otherwise.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readBoolean():Bool;

    	/**
    		Reads a signed byte from the byte stream.

    		The returned value is in the range -128 to 127.

    		@return An integer between -128 and 127.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readByte():Int;

    	/**
    		Reads the number of data bytes, specified by the `length`
    		parameter, from the byte stream. The bytes are read into the ByteArray
    		object specified by the `bytes` parameter, and the bytes are
    		written into the destination ByteArray starting at the position specified
    		by `offset`.

    		@param bytes  The ByteArray object to read data into.
    		@param offset The offset (position) in `bytes` at which the
    					  read data should be written.
    		@param length The number of bytes to read. The default value of 0 causes
    					  all available data to be read.
    		@throws EOFError   There is not sufficient data available to read.
    		@throws RangeError The value of the supplied offset and length, combined,
    						   is greater than the maximum for a uint.
    	**/
    	public function readBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void;

    	/**
    		Reads an IEEE 754 double-precision(64-bit) floating-point number from the
    		byte stream.

    		@return A double-precision(64-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readDouble():Float;

    	/**
    		Reads an IEEE 754 single-precision(32-bit) floating-point number from the
    		byte stream.

    		@return A single-precision(32-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readFloat():Float;

    	/**
    		Reads a signed 32-bit integer from the byte stream.

    		The returned value is in the range -2147483648 to 2147483647.

    		@return A 32-bit signed integer between -2147483648 and 2147483647.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readInt():Int;

    	/**
    		Reads a signed 64-bit integer from the byte stream.
    		The returned value is in the range −9223372036854775808 to 9223372036854775807.
    		@return A 64-bit signed integer between −9223372036854775808 to 9223372036854775807.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public inline function readInt64():Int64
    	{
    		if (position + 8 > length)
    		{
    			throw new EOFError();
    		}

    		var high:Int;
    		var low:Int;

    		if (endian == LITTLE_ENDIAN)
    		{
    			low = readUnsignedInt();
    			high = readUnsignedInt();
    		}
    		else
    		{
    			high = readUnsignedInt();
    			low = readUnsignedInt();
    		}

    		return Int64.make(high, low);
    	}
    public inline function inflate():Void
    	{
    		this.inflate();
    	}
    public inline function new(length:Int = 0):Void
    	{
    		#if (display || flash)
    		this = new ByteArrayData();
    		this.length = length;
    		#else
    		this = new ByteArrayData(length);
    		#end
    	}
    public inline function readBoolean():Bool
    	{
    		return this.readBoolean();
    	}
    public inline function readByte():Int
    	{
    		return this.readByte();
    	}
    public inline function readBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void
    	{
    		this.readBytes(bytes, offset, length);
    	}
    public inline function readDouble():Float
    	{
    		return this.readDouble();
    	}
    public inline function readFloat():Float
    	{
    		return this.readFloat();
    	}
    public inline function readInt():Int
    	{
    		return this.readInt();
    	}
    public inline function readMultiByte(length:UInt, charSet:String):String
    	{
    		return this.readMultiByte(length, charSet);
    	}
    public inline function readObject():Dynamic
    	{
    		return this.readObject();
    	}
    public inline function readShort():Int
    	{
    		return this.readShort();
    	}
    public inline function readUTF():String
    	{
    		return this.readUTF();
    	}
    public inline function readUTFBytes(length:UInt):String
    	{
    		return this.readUTFBytes(length);
    	}
    public inline function readUnsignedByte():UInt
    	{
    		return this.readUnsignedByte();
    	}
    public inline function readUnsignedInt():UInt
    	{
    		return this.readUnsignedInt();
    	}
    public inline function readUnsignedShort():UInt
    	{
    		return this.readUnsignedShort();
    	}
    private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end
    	#else
    	static var defaultObjectEncoding(get, set):ObjectEncoding;
    	var bytesAvailable(get, never):UInt;
    	var endian(get, set):Endian;
    	var length(get, set):UInt;
    	var objectEncoding:ObjectEncoding;
    	var position(get, set):UInt;
    	@:require(flash11_4) var shareable(get, set):Bool;
    	private static function get_defaultObjectEncoding():ObjectEncoding;
    	private function get_bytesAvailable():UInt;
    	private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end

    	public function new();

    	#if flash
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapIntAt(byteIndex:Int, expectedValue:Int, newValue:Int):Int;
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapLength(expectedLength:Int, newLength:Int):Int;
    	#end

    	/**
    		Clears the contents of the byte array and resets the `length`
    		and `position` properties to 0. Calling this method explicitly
    		frees up the memory used by the ByteArray instance.

    	**/
    	public function clear():Void;

    	/**
    		Compresses the byte array. The entire byte array is compressed. For
    		content running in Adobe AIR, you can specify a compression algorithm by
    		passing a value (defined in the CompressionAlgorithm class) as the
    		`algorithm` parameter. Flash Player supports only the default
    		algorithm, zlib.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The zlib compressed data format is described at
    		[http://www.ietf.org/rfc/rfc1950.txt](http://www.ietf.org/rfc/rfc1950.txt).

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		The deflate compression algorithm is used in several compression
    		formats, such as zlib, gzip, some zip implementations, and others. When
    		data is compressed using one of those compression formats, in addition to
    		storing the compressed version of the original data, the compression
    		format data (for example, the .zip file) includes metadata information.
    		Some examples of the types of metadata included in various file formats
    		are file name, file modification date/time, original file size, optional
    		comments, checksum data, and more.

    		For example, when a ByteArray is compressed using the zlib algorithm,
    		the resulting ByteArray is structured in a specific format. Certain bytes
    		contain metadata about the compressed data, while other bytes contain the
    		actual compressed version of the original ByteArray data. As defined by
    		the zlib compressed data format specification, those bytes (that is, the
    		portion containing the compressed version of the original data) are
    		compressed using the deflate algorithm. Consequently those bytes are
    		identical to the result of calling
    		`compress(CompressionAlgorithm.DEFLATE)` on the original ByteArray.
    		However, the result from `compress(CompressionAlgorithm.ZLIB)` includes
    		the extra metadata, while the `compress(CompressionAlgorithm.DEFLATE)`
    		result includes only the compressed version of the original ByteArray
    		data and nothing else.

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`compress(CompressionAlgorithm.DEFLATE)`. You must create a
    		ByteArray structured according to the compression format's specification,
    		including the appropriate metadata as well as the compressed data obtained
    		using the deflate format. Likewise, in order to decode data compressed in
    		a format such as gzip or zip, you can't simply call
    		`uncompress(CompressionAlgorithm.DEFLATE)` on that data. First,
    		you must separate the metadata from the compressed data, and you can then
    		use the deflate format to decompress the compressed data.

    	**/
    	public function compress(?algorithm:CompressionAlgorithm):Void;

    	/**
    		Compresses the byte array using the deflate compression algorithm. The
    		entire byte array is compressed.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`deflate()`. You must create a ByteArray structured according
    		to the compression format's specification, including the appropriate
    		metadata as well as the compressed data obtained using the deflate format.
    		Likewise, in order to decode data compressed in a format such as gzip or
    		zip, you can't simply call `inflate()` on that data. First, you
    		must separate the metadata from the compressed data, and you can then use
    		the deflate format to decompress the compressed data.

    	**/
    	public function deflate():Void;

    	/**
    		Decompresses the byte array using the deflate compression algorithm. The
    		byte array must have been compressed using the same algorithm.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to 0.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to decode data compressed in a format that uses the deflate
    		compression algorithm, such as data in gzip or zip format, it will not
    		work to simply call `inflate()` on a ByteArray containing the
    		compression formation data. First, you must separate the metadata that is
    		included as part of the compressed data format from the actual compressed
    		data. For more information, see the `compress()` method
    		description.

    		@throws IOError The data is not valid compressed data; it was not
    						compressed with the same compression algorithm used to
    						compress.
    	**/
    	public function inflate():Void;

    	/**
    		Reads a Boolean value from the byte stream. A single byte is read, and
    		`true` is returned if the byte is nonzero, `false`
    		otherwise.

    		@return Returns `true` if the byte is nonzero,
    				`false` otherwise.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readBoolean():Bool;

    	/**
    		Reads a signed byte from the byte stream.

    		The returned value is in the range -128 to 127.

    		@return An integer between -128 and 127.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readByte():Int;

    	/**
    		Reads the number of data bytes, specified by the `length`
    		parameter, from the byte stream. The bytes are read into the ByteArray
    		object specified by the `bytes` parameter, and the bytes are
    		written into the destination ByteArray starting at the position specified
    		by `offset`.

    		@param bytes  The ByteArray object to read data into.
    		@param offset The offset (position) in `bytes` at which the
    					  read data should be written.
    		@param length The number of bytes to read. The default value of 0 causes
    					  all available data to be read.
    		@throws EOFError   There is not sufficient data available to read.
    		@throws RangeError The value of the supplied offset and length, combined,
    						   is greater than the maximum for a uint.
    	**/
    	public function readBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void;

    	/**
    		Reads an IEEE 754 double-precision(64-bit) floating-point number from the
    		byte stream.

    		@return A double-precision(64-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readDouble():Float;

    	/**
    		Reads an IEEE 754 single-precision(32-bit) floating-point number from the
    		byte stream.

    		@return A single-precision(32-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readFloat():Float;

    	/**
    		Reads a signed 32-bit integer from the byte stream.

    		The returned value is in the range -2147483648 to 2147483647.

    		@return A 32-bit signed integer between -2147483648 and 2147483647.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readInt():Int;

    	/**
    		Reads a signed 64-bit integer from the byte stream.
    		The returned value is in the range −9223372036854775808 to 9223372036854775807.
    		@return A 64-bit signed integer between −9223372036854775808 to 9223372036854775807.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public inline function readInt64():Int64
    	{
    		if (position + 8 > length)
    		{
    			throw new EOFError();
    		}

    		var high:Int;
    		var low:Int;

    		if (endian == LITTLE_ENDIAN)
    		{
    			low = readUnsignedInt();
    			high = readUnsignedInt();
    		}
    		else
    		{
    			high = readUnsignedInt();
    			low = readUnsignedInt();
    		}

    		return Int64.make(high, low);
    	}
    private static inline function set_defaultEndian(value:Endian):Endian
    	{
    		return value;
    	}
    private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end
    	#else
    	static var defaultObjectEncoding(get, set):ObjectEncoding;
    	var bytesAvailable(get, never):UInt;
    	var endian(get, set):Endian;
    	var length(get, set):UInt;
    	var objectEncoding:ObjectEncoding;
    	var position(get, set):UInt;
    	@:require(flash11_4) var shareable(get, set):Bool;
    	private static function get_defaultObjectEncoding():ObjectEncoding;
    	private function get_bytesAvailable():UInt;
    	private function get_endian():Endian;
    	private function get_length():UInt;
    	private function get_objectEncoding():ObjectEncoding;
    	private function get_position():UInt;
    	private function get_shareable():Bool;
    	private static function set_defaultObjectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_endian(value:Endian):Endian;
    	private function set_length(value:UInt):UInt;
    	private function set_objectEncoding(value:ObjectEncoding):ObjectEncoding;
    	private function set_position(value:UInt):UInt;
    	private function set_shareable(value:Bool):Bool;
    	#end

    	public function new();

    	#if flash
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapIntAt(byteIndex:Int, expectedValue:Int, newValue:Int):Int;
    	@:noCompletion @:dox(hide) @:require(flash11_4) public function atomicCompareAndSwapLength(expectedLength:Int, newLength:Int):Int;
    	#end

    	/**
    		Clears the contents of the byte array and resets the `length`
    		and `position` properties to 0. Calling this method explicitly
    		frees up the memory used by the ByteArray instance.

    	**/
    	public function clear():Void;

    	/**
    		Compresses the byte array. The entire byte array is compressed. For
    		content running in Adobe AIR, you can specify a compression algorithm by
    		passing a value (defined in the CompressionAlgorithm class) as the
    		`algorithm` parameter. Flash Player supports only the default
    		algorithm, zlib.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The zlib compressed data format is described at
    		[http://www.ietf.org/rfc/rfc1950.txt](http://www.ietf.org/rfc/rfc1950.txt).

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		The deflate compression algorithm is used in several compression
    		formats, such as zlib, gzip, some zip implementations, and others. When
    		data is compressed using one of those compression formats, in addition to
    		storing the compressed version of the original data, the compression
    		format data (for example, the .zip file) includes metadata information.
    		Some examples of the types of metadata included in various file formats
    		are file name, file modification date/time, original file size, optional
    		comments, checksum data, and more.

    		For example, when a ByteArray is compressed using the zlib algorithm,
    		the resulting ByteArray is structured in a specific format. Certain bytes
    		contain metadata about the compressed data, while other bytes contain the
    		actual compressed version of the original ByteArray data. As defined by
    		the zlib compressed data format specification, those bytes (that is, the
    		portion containing the compressed version of the original data) are
    		compressed using the deflate algorithm. Consequently those bytes are
    		identical to the result of calling
    		`compress(CompressionAlgorithm.DEFLATE)` on the original ByteArray.
    		However, the result from `compress(CompressionAlgorithm.ZLIB)` includes
    		the extra metadata, while the `compress(CompressionAlgorithm.DEFLATE)`
    		result includes only the compressed version of the original ByteArray
    		data and nothing else.

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`compress(CompressionAlgorithm.DEFLATE)`. You must create a
    		ByteArray structured according to the compression format's specification,
    		including the appropriate metadata as well as the compressed data obtained
    		using the deflate format. Likewise, in order to decode data compressed in
    		a format such as gzip or zip, you can't simply call
    		`uncompress(CompressionAlgorithm.DEFLATE)` on that data. First,
    		you must separate the metadata from the compressed data, and you can then
    		use the deflate format to decompress the compressed data.

    	**/
    	public function compress(?algorithm:CompressionAlgorithm):Void;

    	/**
    		Compresses the byte array using the deflate compression algorithm. The
    		entire byte array is compressed.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to the
    		end of the byte array.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to use the deflate format to compress a ByteArray instance's
    		data in a specific format such as gzip or zip, you cannot simply call
    		`deflate()`. You must create a ByteArray structured according
    		to the compression format's specification, including the appropriate
    		metadata as well as the compressed data obtained using the deflate format.
    		Likewise, in order to decode data compressed in a format such as gzip or
    		zip, you can't simply call `inflate()` on that data. First, you
    		must separate the metadata from the compressed data, and you can then use
    		the deflate format to decompress the compressed data.

    	**/
    	public function deflate():Void;

    	/**
    		Decompresses the byte array using the deflate compression algorithm. The
    		byte array must have been compressed using the same algorithm.

    		After the call, the `length` property of the ByteArray is
    		set to the new length. The `position` property is set to 0.

    		The deflate compression algorithm is described at
    		[http://www.ietf.org/rfc/rfc1951.txt](http://www.ietf.org/rfc/rfc1951.txt).

    		In order to decode data compressed in a format that uses the deflate
    		compression algorithm, such as data in gzip or zip format, it will not
    		work to simply call `inflate()` on a ByteArray containing the
    		compression formation data. First, you must separate the metadata that is
    		included as part of the compressed data format from the actual compressed
    		data. For more information, see the `compress()` method
    		description.

    		@throws IOError The data is not valid compressed data; it was not
    						compressed with the same compression algorithm used to
    						compress.
    	**/
    	public function inflate():Void;

    	/**
    		Reads a Boolean value from the byte stream. A single byte is read, and
    		`true` is returned if the byte is nonzero, `false`
    		otherwise.

    		@return Returns `true` if the byte is nonzero,
    				`false` otherwise.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readBoolean():Bool;

    	/**
    		Reads a signed byte from the byte stream.

    		The returned value is in the range -128 to 127.

    		@return An integer between -128 and 127.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readByte():Int;

    	/**
    		Reads the number of data bytes, specified by the `length`
    		parameter, from the byte stream. The bytes are read into the ByteArray
    		object specified by the `bytes` parameter, and the bytes are
    		written into the destination ByteArray starting at the position specified
    		by `offset`.

    		@param bytes  The ByteArray object to read data into.
    		@param offset The offset (position) in `bytes` at which the
    					  read data should be written.
    		@param length The number of bytes to read. The default value of 0 causes
    					  all available data to be read.
    		@throws EOFError   There is not sufficient data available to read.
    		@throws RangeError The value of the supplied offset and length, combined,
    						   is greater than the maximum for a uint.
    	**/
    	public function readBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void;

    	/**
    		Reads an IEEE 754 double-precision(64-bit) floating-point number from the
    		byte stream.

    		@return A double-precision(64-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readDouble():Float;

    	/**
    		Reads an IEEE 754 single-precision(32-bit) floating-point number from the
    		byte stream.

    		@return A single-precision(32-bit) floating-point number.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readFloat():Float;

    	/**
    		Reads a signed 32-bit integer from the byte stream.

    		The returned value is in the range -2147483648 to 2147483647.

    		@return A 32-bit signed integer between -2147483648 and 2147483647.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public function readInt():Int;

    	/**
    		Reads a signed 64-bit integer from the byte stream.
    		The returned value is in the range −9223372036854775808 to 9223372036854775807.
    		@return A 64-bit signed integer between −9223372036854775808 to 9223372036854775807.
    		@throws EOFError There is not sufficient data available to read.
    	**/
    	public inline function readInt64():Int64
    	{
    		if (position + 8 > length)
    		{
    			throw new EOFError();
    		}

    		var high:Int;
    		var low:Int;

    		if (endian == LITTLE_ENDIAN)
    		{
    			low = readUnsignedInt();
    			high = readUnsignedInt();
    		}
    		else
    		{
    			high = readUnsignedInt();
    			low = readUnsignedInt();
    		}

    		return Int64.make(high, low);
    	}
    public inline function uncompress(algorithm:CompressionAlgorithm = null):Void
    	{
    		#if flash
    		return (algorithm == null) ? this.uncompress() : this.uncompress(algorithm);
    		#else
    		return this.uncompress(algorithm);
    		#end
    	}
    public inline function writeBoolean(value:Bool):Void
    	{
    		this.writeBoolean(value);
    	}
    public inline function writeByte(value:Int):Void
    	{
    		this.writeByte(value);
    	}
    public inline function writeBytes(bytes:ByteArray, offset:UInt = 0, length:UInt = 0):Void
    	{
    		this.writeBytes(bytes, offset, length);
    	}
    public inline function writeDouble(value:Float):Void
    	{
    		this.writeDouble(value);
    	}
    public inline function writeFloat(value:Float):Void
    	{
    		this.writeFloat(value);
    	}
    public inline function writeInt(value:Int):Void
    	{
    		this.writeInt(value);
    	}
    public inline function writeMultiByte(value:String, charSet:String):Void
    	{
    		this.writeMultiByte(value, charSet);
    	}
    public inline function writeObject(object:Dynamic):Void
    	{
    		this.writeObject(object);
    	}
    public inline function writeShort(value:Int):Void
    	{
    		this.writeShort(value);
    	}
    public inline function writeUTF(value:String):Void
    	{
    		this.writeUTF(value);
    	}
    public inline function writeUTFBytes(value:String):Void
    	{
    		this.writeUTFBytes(value);
    	}
    public inline function writeUnsignedInt(value:UInt):Void
    	{
    		this.writeUnsignedInt(value);
    	}
}
