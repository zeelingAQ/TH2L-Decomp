package haxe.exceptions;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PosException {

    public function new(message:String, ?previous:Exception, ?pos:PosInfos):Void {
    		super(message, previous);
    		if (pos == null) {
    			posInfos = { fileName:'(unknown)', lineNumber:0, className:'(unknown)', methodName:'(unknown)' }
    		} else {
    			posInfos = pos;
    		}
    	}
    override function toString():String {
    		return '${super.toString()} in ${posInfos.className}.${posInfos.methodName} at ${posInfos.fileName}:${posInfos.lineNumber}';
    	}
    }
}
