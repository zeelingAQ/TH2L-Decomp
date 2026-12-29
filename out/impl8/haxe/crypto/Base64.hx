package haxe.crypto;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Base64 {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO haxe.crypto.Base64.boot");
    }
    public static function decode(source:String):Bytes
    	{
    		return HaxeBase64.decode(source);
    	}
}
