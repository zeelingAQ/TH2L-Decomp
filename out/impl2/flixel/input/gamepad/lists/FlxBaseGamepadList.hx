package flixel.input.gamepad.lists;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBaseGamepadList {
    // ---- 字段（成员表实证，8 个）----
    public var check:Dynamic;
    public var checkRaw:Dynamic;
    public var get_ANY:Dynamic;
    public var get_ALL:Dynamic;
    public var get_NONE:Dynamic;
    public var check:Dynamic;
    public var get_ANY:Dynamic;
    public var get_NONE:Dynamic;

    inline function check(id:FlxGamepadInputID):Bool
    	{
    		return gamepad.checkStatus(id, status);
    	}
    inline function checkRaw(id:Int):Bool
    	{
    		return gamepad.checkStatusRaw(id, status);
    	}
    function get_ALL():Bool
    	{
    		for (button in gamepad.buttons)
    		{
    			if (button != null && !checkRaw(button.ID))
    			{
    				return false;
    			}
    		}

    		return true;
    	}
    function get_ANY():Bool
    	{
    		for (button in gamepad.buttons)
    		{
    			if (button != null && checkRaw(button.ID))
    			{
    				return true;
    			}
    		}

    		return false;
    	}
    function get_NONE():Bool
    	{
    		for (button in gamepad.buttons)
    		{
    			if (button != null && checkRaw(button.ID))
    			{
    				return false;
    			}
    		}

    		return true;
    	}
    public function new(status:FlxInputState, gamepad:FlxGamepad)
    	{
    		this.status = status;
    		this.gamepad = gamepad;
    	}
}
