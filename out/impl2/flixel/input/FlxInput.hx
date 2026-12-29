package flixel.input;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxInput {
    // ---- 字段（成员表实证，9 个）----
    public var press:Dynamic;
    public var release:Dynamic;
    public var update:Dynamic;
    public var reset:Dynamic;
    public var hasState:Dynamic;
    public var get_justReleased:Dynamic;
    public var get_released:Dynamic;
    public var get_pressed:Dynamic;
    public var get_justPressed:Dynamic;

    inline function get_justPressed():Bool
    	{
    		return current == JUST_PRESSED;
    	}
    inline function get_justReleased():Bool
    	{
    		return current == JUST_RELEASED;
    	}
    inline function get_pressed():Bool
    	{
    		return current == PRESSED || justPressed;
    	}
    inline function get_released():Bool
    	{
    		return current == RELEASED || justReleased;
    	}
    public function hasState(state:FlxInputState):Bool
    	{
    		return switch (state)
    		{
    			case JUST_RELEASED: justReleased;
    			case RELEASED: released;
    			case PRESSED: pressed;
    			case JUST_PRESSED: justPressed;
    		}
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.input.FlxInput.new");
    }
    public function press():Void
    	{
    		last = current;
    		current = pressed ? PRESSED : JUST_PRESSED;
    	}
    public function release():Void
    	{
    		last = current;
    		current = pressed ? JUST_RELEASED : RELEASED;
    	}
    public function reset():Void
    	{
    		current = RELEASED;
    		last = RELEASED;
    	}
    public function update():Void
    	{
    		if (last == JUST_RELEASED && current == JUST_RELEASED)
    		{
    			current = RELEASED;
    		}
    		else if (last == JUST_PRESSED && current == JUST_PRESSED)
    		{
    			current = PRESSED;
    		}

    		last = current;
    	}
}
