package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Serializer {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.Serializer.boot");
    }
    public function new() {
    		buf = new StringBuf();
    		cache = new Array();
    		useCache = USE_CACHE;
    		useEnumIndex = USE_ENUM_INDEX;
    		shash = new haxe.ds.StringMap();
    		scount = 0;
    	}
    public static function run(v:Dynamic) {
    		var s = new Serializer();
    		s.serialize(v);
    		return s.toString();
    	}
    public function serialize(v:Dynamic) {
    		switch (Type.typeof(v)) {
    			case TNull:
    				buf.add("n");
    			case TInt:
    				var v:Int = v;
    				if (v == 0) {
    					buf.add("z");
    					return;
    				}
    				buf.add("i");
    				buf.add(v);
    			case TInt64:
    				var v:haxe.Int64 = v;
    				buf.add("I");
    				buf.add(Std.string(v));
    			case TFloat:
    				var v:Float = v;
    				if (Math.isNaN(v))
    					buf.add("k");
    				else if (!Math.isFinite(v))
    					buf.add(if (v < 0) "m" else "p");
    				else {
    					buf.add("d");
    					buf.add(v);
    				}
    			case TBool:
    				buf.add(if (v) "t" else "f");
    			case TClass(String):
    				serializeString(v);
    			case TClass(_) if (useCache && serializeRef(v)):
    			case TClass(Array):
    				var ucount = 0;
    				buf.add("a");
    				var v:Array<Dynamic> = v;
    				var l = v.length;
    				for (i in 0...l) {
    					if (v[i] == null)
    						ucount++;
    					else {
    						if (ucount > 0) {
    							if (ucount == 1)
    								buf.add("n");
    							else {
    								buf.add("u");
    								buf.add(ucount);
    							}
    							ucount = 0;
    						}
    						serialize(v[i]);
    					}
    				}
    				if (ucount > 0) {
    					if (ucount == 1)
    						buf.add("n");
    					else {
    						buf.add("u");
    						buf.add(ucount);
    					}
    				}
    				buf.add("h");
    			case TClass(haxe.ds.List):
    				buf.add("l");
    				var v:List<Dynamic> = v;
    				for (i in v)
    					serialize(i);
    				buf.add("h");
    			case TClass(haxe.ds.StringMap):
    				buf.add("b");
    				var v:haxe.ds.StringMap<Dynamic> = v;
    				for (k in v.keys()) {
    					serializeString(k);
    					serialize(v.get(k));
    				}
    				buf.add("h");
    			case TClass(haxe.ds.IntMap):
    				buf.add("q");
    				var v:haxe.ds.IntMap<Dynamic> = v;
    				for (k in v.keys()) {
    					buf.add(":");
    					buf.add(k);
    					serialize(v.get(k));
    				}
    				buf.add("h");
    			case TClass(haxe.ds.ObjectMap):
    				buf.add("M");
    				var v:haxe.ds.ObjectMap<Dynamic, Dynamic> = v;
    				for (k in v.keys()) {
    					serialize(k);
    					serialize(v.get(k));
    				}
    				buf.add("h");
    			case TClass(Date):
    				var d:Date = v;
    				buf.add("v");
    				buf.add(d.getTime());
    			case TClass(haxe.io.Bytes):
    				var v:haxe.io.Bytes = v;
    				#if neko
    				var chars = new String(base_encode(v.getData(), untyped BASE64.__s));
    				buf.add("s");
    				buf.add(chars.length);
    				buf.add(":");
    				buf.add(chars);
    				#elseif php
    				var chars = new String(php.Global.base64_encode(v.getData()));
    				chars = php.Global.rtrim(php.Global.strtr(chars, '+/', '%:'), '=');
    				buf.add("s");
    				buf.add(chars.length);
    				buf.add(":");
    				buf.add(chars);
    				#else
    				buf.add("s");
    				buf.add(Math.ceil((v.length * 8) / 6));
    				buf.add(":");

    				var i = 0;
    				var max = v.length - 2;
    				var b64 = BASE64_CODES;
    				if (b64 == null) {
    					b64 = new haxe.ds.Vector(BASE64.length);
    					for (i in 0...BASE64.length)
    						b64[i] = BASE64.charCodeAt(i);
    					BASE64_CODES = b64;
    				}
    				while (i < max) {
    					var b1 = v.get(i++);
    					var b2 = v.get(i++);
    					var b3 = v.get(i++);

    					buf.addChar(b64[b1 >> 2]);
    					buf.addChar(b64[((b1 << 4) | (b2 >> 4)) & 63]);
    					buf.addChar(b64[((b2 << 2) | (b3 >> 6)) & 63]);
    					buf.addChar(b64[b3 & 63]);
    				}
    				if (i == max) {
    					var b1 = v.get(i++);
    					var b2 = v.get(i++);
    					buf.addChar(b64[b1 >> 2]);
    					buf.addChar(b64[((b1 << 4) | (b2 >> 4)) & 63]);
    					buf.addChar(b64[(b2 << 2) & 63]);
    				} else if (i == max + 1) {
    					var b1 = v.get(i++);
    					buf.addChar(b64[b1 >> 2]);
    					buf.addChar(b64[(b1 << 4) & 63]);
    				}
    				#end
    			case TClass(c):
    				if (
    					#if flash
    					try
    						v.hxSerialize != null
    					catch (e:Dynamic)
    						false
    					#elseif (java || python)
    					Reflect.hasField(v, "hxSerialize")
    					#elseif php
    					php.Global.method_exists(v, 'hxSerialize')
    					#else
    					v.hxSerialize != null
    					#end) {
    					buf.add("C");
    					serializeString(Type.getClassName(c));
    					v.hxSerialize(this);
    					buf.add("g");
    				} else {
    					buf.add("c");
    					serializeString(Type.getClassName(c));
    					#if flash
    					serializeClassFields(v, c);
    					#else
    					serializeFields(v);
    					#end
    				}
    			case TObject:
    				if (Std.isOfType(v, Class)) {
    					var className = Type.getClassName(v);
    					#if (flash || cpp)
    					// Currently, Enum and Class are the same for flash and cpp.
    					//  use resolveEnum to test if it is actually an enum
    					if (Type.resolveEnum(className) != null)
    						buf.add("B")
    					else
    					#end
    					buf.add("A");
    					serializeString(className);
    				} else if (Std.isOfType(v, Enum)) {
    					buf.add("B");
    					serializeString(Type.getEnumName(v));
    				} else {
    					if (useCache && serializeRef(v))
    						return;
    					buf.add("o");
    					serializeFields(v);
    				}
    			case TEnum(e):
    				if (useCache) {
    					if (serializeRef(v))
    						return;
    					cache.pop();
    				}
    				buf.add(useEnumIndex ? "j" : "w");
    				serializeString(Type.getEnumName(e));
    				#if neko
    				if (useEnumIndex) {
    					buf.add(":");
    					buf.add(v.index);
    				} else
    					serializeString(new String(v.tag));
    				buf.add(":");
    				if (v.args == null)
    					buf.add(0);
    				else {
    					var l:Int = untyped __dollar__asize(v.args);
    					buf.add(l);
    					for (i in 0...l)
    						serialize(v.args[i]);
    				}
    				#elseif flash
    				if (useEnumIndex) {
    					buf.add(":");
    					var i:Int = v.index;
    					buf.add(i);
    				} else
    					serializeString(v.tag);
    				buf.add(":");
    				var pl:Array<Dynamic> = v.params;
    				if (pl == null)
    					buf.add(0);
    				else {
    					buf.add(pl.length);
    					for (p in pl)
    						serialize(p);
    				}
    				#elseif cpp
    				var enumBase:cpp.EnumBase = v;
    				if (useEnumIndex) {
    					buf.add(":");
    					buf.add(enumBase.getIndex());
    				} else
    					serializeString(enumBase.getTag());
    				buf.add(":");
    				var len = enumBase.getParamCount();
    				buf.add(len);
    				for (p in 0...len)
    					serialize(enumBase.getParamI(p));
    				#elseif php
    				if (useEnumIndex) {
    					buf.add(":");
    					buf.add(v.index);
    				} else
    					serializeString(v.tag);
    				buf.add(":");
    				var l:Int = php.Syntax.code("count({0})", v.params);
    				if (l == 0 || v.params == null)
    					buf.add(0);
    				else {
    					buf.add(l);
    					for (i in 0...l) {
    						#if php
    						serialize(v.params[i]);
    						#end
    					}
    				}
    				#elseif (java || python || hl || eval)
    				if (useEnumIndex) {
    					buf.add(":");
    					buf.add(Type.enumIndex(v));
    				} else
    					serializeString(Type.enumConstructor(v));
    				buf.add(":");
    				var arr:Array<Dynamic> = Type.enumParameters(v);
    				if (arr != null) {
    					buf.add(arr.length);
    					for (v in arr)
    						serialize(v);
    				} else {
    					buf.add("0");
    				}
    				#elseif (js && !js_enums_as_arrays)
    				if (useEnumIndex) {
    					buf.add(":");
    					buf.add(v._hx_index);
    				} else
    					serializeString(Type.enumConstructor(v));
    				buf.add(":");
    				var params = Type.enumParameters(v);
    				buf.add(params.length);
    				for (p in params)
    					serialize(p);
    				#else
    				if (useEnumIndex) {
    					buf.add(":");
    					buf.add(v[1]);
    				} else
    					serializeString(v[0]);
    				buf.add(":");
    				var l = __getField(v, "length");
    				buf.add(l - 2);
    				for (i in 2...l)
    					serialize(v[i]);
    				#end
    				if (useCache)
    					cache.push(v);
    			case TFunction:
    				throw "Cannot serialize function";
    			default:
    				#if neko
    				if (untyped (__i32__kind != null && __dollar__iskind(v, __i32__kind))) {
    					buf.add("i");
    					buf.add(v);
    					return;
    				}
    				#end
    				throw "Cannot serialize " + Std.string(v);
    		}
    	}
    public function serializeFields():Dynamic {
        throw new haxe.Exception("TODO haxe.Serializer.serializeFields");
    }
    public function serializeRef():Dynamic {
        throw new haxe.Exception("TODO haxe.Serializer.serializeRef");
    }
    public function serializeString():Dynamic {
        throw new haxe.Exception("TODO haxe.Serializer.serializeString");
    }
    public function toString() {
    		return buf.toString();
    	}
}
