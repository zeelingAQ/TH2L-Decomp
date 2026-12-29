package flixel.tweens;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxEase {
    // ---- 字段（成员表实证，37 个）----
    public var linear:Dynamic;
    public var quadIn:Dynamic;
    public var quadOut:Dynamic;
    public var quadInOut:Dynamic;
    public var cubeIn:Dynamic;
    public var cubeOut:Dynamic;
    public var cubeInOut:Dynamic;
    public var quartIn:Dynamic;
    public var quartOut:Dynamic;
    public var quartInOut:Dynamic;
    public var quintIn:Dynamic;
    public var quintOut:Dynamic;
    public var quintInOut:Dynamic;
    public var smoothStepIn:Dynamic;
    public var smoothStepOut:Dynamic;
    public var smoothStepInOut:Dynamic;
    public var smootherStepIn:Dynamic;
    public var smootherStepOut:Dynamic;
    public var smootherStepInOut:Dynamic;
    public var sineIn:Dynamic;
    public var sineOut:Dynamic;
    public var sineInOut:Dynamic;
    public var bounceIn:Dynamic;
    public var bounceOut:Dynamic;
    public var bounceInOut:Dynamic;
    public var circIn:Dynamic;
    public var circOut:Dynamic;
    public var circInOut:Dynamic;
    public var expoIn:Dynamic;
    public var expoOut:Dynamic;
    public var expoInOut:Dynamic;
    public var backIn:Dynamic;
    public var backOut:Dynamic;
    public var backInOut:Dynamic;
    public var elasticIn:Dynamic;
    public var elasticOut:Dynamic;
    public var elasticInOut:Dynamic;

    public static inline function backIn(t:Float):Float
    	{
    		return t * t * (2.70158 * t - 1.70158);
    	}
    public static function backInOut(t:Float):Float
    	{
    		t *= 2;
    		if (t < 1)
    			return t * t * (2.70158 * t - 1.70158) / 2;
    		t--;
    		return (1 - (--t) * (t) * (-2.70158 * t - 1.70158)) / 2 + .5;
    	}
    public static inline function backOut(t:Float):Float
    	{
    		return 1 - (--t) * (t) * (-2.70158 * t - 1.70158);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.FlxEase.boot");
    }
    public static function bounceIn(t:Float):Float
    	{
    		return 1 - bounceOut(1 - t);
    	}
    public static function bounceInOut(t:Float):Float
    	{
    		return t < 0.5
    			? (1 - bounceOut(1 - 2 * t)) / 2
    			: (1 + bounceOut(2 * t - 1)) / 2;
    	}
    public static function bounceOut(t:Float):Float
    	{
    		if (t < B1)
    			return 7.5625 * t * t;
    		if (t < B2)
    			return 7.5625 * (t - B3) * (t - B3) + .75;
    		if (t < B4)
    			return 7.5625 * (t - B5) * (t - B5) + .9375;
    		return 7.5625 * (t - B6) * (t - B6) + .984375;
    	}
    public static inline function circIn(t:Float):Float
    	{
    		return -(Math.sqrt(1 - t * t) - 1);
    	}
    public static function circInOut(t:Float):Float
    	{
    		return t <= .5 ? (Math.sqrt(1 - t * t * 4) - 1) / -2 : (Math.sqrt(1 - (t * 2 - 2) * (t * 2 - 2)) + 1) / 2;
    	}
    public static inline function circOut(t:Float):Float
    	{
    		return Math.sqrt(1 - (t - 1) * (t - 1));
    	}
    public static inline function cubeIn(t:Float):Float
    	{
    		return t * t * t;
    	}
    public static inline function cubeInOut(t:Float):Float
    	{
    		return t <= .5 ? t * t * t * 4 : 1 + (--t) * t * t * 4;
    	}
    public static inline function cubeOut(t:Float):Float
    	{
    		return 1 + (--t) * t * t;
    	}
    public static inline function elasticIn(t:Float):Float
    	{
    		return -(ELASTIC_AMPLITUDE * Math.pow(2,
    			10 * (t -= 1)) * Math.sin((t - (ELASTIC_PERIOD / (2 * Math.PI) * Math.asin(1 / ELASTIC_AMPLITUDE))) * (2 * Math.PI) / ELASTIC_PERIOD));
    	}
    public static function elasticInOut(t:Float):Float
    	{
    		if (t < 0.5)
    		{
    			return -0.5 * (Math.pow(2, 10 * (t -= 0.5)) * Math.sin((t - (ELASTIC_PERIOD / 4)) * (2 * Math.PI) / ELASTIC_PERIOD));
    		}
    		return Math.pow(2, -10 * (t -= 0.5)) * Math.sin((t - (ELASTIC_PERIOD / 4)) * (2 * Math.PI) / ELASTIC_PERIOD) * 0.5 + 1;
    	}
    public static inline function elasticOut(t:Float):Float
    	{
    		return (ELASTIC_AMPLITUDE * Math.pow(2,
    			-10 * t) * Math.sin((t - (ELASTIC_PERIOD / (2 * Math.PI) * Math.asin(1 / ELASTIC_AMPLITUDE))) * (2 * Math.PI) / ELASTIC_PERIOD)
    			+ 1);
    	}
    public static inline function expoIn(t:Float):Float
    	{
    		return Math.pow(2, 10 * (t - 1));
    	}
    public static function expoInOut(t:Float):Float
    	{
    		return t < .5 ? Math.pow(2, 10 * (t * 2 - 1)) / 2 : (-Math.pow(2, -10 * (t * 2 - 1)) + 2) / 2;
    	}
    public static inline function expoOut(t:Float):Float
    	{
    		return -Math.pow(2, -10 * t) + 1;
    	}
    public static inline function linear(t:Float):Float
    	{
    		return t;
    	}
    public static inline function quadIn(t:Float):Float
    	{
    		return t * t;
    	}
    public static inline function quadInOut(t:Float):Float
    	{
    		return t <= .5 ? t * t * 2 : 1 - (--t) * t * 2;
    	}
    public static inline function quadOut(t:Float):Float
    	{
    		return -t * (t - 2);
    	}
    public static inline function quartIn(t:Float):Float
    	{
    		return t * t * t * t;
    	}
    public static inline function quartInOut(t:Float):Float
    	{
    		return t <= .5 ? t * t * t * t * 8 : (1 - (t = t * 2 - 2) * t * t * t) / 2 + .5;
    	}
    public static inline function quartOut(t:Float):Float
    	{
    		return 1 - (t -= 1) * t * t * t;
    	}
    public static inline function quintIn(t:Float):Float
    	{
    		return t * t * t * t * t;
    	}
    public static inline function quintInOut(t:Float):Float
    	{
    		return ((t *= 2) < 1) ? (t * t * t * t * t) / 2 : ((t -= 2) * t * t * t * t + 2) / 2;
    	}
    public static inline function quintOut(t:Float):Float
    	{
    		return (t = t - 1) * t * t * t * t + 1;
    	}
    public static inline function sineIn(t:Float):Float
    	{
    		return -Math.cos(PI2 * t) + 1;
    	}
    public static inline function sineInOut(t:Float):Float
    	{
    		return -Math.cos(Math.PI * t) / 2 + .5;
    	}
    public static inline function sineOut(t:Float):Float
    	{
    		return Math.sin(PI2 * t);
    	}
    public static inline function smoothStepIn(t:Float):Float
    	{
    		return 2 * smoothStepInOut(t / 2);
    	}
    public static inline function smoothStepInOut(t:Float):Float
    	{
    		return t * t * (t * -2 + 3);
    	}
    public static inline function smoothStepOut(t:Float):Float
    	{
    		return 2 * smoothStepInOut(t / 2 + 0.5) - 1;
    	}
    public static inline function smootherStepIn(t:Float):Float
    	{
    		return 2 * smootherStepInOut(t / 2);
    	}
    public static inline function smootherStepInOut(t:Float):Float
    	{
    		return t * t * t * (t * (t * 6 - 15) + 10);
    	}
    public static inline function smootherStepOut(t:Float):Float
    	{
    		return 2 * smootherStepInOut(t / 2 + 0.5) - 1;
    	}
}
