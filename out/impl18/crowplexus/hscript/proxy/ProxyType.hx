package crowplexus.hscript.proxy;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ProxyType {

    public function allEnums():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.proxy.ProxyType.allEnums");
    }
    public function createEmptyInstance():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.proxy.ProxyType.createEmptyInstance");
    }
    public function createEnum():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.proxy.ProxyType.createEnum");
    }
    public function createEnumIndex():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.proxy.ProxyType.createEnumIndex");
    }
    public function createInstance():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.proxy.ProxyType.createInstance");
    }
    inline static function enumConstructor(e: Dynamic): String {
    		if (Std.isOfType(e, HEnumValue))
    			return cast(e, HEnumValue).name;
    		return Type.enumConstructor(e);
    	}
    inline static function enumEq(a: Dynamic, b: Dynamic): Bool {
    		var isScripted: Bool = Std.isOfType(a, HEnumValue) && Std.isOfType(b, HEnumValue);
    		if (isScripted)
    			return cast(a, HEnumValue).compare(cast(b, HEnumValue));
    		return Type.enumEq(a, b);
    	}
    inline static function enumIndex(e: Dynamic): Int {
    		if (Std.isOfType(e, HEnumValue))
    			return cast(e, HEnumValue).index;
    		return Type.enumIndex(e);
    	}
    inline static function enumParameters(e: Dynamic): Array<Dynamic> {
    		if (Std.isOfType(e, HEnumValue))
    			return cast(e, HEnumValue).args;
    		return Type.enumParameters(e);
    	}
    public function getClass():Dynamic {
        throw new haxe.Exception("TODO crowplexus.hscript.proxy.ProxyType.getClass");
    }
    inline static function getClassFields(c: Class<Dynamic>): Array<String> {
    		return Type.getClassFields(c);
    	}
    inline static function getClassName(c: Class<Dynamic>): String {
    		return Type.getClassName(c);
    	}
    inline static function getEnum(o: EnumValue): Enum<Dynamic> {
    		// TODO: SUPPORT HSCRIPT ENUMS
    		return Type.getEnum(o);
    	}
    inline static function getEnumConstructs(e: Enum<Dynamic>): Array<String> {
    		// TODO: SUPPORT HSCRIPT ENUMS
    		return Type.getEnumConstructs(e);
    	}
    inline static function getEnumName(e: Enum<Dynamic>): String {
    		var isScripted: Bool = Std.isOfType(e, HEnumValue);
    		if (isScripted)
    			return cast(e, HEnumValue).getEnumName();
    		return Type.getEnumName(e);
    	}
    inline static function getInstanceFields(c: Class<Dynamic>): Array<String> {
    		return Type.getInstanceFields(c);
    	}
    inline static function getSuperClass(c: Class<Dynamic>): Class<Dynamic> {
    		return Type.getSuperClass(c);
    	}
    inline static function resolveClass(name: String): Class<Dynamic> {
    		return Type.resolveClass(name);
    	}
    inline static function resolveEnum(name: String): Enum<Dynamic> {
    		return Type.resolveEnum(name);
    	}
    inline static function typeof(v: Dynamic): Type.ValueType {
    		return Type.typeof(v);
    	}
}
