package flixel.math;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxRandom {
    // ---- 字段（成员表实证，21 个）----
    public var getObject_Array_String:Dynamic;
    public var getObject_flixel_group_FlxTypedGroup_T:Dynamic;
    public var getObject_flixel_sound_FlxSound:Dynamic;
    public var initialSeed:Dynamic;
    public var resetInitialSeed:Dynamic;
    public var int:Dynamic;
    public var float:Dynamic;
    public var floatNormal:Dynamic;
    public var bool:Dynamic;
    public var sign:Dynamic;
    public var weightedPick:Dynamic;
    public var color:Dynamic;
    public var generate:Dynamic;
    public var set_initialSeed:Dynamic;
    public var get_currentSeed:Dynamic;
    public var set_currentSeed:Dynamic;
    public var bool:Dynamic;
    public var float:Dynamic;
    public var int:Dynamic;
    public var int:Dynamic;
    public var bool:Dynamic;

    public inline function bool(Chance:Float = 50):Bool
    	{
    		return float(0, 100) < Chance;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxRandom.boot");
    }
    public function color(?Min:FlxColor, ?Max:FlxColor, ?Alpha:Int, GreyScale:Bool = false):FlxColor
    	{
    		var red:Int;
    		var green:Int;
    		var blue:Int;
    		var alpha:Int;

    		if (Min == null && Max == null)
    		{
    			red = int(0, 255);
    			green = int(0, 255);
    			blue = int(0, 255);
    			alpha = Alpha == null ? int(0, 255) : Alpha;
    		}
    		else if (Max == null)
    		{
    			red = int(Min.red, 255);
    			green = GreyScale ? red : int(Min.green, 255);
    			blue = GreyScale ? red : int(Min.blue, 255);
    			alpha = Alpha == null ? int(Min.alpha, 255) : Alpha;
    		}
    		else if (Min == null)
    		{
    			red = int(0, Max.red);
    			green = GreyScale ? red : int(0, Max.green);
    			blue = GreyScale ? red : int(0, Max.blue);
    			alpha = Alpha == null ? int(0, Max.alpha) : Alpha;
    		}
    		else
    		{
    			red = int(Min.red, Max.red);
    			green = GreyScale ? red : int(Min.green, Max.green);
    			blue = GreyScale ? red : int(Min.blue, Max.blue);
    			alpha = Alpha == null ? int(Min.alpha, Max.alpha) : Alpha;
    		}

    		return FlxColor.fromRGB(red, green, blue, alpha);
    	}
    public function float(Min:Float = 0, Max:Float = 1, ?Excludes:Array<Float>):Float
    	{
    		var result:Float = 0;

    		if (Min == 0 && Max == 1 && Excludes == null)
    		{
    			return generate() / MODULUS;
    		}
    		else if (Min == Max)
    		{
    			result = Min;
    		}
    		else
    		{
    			// Swap values if reversed.
    			if (Min > Max)
    			{
    				Min = Min + Max;
    				Max = Min - Max;
    				Min = Min - Max;
    			}

    			if (Excludes == null)
    			{
    				result = Min + (generate() / MODULUS) * (Max - Min);
    			}
    			else
    			{
    				do
    				{
    					result = Min + (generate() / MODULUS) * (Max - Min);
    				}
    				while (Excludes.indexOf(result) >= 0);
    			}
    		}

    		return result;
    	}
    public function floatNormal(Mean:Float = 0, StdDev:Float = 1):Float
    	{
    		if (_hasFloatNormalSpare)
    		{
    			_hasFloatNormalSpare = false;
    			var scale:Float = StdDev * _floatNormalRho;
    			return Mean + scale * _floatNormalRand2;
    		}

    		_hasFloatNormalSpare = true;

    		var theta:Float = _twoPI * (generate() / MODULUS);
    		_floatNormalRho = Math.sqrt(-2 * Math.log(1 - (generate() / MODULUS)));
    		var scale:Float = StdDev * _floatNormalRho;

    		_floatNormalRand1 = Math.cos(theta);
    		_floatNormalRand2 = Math.sin(theta);

    		return Mean + scale * _floatNormalRand1;
    	}
    inline function generate():Float
    	{
    		return internalSeed = (internalSeed * MULTIPLIER) % MODULUS;
    	}
    public function getObject_Array_String():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxRandom.getObject_Array_String");
    }
    public function getObject_flixel_group_FlxTypedGroup_T():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxRandom.getObject_flixel_group_FlxTypedGroup_T");
    }
    public function getObject_flixel_sound_FlxSound():Dynamic {
        throw new haxe.Exception("TODO flixel.math.FlxRandom.getObject_flixel_sound_FlxSound");
    }
    inline function get_currentSeed():Int
    	{
    		return Std.int(internalSeed);
    	}
    public function int(Min:Int = 0, Max:Int = FlxMath.MAX_VALUE_INT, ?Excludes:Array<Int>):Int
    	{
    		if (Min == 0 && Max == FlxMath.MAX_VALUE_INT && Excludes == null)
    		{
    			return Std.int(generate());
    		}
    		else if (Min == Max)
    		{
    			return Min;
    		}
    		else
    		{
    			// Swap values if reversed
    			if (Min > Max)
    			{
    				Min = Min + Max;
    				Max = Min - Max;
    				Min = Min - Max;
    			}

    			if (Excludes == null)
    			{
    				return Math.floor(Min + generate() / MODULUS * (Max - Min + 1));
    			}
    			else
    			{
    				var result:Int = 0;

    				do
    				{
    					result = Math.floor(Min + generate() / MODULUS * (Max - Min + 1));
    				}
    				while (Excludes.indexOf(result) >= 0);

    				return result;
    			}
    		}
    	}
    public function new(?InitialSeed:Int)
    	{
    		if (InitialSeed != null)
    		{
    			initialSeed = InitialSeed;
    		}
    		else
    		{
    			resetInitialSeed();
    		}
    	}
    static inline function rangeBound(Value:Int):Int
    	{
    		return Std.int(FlxMath.bound(Value, 1, MODULUS - 1));
    	}
    public inline function resetInitialSeed():Int
    	{
    		return initialSeed = rangeBound(Std.int(Math.random() * FlxMath.MAX_VALUE_INT));
    	}
    inline function set_currentSeed(NewSeed:Int):Int
    	{
    		return Std.int(internalSeed = rangeBound(NewSeed));
    	}
    inline function set_initialSeed(NewSeed:Int):Int
    	{
    		return initialSeed = currentSeed = rangeBound(NewSeed);
    	}
    public inline function sign(Chance:Float = 50):Int
    	{
    		return bool(Chance) ? 1 : -1;
    	}
    public function weightedPick(WeightsArray:Array<Float>):Int
    	{
    		var totalWeight:Float = 0;
    		var pick:Int = 0;

    		for (i in WeightsArray)
    		{
    			totalWeight += i;
    		}

    		totalWeight = float(0, totalWeight);

    		for (i in 0...WeightsArray.length)
    		{
    			if (totalWeight < WeightsArray[i])
    			{
    				pick = i;
    				break;
    			}

    			totalWeight -= WeightsArray[i];
    		}

    		return pick;
    	}
}
