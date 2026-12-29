package haxe.exceptions;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NotImplementedException {

    public function new(message:String = 'Not implemented', ?previous:Exception, ?pos:PosInfos):Void {
    		super(message, previous, pos);
    	}
    }
}
