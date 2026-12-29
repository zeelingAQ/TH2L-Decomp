package haxe;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NativeStackTrace {

    static public inline function saveStack(exception:Any):Void {
    	}
    static public function toHaxe(nativeStackTrace:NativeTrace, skip:Int = 0):Array<StackItem> {
    		var stack = [];
    		for(i in 0...nativeStackTrace.length) {
    			if(skip > i) {
    				continue;
    			}
    			var elem = nativeStackTrace[i];
    			stack.push(FilePos(Method(null, elem._3), elem._1, elem._2));
    		}
    		return stack;
    	}
    }
}
