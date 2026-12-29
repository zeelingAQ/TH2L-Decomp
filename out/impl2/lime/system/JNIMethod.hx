package lime.system;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class JNIMethod {
    // ---- 字段（成员表实证，4 个）----
    public var callMember:Dynamic;
    public var callStatic:Dynamic;
    public var getMemberMethod:Dynamic;
    public var getStaticMethod:Dynamic;

    public static function callMember(method:Dynamic, jobject:Dynamic, a:Array<Dynamic>):Dynamic
    	{
    		switch (a.length)
    		{
    			case 0:
    				return method(jobject);
    			case 1:
    				return method(jobject, a[0]);
    			case 2:
    				return method(jobject, a[0], a[1]);
    			case 3:
    				return method(jobject, a[0], a[1], a[2]);
    			case 4:
    				return method(jobject, a[0], a[1], a[2], a[3]);
    			case 5:
    				return method(jobject, a[0], a[1], a[2], a[3], a[4]);
    			case 6:
    				return method(jobject, a[0], a[1], a[2], a[3], a[4], a[5]);
    			case 7:
    				return method(jobject, a[0], a[1], a[2], a[3], a[4], a[5], a[6]);
    			default:
    				return null;
    		}
    	}
    public static function callStatic(method:Dynamic, a:Array<Dynamic>):Dynamic
    	{
    		switch (a.length)
    		{
    			case 0:
    				return method();
    			case 1:
    				return method(a[0]);
    			case 2:
    				return method(a[0], a[1]);
    			case 3:
    				return method(a[0], a[1], a[2]);
    			case 4:
    				return method(a[0], a[1], a[2], a[3]);
    			case 5:
    				return method(a[0], a[1], a[2], a[3], a[4]);
    			case 6:
    				return method(a[0], a[1], a[2], a[3], a[4], a[5]);
    			case 7:
    				return method(a[0], a[1], a[2], a[3], a[4], a[5], a[6]);
    			default:
    				return null;
    		}
    	}
    public function getMemberMethod(useArray:Bool):Dynamic
    	{
    		if (useArray)
    		{
    			return callMember;
    		}
    		else
    		{
    			return Reflect.makeVarArgs(callMember);
    		}
    	}
    public function getStaticMethod(useArray:Bool):Dynamic
    	{
    		if (useArray)
    		{
    			return callStatic;
    		}
    		else
    		{
    			return Reflect.makeVarArgs(callStatic);
    		}
    	}
    public function new(field:Dynamic)
    	{
    		this.field = field;
    	}
}
