package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Unserializer {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.Unserializer.boot");
    }
    static function initCodes() {
    		var codes = #if flash new flash.utils.ByteArray(); #else new Array(); #end
    		for (i in 0...BASE64.length)
    			codes[StringTools.fastCodeAt(BASE64, i)] = i;
    		return codes;
    	}
    public function new(buf:String) {
    		this.buf = buf;
    		length = this.buf.fastLength();
    		pos = 0;
    		#if neko
    		upos = 0;
    		#end
    		scache = new Array();
    		cache = new Array();
    		var r = DEFAULT_RESOLVER;
    		if (r == null) {
    			r = new DefaultResolver();
    			DEFAULT_RESOLVER = r;
    		}
    		resolver = r;
    	}
    public function readDigits():Dynamic {
        throw new haxe.Exception("TODO haxe.Unserializer.readDigits");
    }
    public function readFloat():Dynamic {
        throw new haxe.Exception("TODO haxe.Unserializer.readFloat");
    }
    public static function run(v:String):Dynamic {
    		return new Unserializer(v).unserialize();
    	}
    public function setResolver(r) {
    		if (r == null)
    			resolver = NullResolver.instance;
    		else
    			resolver = r;
    	}
    public function unserialize():Dynamic {
    		switch (get(pos++)) {
    			case "n".code:
    				return null;
    			case "t".code:
    				return true;
    			case "f".code:
    				return false;
    			case "z".code:
    				return 0;
    			case "i".code:
    				return readDigits();
    			case "I".code:
    				return readDigits64();
    			case "d".code:
    				return readFloat();
    			case "y".code:
    				var len = readDigits();
    				if (get(pos++) != ":".code || len < 0 || length - pos < len)
    					throw "Invalid string length";
    				var s = buf.fastSubstr(pos, len);
    				pos += len;
    				s = StringTools.urlDecode(s);
    				scache.push(s);
    				return s;
    			case "k".code:
    				return Math.NaN;
    			case "m".code:
    				return Math.NEGATIVE_INFINITY;
    			case "p".code:
    				return Math.POSITIVE_INFINITY;
    			case "a".code:
    				var buf = buf;
    				var a = new Array<Dynamic>();
    				#if cpp
    				var cachePos = cache.length;
    				#end
    				cache.push(a);
    				while (true) {
    					var c = get(pos);
    					if (c == "h".code) {
    						pos++;
    						break;
    					}
    					if (c == "u".code) {
    						pos++;
    						var n = readDigits();
    						if (n < 1)
    							throw "Invalid array null count";
    						a[a.length + n - 1] = null;
    					} else
    						a.push(unserialize());
    				}
    				#if cpp
    				return cache[cachePos] = cpp.NativeArray.resolveVirtualArray(a);
    				#else
    				return a;
    				#end
    			case "o".code:
    				var o = {};
    				cache.push(o);
    				unserializeObject(o);
    				return o;
    			case "r".code:
    				var n = readDigits();
    				if (n < 0 || n >= cache.length)
    					throw "Invalid reference";
    				return cache[n];
    			case "R".code:
    				var n = readDigits();
    				if (n < 0 || n >= scache.length)
    					throw "Invalid string reference";
    				return scache[n];
    			case "x".code:
    				throw unserialize();
    			case "c".code:
    				var name = unserialize();
    				var cl = resolver.resolveClass(name);
    				if (cl == null)
    					throw "Class not found " + name;
    				var o = Type.createEmptyInstance(cl);
    				cache.push(o);
    				unserializeObject(o);
    				return o;
    			case "w".code:
    				var name = unserialize();
    				var edecl = resolver.resolveEnum(name);
    				if (edecl == null)
    					throw "Enum not found " + name;
    				var e = unserializeEnum(edecl, unserialize());
    				cache.push(e);
    				return e;
    			case "j".code:
    				var name = unserialize();
    				var edecl = resolver.resolveEnum(name);
    				if (edecl == null)
    					throw "Enum not found " + name;
    				if (get(pos++) != ":".code)
    					throw "Invalid enum format";
    				var index = readDigits();
    				var e = Type.createEnumIndex(edecl, index, unserializeEnumArgs());
    				cache.push(e);
    				return e;
    			case "l".code:
    				var l = new List();
    				cache.push(l);
    				var buf = buf;
    				while (get(pos) != "h".code)
    					l.add(unserialize());
    				pos++;
    				return l;
    			case "b".code:
    				var h = new haxe.ds.StringMap();
    				cache.push(h);
    				var buf = buf;
    				while (get(pos) != "h".code) {
    					var s = unserialize();
    					h.set(s, unserialize());
    				}
    				pos++;
    				return h;
    			case "q".code:
    				var h = new haxe.ds.IntMap();
    				cache.push(h);
    				var buf = buf;
    				var c = get(pos++);
    				while (c == ":".code) {
    					var i = readDigits();
    					h.set(i, unserialize());
    					c = get(pos++);
    				}
    				if (c != "h".code)
    					throw "Invalid IntMap format";
    				return h;
    			case "M".code:
    				var h = new haxe.ds.ObjectMap();
    				cache.push(h);
    				var buf = buf;
    				while (get(pos) != "h".code) {
    					var s = unserialize();
    					h.set(s, unserialize());
    				}
    				pos++;
    				return h;
    			case "v".code:
    				var d;
    				if (get(pos) >= '0'.code && get(pos) <= '9'.code && get(pos + 1) >= '0'.code && get(pos + 1) <= '9'.code && get(pos + 2) >= '0'.code
    					&& get(pos + 2) <= '9'.code && get(pos + 3) >= '0'.code && get(pos + 3) <= '9'.code && get(pos + 4) == '-'.code) {
    					// Included for backwards compatibility
    					d = Date.fromString(buf.fastSubstr(pos, 19));
    					pos += 19;
    				} else
    					d = Date.fromTime(readFloat());
    				cache.push(d);
    				return d;
    			case "s".code:
    				var len = readDigits();
    				var buf = buf;
    				if (get(pos++) != ":".code || len < 0 || length - pos < len)
    					throw "Invalid bytes length";
    				var end = pos + len;
    				// skip base64 padding, which the php target used to emit
    				while (len > 0 && get(pos + len - 1) == "=".code)
    					len--;
    				#if neko
    				var bytes = haxe.io.Bytes.ofData(base_decode(untyped buf.fastSubstr(pos, len).__s, untyped BASE64.__s));
    				#elseif php
    				var phpEncoded = php.Global.strtr(buf.fastSubstr(pos, len), '%:', '+/');
    				var bytes = haxe.io.Bytes.ofData(php.Global.base64_decode(phpEncoded));
    				#else
    				var codes = CODES;
    				if (codes == null) {
    					codes = initCodes();
    					CODES = codes;
    				}
    				var i = pos;
    				var rest = len & 3;
    				var size = (len >> 2) * 3 + ((rest >= 2) ? rest - 1 : 0);
    				var max = i + (len - rest);
    				var bytes = haxe.io.Bytes.alloc(size);
    				var bpos = 0;
    				while (i < max) {
    					var c1 = codes[StringTools.fastCodeAt(buf, i++)];
    					var c2 = codes[StringTools.fastCodeAt(buf, i++)];
    					bytes.set(bpos++, (c1 << 2) | (c2 >> 4));
    					var c3 = codes[StringTools.fastCodeAt(buf, i++)];
    					bytes.set(bpos++, (c2 << 4) | (c3 >> 2));
    					var c4 = codes[StringTools.fastCodeAt(buf, i++)];
    					bytes.set(bpos++, (c3 << 6) | c4);
    				}
    				if (rest >= 2) {
    					var c1 = codes[StringTools.fastCodeAt(buf, i++)];
    					var c2 = codes[StringTools.fastCodeAt(buf, i++)];
    					bytes.set(bpos++, (c1 << 2) | (c2 >> 4));
    					if (rest == 3) {
    						var c3 = codes[StringTools.fastCodeAt(buf, i++)];
    						bytes.set(bpos++, (c2 << 4) | (c3 >> 2));
    					}
    				}
    				#end
    				pos = end;
    				cache.push(bytes);
    				return bytes;
    			case "C".code:
    				var name = unserialize();
    				var cl = resolver.resolveClass(name);
    				if (cl == null)
    					throw "Class not found " + name;
    				var o:Dynamic = Type.createEmptyInstance(cl);
    				cache.push(o);
    				o.hxUnserialize(this);
    				if (get(pos++) != "g".code)
    					throw "Invalid custom data";
    				return o;
    			case "A".code:
    				var name = unserialize();
    				var cl = resolver.resolveClass(name);
    				if (cl == null)
    					throw "Class not found " + name;
    				return cl;
    			case "B".code:
    				var name = unserialize();
    				var e = resolver.resolveEnum(name);
    				if (e == null)
    					throw "Enum not found " + name;
    				return e;
    			default:
    		}
    		pos--;
    		throw("Invalid char " + buf.fastCharAt(pos) + " at position " + pos);
    	}
    public function unserializeEnum():Dynamic {
        throw new haxe.Exception("TODO haxe.Unserializer.unserializeEnum");
    }
    public function unserializeObject():Dynamic {
        throw new haxe.Exception("TODO haxe.Unserializer.unserializeObject");
    }
}
