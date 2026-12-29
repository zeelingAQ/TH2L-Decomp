package flixel.system.debug;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxDebugger {

    function new(width:Float, height:Float, scale = 0)
    	{
    		super();
    		if (scale == 0)
    			scale = defaultScale;
    		scaleX = scale;
    		scaleY = scale;

    		visible = false;
    		tabChildren = false;

    		Tooltip.init(this);

    		_topBar = new Sprite();
    		_topBar.graphics.beginFill(0x000000, 0xAA / 255);
    		_topBar.graphics.drawRect(0, 0, FlxG.stage.stageWidth / scaleX, TOP_HEIGHT);
    		_topBar.graphics.endFill();
    		addChild(_topBar);

    		var txt = new TextField();
    		txt.height = 20;
    		txt.selectable = false;
    		txt.y = -9;
    		txt.multiline = false;
    		txt.embedFonts = true;
    		var format = new TextFormat(FlxAssets.FONT_DEBUGGER, 12, 0xffffff);
    		txt.defaultTextFormat = format;
    		txt.autoSize = TextFieldAutoSize.LEFT;
    		txt.text = Std.string(FlxG.VERSION);

    		addWindow(log = new Log());
    		addWindow(bitmapLog = new BitmapLog());
    		addWindow(watch = new Watch());
    		completionList = new CompletionList(5);
    		addWindow(console = new Console(completionList));
    		addWindow(stats = new Stats());
    		addWindow(interaction = new Interaction(this));

    		vcr = new VCR(this);

    		addButton(LEFT, Icon.flixel, openHomepage);
    		addButton(LEFT, null, openGitHub).addChild(txt);

    		addWindowToggleButton(interaction, Icon.interactive);
    		addWindowToggleButton(bitmapLog, Icon.bitmapLog);
    		addWindowToggleButton(log, Icon.log);

    		addWindowToggleButton(watch, Icon.watch);
    		addWindowToggleButton(console, Icon.console);
    		addWindowToggleButton(stats, Icon.stats);

    		var drawDebugButton = addButton(RIGHT, Icon.drawDebug, toggleDrawDebug, true);
    		drawDebugButton.toggled = !FlxG.debugger.drawDebug;
    		FlxG.debugger.drawDebugChanged.add(function()
    		{
    			drawDebugButton.toggled = !FlxG.debugger.drawDebug;
    		});

    		#if FLX_RECORD
    		addButton(CENTER).addChild(vcr.runtimeDisplay);
    		#end

    		addChild(completionList);

    		onResize(width, height);

    		addEventListener(MouseEvent.MOUSE_OVER, onMouseOver);
    		addEventListener(MouseEvent.MOUSE_OUT, onMouseOut);

    		FlxG.signals.preStateSwitch.add(Tracker.onStateSwitch);
    	}
}
