package flixel.input.mouse;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMouseButton {
    // ---- 字段（成员表实证，4 个）----
    public var update:Dynamic;
    public var destroy:Dynamic;
    public var onDown:Dynamic;
    public var onUp:Dynamic;

    public inline function destroy():Void
    	{
    		justPressedPosition = FlxDestroyUtil.put(justPressedPosition);
    	}
    public static function getByID(id:FlxMouseButtonID):FlxMouseButton
    	{
    		return switch (id)
    		{
    			case LEFT: FlxG.mouse._leftButton;
    			#if FLX_MOUSE_ADVANCED
    			case MIDDLE: FlxG.mouse._middleButton;
    			case RIGHT: FlxG.mouse._rightButton;
    			#else
    			case _: return null;
    			#end
    		}
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.input.mouse.FlxMouseButton.new");
    }
    public function onDown(_):Void
    	{
    		// Check for replay cancel keys
    		#if FLX_RECORD
    		if (FlxG.game.replaying && FlxG.vcr.cancelKeys != null)
    		{
    			for (key in FlxG.vcr.cancelKeys)
    			{
    				if (key == "MOUSE" || key == "ANY")
    				{
    					FlxG.vcr.cancelReplay();
    					break;
    				}
    			}
    		}
    		#end

    		if (FlxG.mouse.enabled)
    			press();
    	}
    public function onUp(?_):Void
    	{
    		if (FlxG.mouse.enabled)
    			release();
    	}
    override public function update():Void
    	{
    		super.update();

    		if (justPressed)
    		{
    			justPressedPosition.set(FlxG.mouse.viewX, FlxG.mouse.viewY);
    			justPressedTimeInTicks = FlxG.game.ticks;
    		}
    		#if FLX_POINTER_INPUT
    		else if (justReleased)
    		{
    			FlxG.swipes.push(new FlxSwipe(ID, justPressedPosition.copyTo(), FlxG.mouse.getViewPosition(), justPressedTimeInTicks));
    		}
    		#end
    	}
}
