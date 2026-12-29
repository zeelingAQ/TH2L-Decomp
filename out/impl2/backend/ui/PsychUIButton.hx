package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUIButton {
    // ---- 字段（成员表实证，4 个）----
    public var label:Dynamic;
    public var update:Dynamic;
    public var resize:Dynamic;
    public var set_label:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUIButton.boot");
    }
    public function new(x:Float = 0, y:Float = 0, label:String = '', ?onClick:Void->Void = null, ?wid:Int = 80, ?hei:Int = 20)
    	{
    		super(x, y);
    		bg = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
    		add(bg);
    		bg.color = 0xFFAAAAAA;
    		bg.alpha = 0.6;

    		text = new FlxText(0, 0, 1, '');
    		text.alignment = CENTER;
    		add(text);
    		resize(wid, hei);
    		this.label = label;

    		this.onClick = onClick;
    		forceCheckNext = true;
    	}
    public function resize(width:Int, height:Int)
    	{
    		bg.setGraphicSize(width, height);
    		bg.updateHitbox();
    		text.fieldWidth = width;
    		text.x = bg.x;
    		text.y = bg.y + height/2 - text.height/2;
    	}
    function set_label(v:String)
    	{
    		if(text != null && text.exists) text.text = v;
    		return (label = v);
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if(_firstFrame)
    		{
    			bg.color = normalStyle.bgColor;
    			bg.alpha = normalStyle.bgAlpha;
    			text.color = normalStyle.textColor;
    			_firstFrame = false;
    		}

    		if(isClicked && FlxG.mouse.released)
    		{
    			forceCheckNext = true;
    			isClicked = false;
    		}

    		if(forceCheckNext || FlxG.mouse.justMoved || FlxG.mouse.justPressed)
    		{
    			var overlapped:Bool = (FlxG.mouse.overlaps(bg, camera));

    			forceCheckNext = false;

    			if(!isClicked)
    			{
    				var style:UIStyleData = (overlapped) ? hoverStyle : normalStyle;
    				bg.color = style.bgColor;
    				bg.alpha = style.bgAlpha;
    				text.color = style.textColor;
    			}

    			if(overlapped && FlxG.mouse.justPressed)
    			{
    				isClicked = true;
    				bg.color = clickStyle.bgColor;
    				bg.alpha = clickStyle.bgAlpha;
    				text.color = clickStyle.textColor;
    				if(onClick != null) onClick();
    				if(broadcastButtonEvent) PsychUIEventHandler.event(CLICK_EVENT, this);
    			}
    		}
    	}
}
