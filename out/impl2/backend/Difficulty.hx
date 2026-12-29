package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Difficulty {
    // ---- 字段（成员表实证，6 个）----
    public var getFilePath:Dynamic;
    public var loadFromWeek:Dynamic;
    public var resetList:Dynamic;
    public var copyFrom:Dynamic;
    public var getString:Dynamic;
    public var getDefault:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.Difficulty.boot");
    }
    inline public static function copyFrom(diffs:Array<String>)
    	{
    		list = diffs.copy();
    	}
    inline public static function getDefault():String
    	{
    		return defaultDifficulty;
    	}
    inline public static function getFilePath(num:Null<Int> = null)
    	{
    		if(num == null) num = PlayState.storyDifficulty;

    		var filePostfix:String = list[num];
    		if(filePostfix != null && Paths.formatToSongPath(filePostfix) != Paths.formatToSongPath(defaultDifficulty))
    			filePostfix = '-' + filePostfix;
    		else
    			filePostfix = '';
    		return Paths.formatToSongPath(filePostfix);
    	}
    inline public static function getString(?num:Null<Int> = null, ?canTranslate:Bool = true):String
    	{
    		var diffName:String = list[num == null ? PlayState.storyDifficulty : num];
    		if(diffName == null) diffName = defaultDifficulty;
    		return canTranslate ? Language.getPhrase('difficulty_$diffName', diffName) : diffName;
    	}
    inline public static function loadFromWeek(week:WeekData = null)
    	{
    		if(week == null) week = WeekData.getCurrentWeek();

    		var diffStr:String = week.difficulties;
    		if(diffStr != null && diffStr.length > 0)
    		{
    			var diffs:Array<String> = diffStr.trim().split(',');
    			var i:Int = diffs.length - 1;
    			while (i > 0)
    			{
    				if(diffs[i] != null)
    				{
    					diffs[i] = diffs[i].trim();
    					if(diffs[i].length < 1) diffs.remove(diffs[i]);
    				}
    				--i;
    			}

    			if(diffs.length > 0 && diffs[0].length > 0)
    				list = diffs;
    		}
    		else resetList();
    	}
    inline public static function resetList()
    	{
    		list = defaultList.copy();
    	}
}
