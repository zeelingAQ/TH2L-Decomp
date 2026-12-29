package haxe.io;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class BytesInput {

    public function new(b:Bytes, ?pos:Int, ?len:Int) {
    		if (pos == null)
    			pos = 0;
    		if (len == null)
    			len = b.length - pos;
    		if (pos < 0 || len < 0 || pos + len > b.length)
    			throw Error.OutsideBounds;

    		this.b = b.getData();
    		this.pos = pos;
    		this.len = len;
    		this.totlen = len;
    	}
    public override function readByte():Int {
    		if (len == 0)
    			throw new Eof();
    		--len;
    		return b[pos++];
    	}
    public override function readBytes(buf:Bytes, pos, len):Int {
    		if (pos < 0 || len < 0 || pos + len > buf.length)
    			throw Error.OutsideBounds;
    		if (this.len == 0 && len > 0)
    			throw new Eof();
    		if (this.len < len)
    			len = this.len;
    		buf.getData().blit(pos, b, this.pos, len);
    		this.pos += len;
    		this.len -= len;
}
