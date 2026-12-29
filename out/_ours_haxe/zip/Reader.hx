package haxe.zip;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Reader {

    public function new(i) {
    		this.i = i;
    	}
    public function read():List<Entry> {
    		var l = new List();
    		var buf = null;
    		var tmp = null;
    		while (true) {
    			var e = readEntryHeader();
    			if (e == null)
    				break;
    			// do we have a data descriptor? (see readEntryHeader)
    			if (e.compressed) {
    				#if neko
    				// enter progressive mode : we use a different input which has
    				// a temporary buffer, this is necessary since we have to uncompress
    				// progressively, and after that we might have pending read data
    				// that needs to be processed
    				var bufSize = 65536;
    				if (buf == null) {
    					buf = new haxe.io.BufferInput(i, haxe.io.Bytes.alloc(bufSize));
    					tmp = haxe.io.Bytes.alloc(bufSize);
    					i = buf;
    				}
    				var out = new haxe.io.BytesBuffer();
    				var z = new neko.zip.Uncompress(-15);
    				z.setFlushMode(neko.zip.Flush.SYNC);
    				while (true) {
    					if (buf.available == 0)
    						buf.refill();
    					var p = bufSize - buf.available;
    					if (p != buf.pos) {
    						// because of lack of "srcLen" in zip api, we need to always be stuck to the buffer end
    						buf.buf.blit(p, buf.buf, buf.pos, buf.available);
    						buf.pos = p;
    					}
    					var r = z.execute(buf.buf, buf.pos, tmp, 0);
    					out.addBytes(tmp, 0, r.write);
    					buf.pos += r.read;
    					buf.available -= r.read;
    					if (r.done)
    						break;
    				}
    				#else
    				var bufSize = 65536;
    				if (tmp == null)
    					tmp = haxe.io.Bytes.alloc(bufSize);
    				var out = new haxe.io.BytesBuffer();
    				var z = new InflateImpl(i, false, false);
    				while (true) {
    					var n = z.readBytes(tmp, 0, bufSize);
    					out.addBytes(tmp, 0, n);
    					if (n < bufSize)
    						break;
    				}
    				#end
    				e.data = out.getBytes();
    				e.compressed = false;
    			} else
    				e.data = i.read(e.dataSize);
    public function readEntryHeader():Null<Entry> {
    		var i = this.i;
    		var h = i.readInt32();
    		if (h == 0x02014B50 || h == 0x06054B50)
    			return null;
    		if (h != 0x04034B50)
    			throw "Invalid Zip Data";
    		var version = i.readUInt16();
    		var flags = i.readUInt16();
    		var utf8 = flags & 0x800 != 0;
    		if ((flags & 0xF7F1) != 0)
    			throw "Unsupported flags " + flags;
    		var compression = i.readUInt16();
    		var compressed = (compression != 0);
    		if (compressed && compression != 8)
    			throw "Unsupported compression " + compression;
    		var mtime = readZipDate();
    		var crc32:Null<Int> = i.readInt32();
    		var csize = i.readInt32();
    		var usize = i.readInt32();
    		var fnamelen = i.readInt16();
    		var elen = i.readInt16();
    		var fname = i.readString(fnamelen);
    		var fields = readExtraFields(elen);
    		if (utf8)
    			fields.push(FUtf8);
    		var data = null;
    		// we have a data descriptor that store the real crc/sizes
    		// after the compressed data, let's wait for it
    		if ((flags & 8) != 0)
    			crc32 = null;
    		return {
    			fileName: fname,
    			fileSize: usize,
    			fileTime: mtime,
    			compressed: compressed,
    			dataSize: csize,
    			data: data,
    			crc32: crc32,
    			extraFields: fields,
    		};
    	}
    public function readExtraFields():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.Reader.readExtraFields");
    }
    public static function readZip(i:haxe.io.Input) {
    		var r = new Reader(i);
    		return r.read();
    	}
    public function readZipDate():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.Reader.readZipDate");
    }
}
