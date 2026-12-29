package flixel.input.touch;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTouch {
    // ---- 字段（成员表实证，9 个）----
    public var destroy:Dynamic;
    public var recycle:Dynamic;
    public var update:Dynamic;
    public var setXY:Dynamic;
    public var get_touchPointID:Dynamic;
    public var get_justReleased:Dynamic;
    public var get_released:Dynamic;
    public var get_pressed:Dynamic;
    public var get_justPressed:Dynamic;

    public function destroy():Void
    	{
    		input = null;
    		justPressedPosition = FlxDestroyUtil.put(justPressedPosition);
    		flashPoint = null;
    	}
    inline function get_justPressed():Bool
    	{
    		return input.justPressed;
    	}
    inline function get_justReleased():Bool
    	{
    		return input.justReleased;
    	}
    inline function get_pressed():Bool
    	{
    		return input.pressed;
    	}
    inline function get_released():Bool
    	{
    		return input.released;
    	}
    inline function get_touchPointID():Int
    	{
    		return input.ID;
    	}
    function new(x:Int = 0, y:Int = 0, pointID:Int = 0, pressure:Float = 0)
    	{
    		super();

    		input = new FlxInput(pointID);
    		setXY(x, y);
    		this.pressure = pressure;
    	}
    public function recycle(x:Int, y:Int, pointID:Int, pressure:Float):Void
    	{
    		setXY(x, y);
    		input.ID = pointID;
    		input.reset();
    		this.pressure = pressure;
    	}
    function setXY(X:Int, Y:Int):Void
    	{
    		flashPoint.setTo(X, Y);
    		flashPoint = FlxG.game.globalToLocal(flashPoint);

    		setRawPositionUnsafe(flashPoint.x, flashPoint.y);
    	}
    function update():Void
    	{
    		input.update();

    		if (justPressed)
    		{
    			justPressedPosition.set(viewX, viewY);
    			justPressedTimeInTicks = FlxG.game.ticks;
    		}
    		#if FLX_POINTER_INPUT
    		else if (justReleased)
    		{
    			FlxG.swipes.push(new FlxSwipe(touchPointID, justPressedPosition.copyTo(), getViewPosition(), justPressedTimeInTicks));
    		}
    		#end
    	}
}
