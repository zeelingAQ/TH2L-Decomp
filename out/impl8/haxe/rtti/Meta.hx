package haxe.rtti;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Meta {

    private static function getMeta(t:Dynamic):MetaObject {
    		#if php
    		return php.Boot.getMeta(t.phpClassName);
    		#elseif java
    		var ret = Reflect.field(t, "__meta__");
    		if (ret == null && Std.isOfType(t, Class)) {
    			if (jvm.NativeTools.NativeClassTools.native(t).isInterface()) {
    				var name = Type.getClassName(t),
    					cls = Type.resolveClass(name + '_HxMeta');
    				if (cls != null)
    					return Reflect.field(cls, "__meta__");
    			}
    		}
    		return ret;
    		#elseif hl
    		var t:hl.BaseType = t;
    		return t.__meta__;
    		#else
    		return untyped t.__meta__;
    		#end
    	}
    public static function getType(t:Dynamic):Dynamic<Array<Dynamic>> {
    		var meta = getMeta(t);
    		return (meta == null || meta.obj == null) ? {} : meta.obj;
    	}
}
