package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class JNIStaticField {

    public function get(jobject:Dynamic):Dynamic
    	{
    		#if (android && lime_cffi && !macro)
    		return NativeCFFI.lime_jni_get_member(field, jobject);
    		#else
    		return null;
    		#end
    	}
    public function new(field:Dynamic)
    	{
    		this.field = field;
    	}
    public function set(jobject:Dynamic, value:Dynamic):Dynamic
    	{
    		#if (android && lime_cffi && !macro)
    		NativeCFFI.lime_jni_set_member(field, jobject, value);
    		#end
    		return value;
    	}
}
