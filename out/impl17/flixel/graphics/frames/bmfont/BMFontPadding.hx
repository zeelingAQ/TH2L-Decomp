package flixel.graphics.frames.bmfont;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BMFontPadding {

    static function fromBytes(bytes:BytesInput)
    	{
    		final blockSize = bytes.readInt32();
    		final size = bytes.readInt16();
    		final bitField = bytes.readByte();
    		final charsetByte = bytes.readByte();
    		final fontInfo:BMFontInfo =
    		{
    			size: size,
    			smooth: (bitField & 0x80) != 0,
    			unicode: (bitField & (0x80 >> 1)) != 0,
    			italic: (bitField & (0x80 >> 2)) != 0,
    			bold: (bitField & (0x80 >> 3)) != 0,
    			fixedHeight: (bitField & (0x80 >> 4)) != 0,
    			charset: charsetByte > 0 ? String.fromCharCode(charsetByte) : "",
    			stretchH: bytes.readUInt16(),
    			aa: bytes.readByte(),
    			padding: BMFontPadding.fromBytes(new BytesInput(bytes.read(4))),
    			spacing: BMFontSpacing.fromBytes(new BytesInput(bytes.read(2))),
    			outline: bytes.readByte(),
    			face: bytes.readString(blockSize - 14 - 1)
    		};
    		bytes.readByte(); // skip the null terminator of the string
    		return fontInfo;
    	}
    public static inline function fromString(data:String):BMFontPadding
    	{
    		final values = data.split(',');
    		return
    		{
    			up: Std.parseInt(values[0]),
    			right: Std.parseInt(values[1]),
    			down: Std.parseInt(values[2]),
    			left: Std.parseInt(values[3])
    		};
    	}
    public inline function new(up = 0, right = 0, down = 0, left = 0)
    	{
    		this.up = up;
    		this.right = right;
    		this.down = down;
    		this.left = left;
    	}
}
