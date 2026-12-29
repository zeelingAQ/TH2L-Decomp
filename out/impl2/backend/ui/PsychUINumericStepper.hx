package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUINumericStepper {
    // ---- 字段（成员表实证，15 个）----
    public var min:Dynamic;
    public var max:Dynamic;
    public var decimals:Dynamic;
    public var isPercent:Dynamic;
    public var value:Dynamic;
    public var update:Dynamic;
    public var set_value:Dynamic;
    public var set_min:Dynamic;
    public var set_max:Dynamic;
    public var set_decimals:Dynamic;
    public var set_isPercent:Dynamic;
    public var _updateValue:Dynamic;
    public var _updateFilter:Dynamic;
    public var _internalOnChange:Dynamic;
    public var setGraphicSize:Dynamic;

    function _internalOnChange()
    	{
    		if(onValueChange != null) onValueChange();
    		if(broadcastStepperEvent) PsychUIEventHandler.event(CHANGE_EVENT, this);
    	}
    function _updateFilter()
    	{
    		if(min < 0)
    		{
    			if(decimals > 0)
    			{
    				if(isPercent)
    					customFilterPattern = ~/[^0-9.%\-]*/g;
    				else
    					customFilterPattern = ~/[^0-9.\-]*/g;
    			}
    			else
    			{
    				if(isPercent)
    					customFilterPattern = ~/[^0-9%\-]*/g;
    				else
    					customFilterPattern = ~/[^0-9\-]*/g;
    			}
    		}
    		else
    		{
    			if(decimals > 0)
    			{
    				if(isPercent)
    					customFilterPattern = ~/[^0-9.%]*/g;
    				else
    					customFilterPattern = ~/[^0-9.]*/g;
    			}
    			else
    			{
    				if(isPercent)
    					customFilterPattern = ~/[^0-9%]*/g;
    				else
    					customFilterPattern = ~/[^0-9]*/g;
    			}
    		}
    	}
    function _updateValue()
    	{
    		var txt:String = text.replace('%', '');
    		if(txt.indexOf('-') > 0)
    			txt.replace('-', '');

    		while(txt.indexOf('.') > -1 && txt.indexOf('.') != txt.lastIndexOf('.'))
    		{
    			var lastId = txt.lastIndexOf('.');
    			txt = txt.substr(0, lastId) + txt.substring(lastId+1);
    		}

    		var val:Float = Std.parseFloat(txt);
    		if(Math.isNaN(val))
    			val = 0;

    		if(isPercent) val /= 100;

    		if(val < min) val = min;
    		else if(val > max) val = max;
    		val = FlxMath.roundDecimal(val, decimals);
    		@:bypassAccessor value = val;

    		if(isPercent)
    		{
    			text = Std.string(val * 100);
    			text += '%';
    		}
    		else text = Std.string(val);

    		if(caretIndex > text.length) caretIndex = text.length;
    		if(selectIndex > text.length) selectIndex = text.length;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUINumericStepper.boot");
    }
    public function new(x:Float = 0, y:Float = 0, step:Float = 1, defValue:Float = 0, min:Float = -999, max:Float = 999, decimals:Int = 0, ?wid:Int = 60, ?isPercent:Bool = false)
    	{
    		super(x, y, wid, '');
    		fieldWidth = Std.int(behindText.width + 2);
    		@:bypassAccessor this.decimals = decimals;
    		@:bypassAccessor this.isPercent = isPercent;
    		@:bypassAccessor this.min = min;
    		@:bypassAccessor this.max = max;
    		this.step = step;
    		_updateFilter();

    		buttonPlus = new FlxSprite(fieldWidth).loadGraphic(Paths.image('psych-ui/stepper_plus', 'embed'), true, 16, 16);
    		buttonPlus.animation.add('normal', [0], false);
    		buttonPlus.animation.add('pressed', [1], false);
    		buttonPlus.animation.play('normal');
    		add(buttonPlus);

    		buttonMinus = new FlxSprite(fieldWidth + buttonPlus.width).loadGraphic(Paths.image('psych-ui/stepper_minus', 'embed'), true, 16, 16);
    		buttonMinus.animation.add('normal', [0], false);
    		buttonMinus.animation.add('pressed', [1], false);
    		buttonMinus.animation.play('normal');
    		add(buttonMinus);

    		unfocus = function()
    		{
    			_updateValue();
    			_internalOnChange();
    		}
    		value = defValue;
    	}
    override function setGraphicSize(width:Float = 0, height:Float = 0)
    	{
    		super.setGraphicSize(width, height);
    		behindText.setGraphicSize(width - 32, height - 2);
    	}
    function set_decimals(v:Int)
    	{
    		decimals = v;
    		_updateFilter();
    		return decimals;
    	}
    function set_isPercent(v:Bool)
    	{
    		var changed:Bool = (isPercent != v);
    		isPercent = v;
    		_updateFilter();

    		if(changed)
    		{
    			text = Std.string(value * 100);
    			_updateValue();
    		}
    		return isPercent;
    	}
    function set_max(v:Float)
    	{
    		max = v;
    		@:bypassAccessor if(max < min) min = max;
    		_updateFilter();
    		_updateValue();
    		return max;
    	}
    function set_min(v:Float)
    	{
    		min = v;
    		@:bypassAccessor if(min > max) max = min;
    		_updateFilter();
    		_updateValue();
    		return min;
    	}
    function set_value(v:Float)
    	{
    		value = Math.max(min, Math.min(max, v));
    		text = Std.string(isPercent ? (value * 100) : value);
    		_updateValue();
    		return value;
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if(FlxG.mouse.justPressed)
    		{
    			if(buttonPlus != null && buttonPlus.exists && FlxG.mouse.overlaps(buttonPlus, camera))
    			{
    				buttonPlus.animation.play('pressed');
    				value += step;
    				_internalOnChange();
    			}
    			else if(buttonMinus != null && buttonMinus.exists && FlxG.mouse.overlaps(buttonMinus, camera))
    			{
    				buttonMinus.animation.play('pressed');
    				value -= step;
    				_internalOnChange();
    			}
    		}
    		else if(FlxG.mouse.released)
    		{
    			if(buttonPlus != null && buttonPlus.exists && buttonPlus.animation.curAnim != null && buttonPlus.animation.curAnim.name != 'normal')
    				buttonPlus.animation.play('normal');
    			if(buttonMinus != null && buttonMinus.exists && buttonMinus.animation.curAnim != null && buttonMinus.animation.curAnim.name != 'normal')
    				buttonMinus.animation.play('normal');
    		}
    	}
}
