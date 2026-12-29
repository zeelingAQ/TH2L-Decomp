package flixel.util;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class LabelValuePair {
    // ---- 字段（成员表实证，3 个）----
    public var create:Dynamic;
    public var put:Dynamic;
    public var destroy:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.util.LabelValuePair.boot");
    }
    public inline function create(label:String, value:Dynamic):LabelValuePair
    	{
    		this.label = label;
    		this.value = value;
    		return this;
    	}
    public inline function destroy():Void
    	{
    		label = null;
    		value = null;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.util.LabelValuePair.new");
    }
    public function put():Dynamic {
        throw new haxe.Exception("TODO flixel.util.LabelValuePair.put");
    }
    public static inline function weak(label:String, value:Dynamic):LabelValuePair
    	{
    		return _pool.get().create(label, value);
    	}
}
