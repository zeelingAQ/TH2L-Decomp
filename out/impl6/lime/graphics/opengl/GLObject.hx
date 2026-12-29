package lime.graphics.opengl;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GLObject {

    public static function fromInt(type:GLObjectType, id:Int):GLObject
    	{
    		if (id == 0) return null;

    		#if (lime_cffi && (lime_opengl || lime_opengles) && !macro)
    		var object = NativeCFFI.lime_gl_object_from_id(id, type);

    		if (object != null)
    		{
    			return object;
    		}

    		object = new GLObject(id);
    		object.ptr = NativeCFFI.lime_gl_object_register(id, type, object);
    		return object;
    		#else
    		return null;
    		#end
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GLObject.new");
    }
}
