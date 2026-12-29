package openfl.errors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class EOFError {

    public function new(message:String = null, id:Int = 0)
    	{
    		super("End of file was encountered");

    		name = "EOFError";
    		errorID = 2030;
    	}
}
