package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Bar {
    // ---- 字段（成员表实证，13 个）----
    public var percent:Dynamic;
    public var leftToRight:Dynamic;
    public var barWidth:Dynamic;
    public var barHeight:Dynamic;
    public var update:Dynamic;
    public var setBounds:Dynamic;
    public var setColors:Dynamic;
    public var updateBar:Dynamic;
    public var regenerateClips:Dynamic;
    public var set_percent:Dynamic;
    public var set_leftToRight:Dynamic;
    public var set_barWidth:Dynamic;
    public var set_barHeight:Dynamic;

    public function new(x:Float, y:Float, image:String = 'healthBar', valueFunction:Void->Float = null, boundX:Float = 0, boundY:Float = 1)
    	{
    		super(x, y);

    		this.valueFunction = valueFunction;
    		setBounds(boundX, boundY);

    		bg = new FlxSprite().loadGraphic(Paths.image(image));
    		bg.antialiasing = ClientPrefs.data.antialiasing;
    		barWidth = Std.int(bg.width - 6);
    		barHeight = Std.int(bg.height - 6);

    		leftBar = new FlxSprite().makeGraphic(Std.int(bg.width), Std.int(bg.height), FlxColor.WHITE);
    		//leftBar.color = FlxColor.WHITE;
    		leftBar.antialiasing = antialiasing = ClientPrefs.data.antialiasing;

    		rightBar = new FlxSprite().makeGraphic(Std.int(bg.width), Std.int(bg.height), FlxColor.WHITE);
    		rightBar.color = FlxColor.BLACK;
    		rightBar.antialiasing = ClientPrefs.data.antialiasing;

    		add(leftBar);
    		add(rightBar);
    		add(bg);
    		regenerateClips();
    	}
    public function regenerateClips()
    	{
    		if(leftBar != null)
    		{
    			leftBar.setGraphicSize(Std.int(bg.width), Std.int(bg.height));
    			leftBar.updateHitbox();
    			leftBar.clipRect = new FlxRect(0, 0, Std.int(bg.width), Std.int(bg.height));
    		}
    		if(rightBar != null)
    		{
    			rightBar.setGraphicSize(Std.int(bg.width), Std.int(bg.height));
    			rightBar.updateHitbox();
    			rightBar.clipRect = new FlxRect(0, 0, Std.int(bg.width), Std.int(bg.height));
    		}
    		updateBar();
    	}
    public function setBounds(min:Float, max:Float)
    	{
    		bounds.min = min;
    		bounds.max = max;
    	}
    public function setColors(left:FlxColor = null, right:FlxColor = null)
    	{
    		if (left != null)
    			leftBar.color = left;
    		if (right != null)
    			rightBar.color = right;
    	}
    private function set_barHeight(value:Int)
    	{
    		barHeight = value;
    		regenerateClips();
    		return value;
    	}
    private function set_barWidth(value:Int)
    	{
    		barWidth = value;
    		regenerateClips();
    		return value;
    	}
    private function set_leftToRight(value:Bool)
    	{
    		leftToRight = value;
    		updateBar();
    		return value;
    	}
    private function set_percent(value:Float)
    	{
    		var doUpdate:Bool = false;
    		if(value != percent) doUpdate = true;
    		percent = value;

    		if(doUpdate) updateBar();
    		return value;
    	}
    override function update(elapsed:Float) {
    		if(!enabled)
    		{
    			super.update(elapsed);
    			return;
    		}

    		if(valueFunction != null)
    		{
    			var value:Null<Float> = FlxMath.remapToRange(FlxMath.bound(valueFunction(), bounds.min, bounds.max), bounds.min, bounds.max, 0, 100);
    			percent = (value != null ? value : 0);
    		}
    		else percent = 0;
    		super.update(elapsed);
    	}
    public function updateBar()
    	{
    		if(leftBar == null || rightBar == null) return;

    		leftBar.setPosition(bg.x, bg.y);
    		rightBar.setPosition(bg.x, bg.y);

    		var leftSize:Float = 0;
    		if(leftToRight) leftSize = FlxMath.lerp(0, barWidth, percent / 100);
    		else leftSize = FlxMath.lerp(0, barWidth, 1 - percent / 100);

    		leftBar.clipRect.width = leftSize;
    		leftBar.clipRect.height = barHeight;
    		leftBar.clipRect.x = barOffset.x;
    		leftBar.clipRect.y = barOffset.y;

    		rightBar.clipRect.width = barWidth - leftSize;
    		rightBar.clipRect.height = barHeight;
    		rightBar.clipRect.x = barOffset.x + leftSize;
    		rightBar.clipRect.y = barOffset.y;

    		barCenter = leftBar.x + leftSize + barOffset.x;

    		// flixel is retarded
    		leftBar.clipRect = leftBar.clipRect;
    		rightBar.clipRect = rightBar.clipRect;
    	}
}
