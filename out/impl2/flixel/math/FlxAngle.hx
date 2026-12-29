package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAngle {
    // ---- 字段（成员表实证，23 个）----
    public var radiansFromOrigin:Dynamic;
    public var degreesFromOrigin:Dynamic;
    public var angleFromOrigin:Dynamic;
    public var wrapAngle:Dynamic;
    public var asDegrees:Dynamic;
    public var asRadians:Dynamic;
    public var angleBetween:Dynamic;
    public var degreesBetween:Dynamic;
    public var radiansBetween:Dynamic;
    public var angleBetweenPoint:Dynamic;
    public var degreesBetweenPoint:Dynamic;
    public var radiansBetweenPoint:Dynamic;
    public var angleBetweenMouse:Dynamic;
    public var degreesBetweenMouse:Dynamic;
    public var radiansBetweenMouse:Dynamic;
    public var angleBetweenTouch:Dynamic;
    public var degreesBetweenTouch:Dynamic;
    public var radiansBetweenTouch:Dynamic;
    public var angleFromFacing:Dynamic;
    public var getCartesianCoords:Dynamic;
    public var getPolarCoords:Dynamic;
    public var get_TO_DEG:Dynamic;
    public var get_TO_RAD:Dynamic;

    public static function angleBetween(SpriteA:FlxSprite, SpriteB:FlxSprite, AsDegrees:Bool = false):Float
    	{
    		var dx:Float = (SpriteB.x + SpriteB.origin.x) - (SpriteA.x + SpriteA.origin.x);
    		var dy:Float = (SpriteB.y + SpriteB.origin.y) - (SpriteA.y + SpriteA.origin.y);

    		return angleFromOrigin(dx, dy, AsDegrees);
    	}
    public static function angleBetweenMouse(Object:FlxObject, AsDegrees:Bool = false):Float
    	{
    		if (Object == null)
    			return 0;

    		var p:FlxPoint = Object.getScreenPosition();

    		var dx:Float = FlxG.mouse.viewX - p.x;
    		var dy:Float = FlxG.mouse.viewY - p.y;

    		p.put();

    		return angleFromOrigin(dx, dy, AsDegrees);
    	}
    public static function angleBetweenPoint(Sprite:FlxSprite, Target:FlxPoint, AsDegrees:Bool = false):Float
    	{
    		var dx:Float = (Target.x) - (Sprite.x + Sprite.origin.x);
    		var dy:Float = (Target.y) - (Sprite.y + Sprite.origin.y);

    		Target.putWeak();

    		return angleFromOrigin(dx, dy, AsDegrees);
    	}
    public static function angleBetweenTouch(Object:FlxObject, Touch:FlxTouch, AsDegrees:Bool = false):Float
    	{
    		// In order to get the angle between the object and mouse, we need the objects screen coordinates (rather than world coordinates)
    		var p:FlxPoint = Object.getScreenPosition();

    		var dx:Float = Touch.viewX - p.x;
    		var dy:Float = Touch.viewY - p.y;

    		p.put();

    		return angleFromOrigin(dx, dy, AsDegrees);
    	}
    public function angleFromFacing():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxAngle.angleFromFacing");
    }
    public static inline function angleFromOrigin(x:Float, y:Float, asDegrees:Bool = false)
    	{
    		return if (asDegrees)
    				Math.atan2(y, x) * TO_DEG;
    			else
    				Math.atan2(y, x);
    	}
    public static inline function asDegrees(radians:Float):Float
    	{
    		return radians * TO_DEG;
    	}
    public static inline function asRadians(degrees:Float):Float
    	{
    		return degrees * TO_RAD;
    	}
    public static inline function degreesBetween(SpriteA:FlxSprite, SpriteB:FlxSprite):Float
    	{
    		return angleBetween(SpriteA, SpriteB, true);
    	}
    public static inline function degreesBetweenMouse(Object:FlxObject):Float
    	{
    		return angleBetweenMouse(Object, true);
    	}
    public static inline function degreesBetweenPoint(Sprite:FlxSprite, Target:FlxPoint):Float
    	{
    		return angleBetweenPoint(Sprite, Target, true);
    	}
    public static inline function degreesBetweenTouch(Object:FlxObject, Touch:FlxTouch):Float
    	{
    		return angleBetweenTouch(Object, Touch, true);
    	}
    public static inline function degreesFromOrigin(x:Float, y:Float)
    	{
    		return angleFromOrigin(x, y, true);
    	}
    public function getCartesianCoords():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxAngle.getCartesianCoords");
    }
    public function getPolarCoords():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxAngle.getPolarCoords");
    }
    static inline function get_TO_DEG():Float
    	{
    		return 180 / Math.PI;
    	}
    static inline function get_TO_RAD():Float
    	{
    		return Math.PI / 180;
    	}
    public static inline function radiansBetween(SpriteA:FlxSprite, SpriteB:FlxSprite):Float
    	{
    		return angleBetween(SpriteA, SpriteB, false);
    	}
    public static inline function radiansBetweenMouse(Object:FlxObject):Float
    	{
    		return angleBetweenMouse(Object, false);
    	}
    public static inline function radiansBetweenPoint(Sprite:FlxSprite, Target:FlxPoint):Float
    	{
    		return angleBetweenPoint(Sprite, Target, false);
    	}
    public static inline function radiansBetweenTouch(Object:FlxObject, Touch:FlxTouch):Float
    	{
    		return angleBetweenTouch(Object, Touch, false);
    	}
    public static inline function radiansFromOrigin(x:Float, y:Float)
    	{
    		return angleFromOrigin(x, y, false);
    	}
    public static function wrapAngle(angle:Float):Float
    	{
    		if (angle > 180)
    		{
    			angle = wrapAngle(angle - 360);
    		}
    		else if (angle < -180)
    		{
    			angle = wrapAngle(angle + 360);
    		}

    		return angle;
    	}
}
