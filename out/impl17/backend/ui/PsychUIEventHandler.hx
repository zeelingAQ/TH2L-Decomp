package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUIEventHandler {

    public static function event(id:String, sender:Dynamic)
    	{
    		var state:Dynamic = cast FlxG.state;
    		if(state == null) return;

    		while(state.subState != null)
    			state = cast state.subState;

    		if(state != null && state.UIEvent != null)
    			state.UIEvent(id, sender);
    	}
}
