package flixel.system.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSoundTray {

    public function new()
    	{
    		super();

    		visible = false;
    		scaleX = _defaultScale;
    		scaleY = _defaultScale;
    		_bg = new Bitmap(new BitmapData(_minWidth, 30, true, 0x7F000000));
    		screenCenter();
    		addChild(_bg);

    		_label = new TextField();
    		_label.width = _bg.width;
    		// text.height = bg.height;
    		_label.multiline = true;
    		// text.wordWrap = true;
    		_label.selectable = false;

    		#if flash
    		_label.embedFonts = true;
    		_label.antiAliasType = AntiAliasType.NORMAL;
    		_label.gridFitType = GridFitType.PIXEL;
    		#else
    		#end
    		var dtf:TextFormat = new TextFormat(FlxAssets.FONT_DEFAULT, 10, 0xffffff);
    		dtf.align = TextFormatAlign.CENTER;
    		_label.defaultTextFormat = dtf;
    		addChild(_label);
    		_label.text = "VOLUME";
    		_label.y = 16;


    		_bars = new Array();

    		var tmp:Bitmap;
    		for (i in 0...10)
    		{
    			tmp = new Bitmap(new BitmapData(4, i + 1, false, FlxColor.WHITE));
    			addChild(tmp);
    			_bars.push(tmp);
    		}
    		updateSize();

    		y = -height;
    		visible = false;
    	}
    public function screenCenter():Void
    	{
    		scaleX = _defaultScale;
    		scaleY = _defaultScale;

    		x = (0.5 * (Lib.current.stage.stageWidth - _bg.width * _defaultScale) - FlxG.game.x);
    	}
    public function show(up:Bool = false):Void
    	{
    		if (up)
    			showIncrement();
    		else
    			showDecrement();
    	}
    public function update(MS:Float):Void
    	{
    		// Animate sound tray thing
    		if (_timer > 0)
    		{
    			_timer -= (MS / 1000);
    		}
    		else if (y > -height)
    		{
    			y -= (MS / 1000) * height * 0.5;

    			if (y <= -height)
    			{
    				visible = false;
    				active = false;

    				#if FLX_SAVE
    				// Save sound preferences
    				if (FlxG.save.isBound)
    				{
    					FlxG.save.data.mute = FlxG.sound.muted;
    					FlxG.save.data.volume = FlxG.sound.volume;
    					FlxG.save.flush();
    				}
    				#end
    			}
    		}
    	}
}
