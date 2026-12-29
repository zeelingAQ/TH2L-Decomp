package psychlua;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DebugLuaText {

    public function new() {
    		super(10, 10, FlxG.width - 20, '', 16);

    		setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
    		scrollFactor.set();
    		borderSize = 1;
    	}
    override function update(elapsed:Float) {
    		super.update(elapsed);
    		disableTime -= elapsed;
    		if(disableTime < 0) disableTime = 0;
    		if(disableTime < 1) alpha = disableTime;

    		if(alpha == 0 || y >= FlxG.height) kill();
    	}
}
