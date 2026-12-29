package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxVelocity {
    // ---- 字段（成员表实证，12 个）----
    public var moveTowardsObject:Dynamic;
    public var accelerateTowardsObject:Dynamic;
    public var moveTowardsMouse:Dynamic;
    public var moveTowardsTouch:Dynamic;
    public var accelerateTowardsMouse:Dynamic;
    public var accelerateTowardsTouch:Dynamic;
    public var moveTowardsPoint:Dynamic;
    public var accelerateTowardsPoint:Dynamic;
    public var velocityFromAngle:Dynamic;
    public var velocityFromFacing:Dynamic;
    public var computeVelocity:Dynamic;
    public var accelerateFromAngle:Dynamic;

    public static inline function accelerateFromAngle(source:FlxSprite, radians:Float, acceleration:Float, maxSpeed:Float, resetVelocity:Bool = true):Void
    	{
    		var sinA = Math.sin(radians);
    		var cosA = Math.cos(radians);

    		if (resetVelocity)
    			source.velocity.set(0, 0);

    		source.acceleration.set(cosA * acceleration, sinA * acceleration);
    		source.maxVelocity.set(Math.abs(cosA * maxSpeed), Math.abs(sinA * maxSpeed));
    	}
    public static function accelerateTowardsMouse(Source:FlxSprite, Acceleration:Float, MaxSpeed:Float):Void
    	{
    		var a:Float = FlxAngle.angleBetweenMouse(Source);

    		accelerateFromAngle(Source, a, Acceleration, MaxSpeed);
    	}
    public static function accelerateTowardsObject(Source:FlxSprite, Dest:FlxSprite, Acceleration:Float, MaxSpeed:Float):Void
    	{
    		var a:Float = FlxAngle.angleBetween(Source, Dest);
    		accelerateFromAngle(Source, a, Acceleration, MaxSpeed);
    	}
    public static function accelerateTowardsPoint(Source:FlxSprite, Target:FlxPoint, Acceleration:Float, MaxSpeed:Float):Void
    	{
    		var a:Float = FlxAngle.angleBetweenPoint(Source, Target);

    		accelerateFromAngle(Source, a, Acceleration, MaxSpeed);

    		Target.putWeak();
    	}
    public static function accelerateTowardsTouch(Source:FlxSprite, Touch:FlxTouch, Acceleration:Float, MaxSpeed:Float):Void
    	{
    		var a:Float = FlxAngle.angleBetweenTouch(Source, Touch);

    		accelerateFromAngle(Source, a, Acceleration, MaxSpeed);
    	}
    public static function computeVelocity(Velocity:Float, Acceleration:Float, Drag:Float, Max:Float, Elapsed:Float):Float
    	{
    		if (Acceleration != 0)
    		{
    			Velocity += Acceleration * Elapsed;
    		}
    		else if (Drag != 0)
    		{
    			var drag:Float = Drag * Elapsed;
    			if (Velocity - drag > 0)
    			{
    				Velocity -= drag;
    			}
    			else if (Velocity + drag < 0)
    			{
    				Velocity += drag;
    			}
    			else
    			{
    				Velocity = 0;
    			}
    		}
    		if ((Velocity != 0) && (Max != 0))
    		{
    			if (Velocity > Max)
    			{
    				Velocity = Max;
    			}
    			else if (Velocity < -Max)
    			{
    				Velocity = -Max;
    			}
    		}
    		return Velocity;
    	}
    public static function moveTowardsMouse(Source:FlxSprite, Speed:Float = 60, MaxTime:Int = 0):Void
    	{
    		var a:Float = FlxAngle.angleBetweenMouse(Source);

    		if (MaxTime > 0)
    		{
    			var d:Int = FlxMath.distanceToMouse(Source);

    			//	We know how many pixels we need to move, but how fast?
    			Speed = Std.int(d / (MaxTime / 1000));
    		}

    		Source.velocity.x = Math.cos(a) * Speed;
    		Source.velocity.y = Math.sin(a) * Speed;
    	}
    public static function moveTowardsObject(Source:FlxSprite, Dest:FlxSprite, Speed:Float = 60, MaxTime:Int = 0):Void
    	{
    		var a:Float = FlxAngle.angleBetween(Source, Dest);

    		if (MaxTime > 0)
    		{
    			var d:Int = FlxMath.distanceBetween(Source, Dest);

    			//	We know how many pixels we need to move, but how fast?
    			Speed = Std.int(d / (MaxTime / 1000));
    		}

    		Source.velocity.x = Math.cos(a) * Speed;
    		Source.velocity.y = Math.sin(a) * Speed;
    	}
    public static function moveTowardsPoint(Source:FlxSprite, Target:FlxPoint, Speed:Float = 60, MaxTime:Int = 0):Void
    	{
    		var a:Float = FlxAngle.angleBetweenPoint(Source, Target);

    		if (MaxTime > 0)
    		{
    			var d:Int = FlxMath.distanceToPoint(Source, Target);

    			//	We know how many pixels we need to move, but how fast?
    			Speed = Std.int(d / (MaxTime / 1000));
    		}

    		Source.velocity.x = Math.cos(a) * Speed;
    		Source.velocity.y = Math.sin(a) * Speed;

    		Target.putWeak();
    	}
    public static function moveTowardsTouch(Source:FlxSprite, Touch:FlxTouch, Speed:Float = 60, MaxTime:Int = 0):Void
    	{
    		var a:Float = FlxAngle.angleBetweenTouch(Source, Touch);

    		if (MaxTime > 0)
    		{
    			var d:Int = FlxMath.distanceToTouch(Source, Touch);

    			//	We know how many pixels we need to move, but how fast?
    			Speed = Std.int(d / (MaxTime / 1000));
    		}

    		Source.velocity.x = Math.cos(a) * Speed;
    		Source.velocity.y = Math.sin(a) * Speed;
    	}
    public static inline function velocityFromAngle(Angle:Float, Speed:Float):FlxPoint
    	{
    		var a:Float = FlxAngle.asRadians(Angle);

    		return FlxPoint.get(Math.cos(a) * Speed, Math.sin(a) * Speed);
    	}
    public static function velocityFromFacing(Parent:FlxSprite, Speed:Float):FlxPoint
    	{
    		return FlxPoint.get().setPolarDegrees(Speed, Parent.facing.degrees);
    	}
}
