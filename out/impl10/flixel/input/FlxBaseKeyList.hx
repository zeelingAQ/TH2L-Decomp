package flixel.input;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBaseKeyList {

    inline function check(keyCode:Int):Bool
    	{
    		return keyManager.checkStatusUnsafe(keyCode, status);
    	}
    function get_ANY():Bool
    	{
    		for (key in keyManager._keyListArray)
    		{
    			if (key != null && check(key.ID))
    			{
    				return true;
    			}
    		}
    		return false;
    	}
    function get_NONE():Bool
    	{
    		for (key in keyManager._keyListArray)
    		{
    			if (key != null && check(key.ID))
    			{
    				return false;
    			}
    		}
    		return true;
    	}
    public function new(status:FlxInputState, keyManager:FlxKeyManager<Dynamic, Dynamic>)
    	{
    		this.status = status;
    		this.keyManager = keyManager;
    	}
}
