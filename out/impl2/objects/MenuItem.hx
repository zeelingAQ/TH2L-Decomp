package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MenuItem {
    // ---- 字段（成员表实证，3 个）----
    public var isFlashing:Dynamic;
    public var set_isFlashing:Dynamic;
    public var update:Dynamic;

    public function new(x:Float, y:Float, weekName:String = '')
    	{
    		super(x, y);
    		loadGraphic(Paths.image('storymenu/' + weekName));
    		antialiasing = ClientPrefs.data.antialiasing;
    		//trace('Test added: ' + WeekData.getWeekNumber(weekNum) + ' (' + weekNum + ')');
    	}
    public function set_isFlashing(value:Bool = true):Bool
    	{
    		isFlashing = value;
    		_flashingElapsed = 0;
    		color = (isFlashing) ? _flashColor : FlxColor.WHITE;
    		return isFlashing;
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if (isFlashing)
    		{
    			_flashingElapsed += elapsed;
    			color = (Math.floor(_flashingElapsed * FlxG.updateFramerate * flashes_ps) % 2 == 0) ? _flashColor : FlxColor.WHITE;
    		}
    	}
}
