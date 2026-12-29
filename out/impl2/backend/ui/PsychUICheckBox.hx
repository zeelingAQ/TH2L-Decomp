package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUICheckBox {
    // ---- 字段（成员表实证，9 个）----
    public var checked:Dynamic;
    public var boxGraphic:Dynamic;
    public var update:Dynamic;
    public var set_checked:Dynamic;
    public var get_label:Dynamic;
    public var set_label:Dynamic;
    public var update:Dynamic;
    public var label:Dynamic;
    public var set_label:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUICheckBox.boot");
    }
    public function boxGraphic()
    	{
    		box.loadGraphic(Paths.image('psych-ui/checkbox', 'embed'), true, 16, 16);
    		box.animation.add('false', [0]);
    		box.animation.add('true', [1]);
    		box.animation.play('false');
    	}
    public function get_label():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUICheckBox.get_label");
    }
    public function new(x:Float, y:Float, label:String, ?textWid:Int = 100, ?callback:Void->Void)
    	{
    		super(x, y);

    		box = new FlxSprite();
    		boxGraphic();
    		add(box);

    		text = new FlxText(box.width + 4, 0, textWid, label);
    		text.y += box.height/2 - text.height/2;
    		add(text);

    		this.onClick = callback;
    	}
    function set_checked(v:Any)
    	{
    		var v:Bool = (v != null && v != false);
    		box.animation.play(Std.string(v));
    		return (checked = v);
    	}
    function set_label(v:String):String {
    		return (text.text = v);
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if(FlxG.mouse.justPressed)
    		{
    			var screenPos:FlxPoint = getScreenPosition(null, camera);
    			var mousePos:FlxPoint = FlxG.mouse.getPositionInCameraView(camera);
    			if((mousePos.x >= screenPos.x && mousePos.x < screenPos.x + width) &&
    				(mousePos.y >= screenPos.y && mousePos.y < screenPos.y + height))
    			{
    				checked = !checked;
    				if(onClick != null) onClick();
    				if(broadcastCheckBoxEvent) PsychUIEventHandler.event(CLICK_EVENT, this);
    			}
    		}
    	}
}
