package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMath {
    // ---- 字段（成员表实证，34 个）----
    public var roundDecimal:Dynamic;
    public var bound:Dynamic;
    public var lerp:Dynamic;
    public var inBounds:Dynamic;
    public var isOdd:Dynamic;
    public var isEven:Dynamic;
    public var numericComparison:Dynamic;
    public var pointInCoordinates:Dynamic;
    public var pointInFlxRect:Dynamic;
    public var mouseInFlxRect:Dynamic;
    public var pointInRectangle:Dynamic;
    public var maxAdd:Dynamic;
    public var wrap:Dynamic;
    public var remapToRange:Dynamic;
    public var dotProduct:Dynamic;
    public var vectorLength:Dynamic;
    public var distanceBetween:Dynamic;
    public var isDistanceWithin:Dynamic;
    public var distanceToPoint:Dynamic;
    public var isDistanceToPointWithin:Dynamic;
    public var distanceToMouse:Dynamic;
    public var isDistanceToMouseWithin:Dynamic;
    public var distanceToTouch:Dynamic;
    public var isDistanceToTouchWithin:Dynamic;
    public var getDecimals:Dynamic;
    public var equal:Dynamic;
    public var signOf:Dynamic;
    public var sameSign:Dynamic;
    public var fastSin:Dynamic;
    public var fastCos:Dynamic;
    public var sinh:Dynamic;
    public var maxInt:Dynamic;
    public var minInt:Dynamic;
    public var absInt:Dynamic;

    public static inline function absInt(n:Int):Int
    	{
    		return (n > 0) ? n : -n;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxMath.boot");
    }
    public static inline function bound(Value:Float, ?Min:Float, ?Max:Float):Float
    	{
    		var lowerBound:Float = (Min != null && Value < Min) ? Min : Value;
    		return (Max != null && lowerBound > Max) ? Max : lowerBound;
    	}
    public static inline function distanceBetween(SpriteA:FlxSprite, SpriteB:FlxSprite):Int
    	{
    		var dx:Float = (SpriteA.x + SpriteA.origin.x) - (SpriteB.x + SpriteB.origin.x);
    		var dy:Float = (SpriteA.y + SpriteA.origin.y) - (SpriteB.y + SpriteB.origin.y);
    		return Std.int(FlxMath.vectorLength(dx, dy));
    	}
    public static inline function distanceToMouse(Sprite:FlxSprite):Int
    	{
    		var dx:Float = (Sprite.x + Sprite.origin.x) - FlxG.mouse.viewX;
    		var dy:Float = (Sprite.y + Sprite.origin.y) - FlxG.mouse.viewY;
    		return Std.int(FlxMath.vectorLength(dx, dy));
    	}
    public static inline function distanceToPoint(Sprite:FlxSprite, Target:FlxPoint):Int
    	{
    		var dx:Float = (Sprite.x + Sprite.origin.x) - Target.x;
    		var dy:Float = (Sprite.y + Sprite.origin.y) - Target.y;
    		Target.putWeak();
    		return Std.int(FlxMath.vectorLength(dx, dy));
    	}
    public static inline function distanceToTouch(Sprite:FlxSprite, Touch:FlxTouch):Int
    	{
    		var dx:Float = (Sprite.x + Sprite.origin.x) - Touch.viewX;
    		var dy:Float = (Sprite.y + Sprite.origin.y) - Touch.viewY;
    		return Std.int(FlxMath.vectorLength(dx, dy));
    	}
    public static inline function dotProduct(ax:Float, ay:Float, bx:Float, by:Float):Float
    	{
    		return ax * bx + ay * by;
    	}
    public static inline function equal(aValueA:Float, aValueB:Float, aDiff:Float = EPSILON):Bool
    	{
    		return Math.abs(aValueA - aValueB) <= aDiff;
    	}
    public static inline function fastCos(n:Float):Float
    	{
    		return fastSin(n + 1.570796327); // sin and cos are the same, offset by pi/2
    	}
    public static inline function fastSin(n:Float):Float
    	{
    		n *= 0.3183098862; // divide by pi to normalize

    		// bound between -1 and 1
    		if (n > 1)
    		{
    			n -= (Math.ceil(n) >> 1) << 1;
    		}
    		else if (n < -1)
    		{
    			n += (Math.ceil(-n) >> 1) << 1;
    		}

    		// this approx only works for -pi <= rads <= pi, but it's quite accurate in this region
    		if (n > 0)
    		{
    			return n * (3.1 + n * (0.5 + n * (-7.2 + n * 3.6)));
    		}
    		else
    		{
    			return n * (3.1 - n * (0.5 + n * (7.2 + n * 3.6)));
    		}
    	}
    public static function getDecimals(n:Float):Int
    	{
    		var helperArray:Array<String> = Std.string(n).split(".");
    		var decimals:Int = 0;

    		if (helperArray.length > 1)
    		{
    			decimals = helperArray[1].length;
    		}

    		return decimals;
    	}
    public static inline function inBounds(Value:Float, Min:Null<Float>, Max:Null<Float>):Bool
    	{
    		return (Min == null || Value >= Min) && (Max == null || Value <= Max);
    	}
    public static inline function isDistanceToMouseWithin(Sprite:FlxSprite, Distance:Float, IncludeEqual:Bool = false):Bool
    	{
    		var dx:Float = (Sprite.x + Sprite.origin.x) - FlxG.mouse.viewX;
    		var dy:Float = (Sprite.y + Sprite.origin.y) - FlxG.mouse.viewY;

    		if (IncludeEqual)
    			return dx * dx + dy * dy <= Distance * Distance;
    		else
    			return dx * dx + dy * dy < Distance * Distance;
    	}
    public static inline function isDistanceToPointWithin(Sprite:FlxSprite, Target:FlxPoint, Distance:Float, IncludeEqual:Bool = false):Bool
    	{
    		var dx:Float = (Sprite.x + Sprite.origin.x) - (Target.x);
    		var dy:Float = (Sprite.y + Sprite.origin.y) - (Target.y);

    		Target.putWeak();

    		if (IncludeEqual)
    			return dx * dx + dy * dy <= Distance * Distance;
    		else
    			return dx * dx + dy * dy < Distance * Distance;
    	}
    public static inline function isDistanceToTouchWithin(Sprite:FlxSprite, Touch:FlxTouch, Distance:Float, IncludeEqual:Bool = false):Bool
    	{
    		var dx:Float = (Sprite.x + Sprite.origin.x) - Touch.viewX;
    		var dy:Float = (Sprite.y + Sprite.origin.y) - Touch.viewY;

    		if (IncludeEqual)
    			return dx * dx + dy * dy <= Distance * Distance;
    		else
    			return dx * dx + dy * dy < Distance * Distance;
    	}
    public static inline function isDistanceWithin(SpriteA:FlxSprite, SpriteB:FlxSprite, Distance:Float, IncludeEqual:Bool = false):Bool
    	{
    		var dx:Float = (SpriteA.x + SpriteA.origin.x) - (SpriteB.x + SpriteB.origin.x);
    		var dy:Float = (SpriteA.y + SpriteA.origin.y) - (SpriteB.y + SpriteB.origin.y);

    		if (IncludeEqual)
    			return dx * dx + dy * dy <= Distance * Distance;
    		else
    			return dx * dx + dy * dy < Distance * Distance;
    	}
    public static inline function isEven(n:Float):Bool
    	{
    		return (Std.int(n) & 1) == 0;
    	}
    public static inline function isOdd(n:Float):Bool
    	{
    		return (Std.int(n) & 1) != 0;
    	}
    public static inline function lerp(a:Float, b:Float, ratio:Float):Float
    	{
    		return a + ratio * (b - a);
    	}
    public static function maxAdd(value:Int, amount:Int, max:Int, min:Int = 0):Int
    	{
    		value += amount;

    		if (value > max)
    		{
    			value = max;
    		}
    		else if (value <= min)
    		{
    			value = min;
    		}

    		return value;
    	}
    public static inline function maxInt(a:Int, b:Int):Int
    	{
    		return (a > b) ? a : b;
    	}
    public static inline function minInt(a:Int, b:Int):Int
    	{
    		return (a > b) ? b : a;
    	}
    public static function mouseInFlxRect(useWorldCoords:Bool, rect:FlxRect):Bool
    	{
    		if (rect == null)
    		{
    			return true;
    		}

    		if (useWorldCoords)
    		{
    			return pointInFlxRect(Math.floor(FlxG.mouse.x), Math.floor(FlxG.mouse.y), rect);
    		}
    		else
    		{
    			return pointInFlxRect(FlxG.mouse.viewX, FlxG.mouse.viewY, rect);
    		}
    	}
    public static function numericComparison(a:Float, b:Float):Int
    	{
    		if (b > a)
    		{
    			return -1;
    		}
    		else if (a > b)
    		{
    			return 1;
    		}
    		return 0;
    	}
    public static function pointInCoordinates(pointX:Float, pointY:Float, rectX:Float, rectY:Float, rectWidth:Float, rectHeight:Float):Bool
    	{
    		if (pointX >= rectX && pointX <= (rectX + rectWidth))
    		{
    			if (pointY >= rectY && pointY <= (rectY + rectHeight))
    			{
    				return true;
    			}
    		}
    		return false;
    	}
    public static function pointInFlxRect(pointX:Float, pointY:Float, rect:FlxRect):Bool
    	{
    		return rect.containsXY(pointX, pointY);
    	}
    public static function pointInRectangle(pointX:Float, pointY:Float, rect:Rectangle):Bool
    	{
    		return pointX >= rect.x && pointX <= rect.right && pointY >= rect.y && pointY <= rect.bottom;
    	}
    public static function remapToRange(value:Float, start1:Float, stop1:Float, start2:Float, stop2:Float):Float
    	{
    		return start2 + (value - start1) * ((stop2 - start2) / (stop1 - start1));
    	}
    public static function roundDecimal(Value:Float, Precision:Int):Float
    	{
    		var mult:Float = 1;
    		for (i in 0...Precision)
    		{
    			mult *= 10;
    		}
    		return Math.fround(Value * mult) / mult;
    	}
    public static inline function sameSign(a:Float, b:Float):Bool
    	{
    		return signOf(a) == signOf(b);
    	}
    public static inline function signOf(n:Float):Int
    	{
    		return (n < 0) ? -1 : 1;
    	}
    public static inline function sinh(n:Float):Float
    	{
    		return (Math.exp(n) - Math.exp(-n)) / 2;
    	}
    public static inline function vectorLength(dx:Float, dy:Float):Float
    	{
    		return Math.sqrt(dx * dx + dy * dy);
    	}
    public static function wrap(value:Int, min:Int, max:Int):Int
    	{
    		var range:Int = max - min + 1;

    		if (value < min)
    			value += range * Std.int((min - value) / range + 1);

    		return min + (value - min) % range;
    	}
}
