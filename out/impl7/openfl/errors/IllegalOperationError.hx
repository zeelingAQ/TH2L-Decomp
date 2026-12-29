package openfl.errors;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class IllegalOperationError {

    public function new(message:String = "", id:Int = 0)
    	{
    		super(message, id);

    		name = "IllegalOperationError";
    	}
}
