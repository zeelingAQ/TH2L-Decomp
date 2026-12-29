package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUISlider {
    // ---- 字段（成员表实证，17 个）----
    public var value:Dynamic;
    public var min:Dynamic;
    public var max:Dynamic;
    public var decimals:Dynamic;
    public var update:Dynamic;
    public var _updatePositions:Dynamic;
    public var _updateHandleX:Dynamic;
    public var set_decimals:Dynamic;
    public var set_min:Dynamic;
    public var set_max:Dynamic;
    public var set_value:Dynamic;
    public var set_label:Dynamic;
    public var get_label:Dynamic;
    public var min:Dynamic;
    public var max:Dynamic;
    public var min:Dynamic;
    public var max:Dynamic;

    function _updateHandleX()
    		handle.x = bar.x - handle.width/2 + FlxMath.remapToRange(FlxMath.roundDecimal(value, decimals), min, max, 0, bar.width);

    	function set_decimals(v:Int)
    	{
    		decimals = v;
    		minText.text = Std.string(FlxMath.roundDecimal(min, decimals));
    		maxText.text = Std.string(FlxMath.roundDecimal(max, decimals));
    		valueText.text = Std.string(FlxMath.roundDecimal(value, decimals));
    		if(this.onChange != null) this.onChange(FlxMath.roundDecimal(value, decimals));
    		_updatePositions();
    		return decimals;
    	}
    function _updatePositions()
    	{
    		minText.x = bar.x - minText.width/2;
    		maxText.x = bar.x + bar.width - maxText.width/2;
    		valueText.x = bar.x + bar.width/2 - valueText.width/2;

    		labelText.x = bar.x + bar.width/2 - labelText.width/2;
    		if(label.length > 0) bar.y = labelText.y + 24;

    		minText.y = maxText.y = valueText.y = bar.y + 12;

    		_updateHandleX();
    		handle.y = bar.y + bar.height/2 - handle.height/2;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUISlider.boot");
    }
    public function get_label():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUISlider.get_label");
    }
    public function new(x:Float = 0, y:Float = 0, callback:Float->Void, def:Float = 0, min:Float = -999, max:Float = 999, wid:Float = 200, mainColor:FlxColor = FlxColor.WHITE, handleColor:FlxColor = 0xFFAAAAAA)
    	{
    		super(x, y);
    		this.onChange = callback;

    		bar = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
    		bar.scale.set(wid, 5);
    		bar.updateHitbox();
    		bar.color = mainColor;
    		add(bar);

    		minText = new FlxText(0, 0, 80, '', 8);
    		minText.alignment = CENTER;
    		minText.color = mainColor;
    		add(minText);
    		maxText = new FlxText(0, 0, 80, '', 8);
    		maxText.alignment = CENTER;
    		maxText.color = mainColor;
    		add(maxText);
    		valueText = new FlxText(0, 0, 80, '', 8);
    		valueText.alignment = CENTER;
    		valueText.color = handleColor;
    		add(valueText);
    		labelText = new FlxText(0, 0, wid, '', 8);
    		labelText.alignment = CENTER;
    		add(labelText);

    		handle = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
    		handle.scale.set(5, 15);
    		handle.updateHitbox();
    		handle.color = handleColor;
    		add(handle);

    		this.min = min;
    		this.max = max;
    		this.value = def;
    		_updatePositions();
    		forceNextUpdate = true;
    	}
    function set_decimals(v:Int)
    	{
    		decimals = v;
    		minText.text = Std.string(FlxMath.roundDecimal(min, decimals));
    		maxText.text = Std.string(FlxMath.roundDecimal(max, decimals));
    		valueText.text = Std.string(FlxMath.roundDecimal(value, decimals));
    		if(this.onChange != null) this.onChange(FlxMath.roundDecimal(value, decimals));
    		_updatePositions();
    		return decimals;
    	}
    function set_label(v:String)
    	{
    		labelText.text = v;
    		_updatePositions();
    		return labelText.text;
    	}
    function set_max(v:Float)
    	{
    		if(v < min) min = v;
    		max = v;
    		maxText.text = Std.string(FlxMath.roundDecimal(max, decimals));
    		_updateHandleX();
    		return max;
    	}
    function set_min(v:Float)
    	{
    		if(v > max) max = v;
    		min = v;
    		minText.text = Std.string(FlxMath.roundDecimal(min, decimals));
    		_updateHandleX();
    		return min;
    	}
    function set_value(v:Float)
    	{
    		value = Math.max(min, Math.min(max, v));
    		valueText.text = Std.string(FlxMath.roundDecimal(value, decimals));
    		_updateHandleX();
    		return value;
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if(FlxG.mouse.justMoved || FlxG.mouse.justPressed || forceNextUpdate)
    		{
    			forceNextUpdate = false;
    			if(FlxG.mouse.justPressed && (FlxG.mouse.overlaps(bar, camera) || FlxG.mouse.overlaps(handle, camera)))
    				movingHandle = true;

    			if(movingHandle)
    			{
    				var point:FlxPoint = getScreenPosition(null, camera);
    				var lastValue:Float = FlxMath.roundDecimal(value, decimals);
    				value = Math.max(min, Math.min(max, FlxMath.remapToRange(FlxG.mouse.getPositionInCameraView(camera).x, bar.x, bar.x + bar.width, min, max)));
    				if(this.onChange != null && lastValue != value)
    				{
    					this.onChange(FlxMath.roundDecimal(value, decimals));
    					if(broadcastSliderEvent) PsychUIEventHandler.event(CHANGE_EVENT, this);
    				}
    			}
    		}

    		if(FlxG.mouse.released)
    			movingHandle = false;
    	}
}
