package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class OutdatedState {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO states.OutdatedState.boot");
    }
    override function create()
    	{
    		var bg = new FlxSprite().loadGraphic(Paths.image('menuDesat'));
    		bg.color = FlxColor.GRAY;
    		bg.antialiasing = ClientPrefs.data.antialiasing;
    		add(bg);
    		bg.screenCenter();

    		errorText = new FlxText(0, 0, FlxG.width - 300, errorMsg, 32);
    		errorText.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		errorText.scrollFactor.set();
    		errorText.borderSize = 2;
    		errorText.screenCenter();
    		add(errorText);
    		super.create();
    	}
    public function new(error:String, accept:Void->Void = null, back:Void->Void = null)
    	{
    		this.errorMsg = error;
    		this.acceptCallback = accept;
    		this.backCallback = back;

    		super();
    	}
    override function update(elapsed:Float)
    	{
    		errorSine += 180 * elapsed;
    		errorText.alpha = 1 - Math.sin((Math.PI * errorSine) / 180);

    		if(controls.ACCEPT && acceptCallback != null)
    			acceptCallback();
    		else if(controls.BACK && backCallback != null)
    			backCallback();

    		super.update(elapsed);
    	}
}
