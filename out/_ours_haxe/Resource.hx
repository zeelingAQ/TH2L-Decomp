package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Resource {

    public static function getBytes(name:String):haxe.io.Bytes {
    		var data = getContent().get(name, null);
    		if (data == null)
    			return null;
    		return Bytes.ofData(data);
    	}
    }
}
