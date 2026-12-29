package flixel.tweens.misc;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class VarTween {
    // ---- 字段（成员表实证，10 个）----
    public var tween:Dynamic;
    public var update:Dynamic;
    public var initializeVars:Dynamic;
    public var setStartValues:Dynamic;
    public var destroy:Dynamic;
    public var isTweenOf:Dynamic;
    public var tween:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var isTweenOf:Dynamic;

    override public function destroy():Void
    	{
    		super.destroy();
    		_object = null;
    		_properties = null;
    		_propertyInfos = null;
    	}
    function initializeVars():Void
    	{
    		var fieldPaths:Array<String>;
    		if (Reflect.isObject(_properties))
    			fieldPaths = Reflect.fields(_properties);
    		else
    			throw "Unsupported properties container - use an object containing key/value pairs.";

    		for (fieldPath in fieldPaths)
    		{
    			var target = _object;
    			var path = fieldPath.split(".");
    			var field = path.pop();
    			for (component in path)
    			{
    				target = Reflect.getProperty(target, component);
    				if (!Reflect.isObject(target))
    					throw 'The object does not have the property "$component" in "$fieldPath"';
    			}

    			_propertyInfos.push({
    				object: target,
    				field: field,
    				startValue: Math.NaN, // gets set after delay
    				range: Reflect.getProperty(_properties, fieldPath)
    			});
    		}
    	}
    override function isTweenOf(object:Dynamic, ?field:String):Bool
    	{
    		if (object == _object && field == null)
    			return true;

    		for (property in _propertyInfos)
    		{
    			if (object == property.object && (field == property.field || field == null))
    				return true;
    		}

    		return false;
    	}
    function new(options:TweenOptions, ?manager:FlxTweenManager)
    	{
    		super(options, manager);
    	}
    function setStartValues()
    	{
    		for (info in _propertyInfos)
    		{
    			if (Reflect.getProperty(info.object, info.field) == null)
    				throw 'The object does not have the property "${info.field}"';

    			var value:Dynamic = Reflect.getProperty(info.object, info.field);
    			if (Math.isNaN(value))
    				throw 'The property "${info.field}" is not numeric.';

    			info.startValue = value;
    			info.range = info.range - value;
    		}
    	}
    public function tween(object:Dynamic, properties:Dynamic, duration:Float):VarTween
    	{
    		#if FLX_DEBUG
    		if (object == null)
    			throw "Cannot tween variables of an object that is null.";
    		else if (properties == null)
    			throw "Cannot tween null properties.";
    		#end

    		_object = object;
    		_properties = properties;
    		_propertyInfos = [];
    		this.duration = duration;
    		start();
    		initializeVars();
    		return this;
    	}
    override function update(elapsed:Float):Void
    	{
    		var delay:Float = (executions > 0) ? loopDelay : startDelay;

    		// Leave properties alone until delay is over
    		if (_secondsSinceStart < delay)
    			super.update(elapsed);
    		else
    		{
    			// Wait until the delay is done to set the starting values of tweens
    			if (Math.isNaN(_propertyInfos[0].startValue))
    				setStartValues();

    			super.update(elapsed);

    			if (active)
    				for (info in _propertyInfos)
    					Reflect.setProperty(info.object, info.field, info.startValue + info.range * scale);
    		}
    	}
}
