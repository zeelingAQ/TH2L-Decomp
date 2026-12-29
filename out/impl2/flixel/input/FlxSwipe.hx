package flixel.input;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSwipe {

    public function get_angle():Dynamic {
        throw new haxe.Exception("TODO flixel.input.FlxSwipe.get_angle");
    }
    inline function get_degrees():Float
    	{
    		return startPosition.degreesTo(endPosition);
    	}
    inline function get_distance():Float
    	{
    		return FlxMath.vectorLength(startPosition.x - endPosition.x, startPosition.y - endPosition.y);
    	}
    inline function get_duration():Float
    	{
    		return (_endTimeInTicks - _startTimeInTicks) / 1000;
    	}
    inline function get_radians():Float
    	{
    		return startPosition.radiansTo(endPosition);
    	}
    function new(ID:Int, StartPosition:FlxPoint, EndPosition:FlxPoint, StartTimeInTicks:Int)
    	{
    		this.ID = ID;
    		startPosition = StartPosition;
    		endPosition = EndPosition;
    		_startTimeInTicks = StartTimeInTicks;
    		_endTimeInTicks = FlxG.game.ticks;
    	}
    inline function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("ID", ID),
    			LabelValuePair.weak("start", startPosition),
    			LabelValuePair.weak("end", endPosition),
    			LabelValuePair.weak("distance", distance),
    			LabelValuePair.weak("degrees", degrees),
    			LabelValuePair.weak("duration", duration)
    		]);
    	}
}
