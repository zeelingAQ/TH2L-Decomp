package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Highscore {
    // ---- 字段（成员表实证，12 个）----
    public var resetSong:Dynamic;
    public var resetWeek:Dynamic;
    public var saveScore:Dynamic;
    public var saveWeekScore:Dynamic;
    public var setScore:Dynamic;
    public var setWeekScore:Dynamic;
    public var setRating:Dynamic;
    public var formatSong:Dynamic;
    public var getScore:Dynamic;
    public var getRating:Dynamic;
    public var getWeekScore:Dynamic;
    public var load:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.Highscore.boot");
    }
    public static function formatSong(song:String, diff:Int):String
    	{
    		return Paths.formatToSongPath(song) + Difficulty.getFilePath(diff);
    	}
    public static function getRating(song:String, diff:Int):Float
    	{
    		var daSong:String = formatSong(song, diff);
    		if (!songRating.exists(daSong))
    			setRating(daSong, 0);

    		return songRating.get(daSong);
    	}
    public static function getScore(song:String, diff:Int):Int
    	{
    		var daSong:String = formatSong(song, diff);
    		if (!songScores.exists(daSong))
    			setScore(daSong, 0);

    		return songScores.get(daSong);
    	}
    public static function getWeekScore(week:String, diff:Int):Int
    	{
    		var daWeek:String = formatSong(week, diff);
    		if (!weekScores.exists(daWeek))
    			setWeekScore(daWeek, 0);

    		return weekScores.get(daWeek);
    	}
    public static function load():Void
    	{
    		if (FlxG.save.data.weekScores != null)
    			weekScores = FlxG.save.data.weekScores;

    		if (FlxG.save.data.songScores != null)
    			songScores = FlxG.save.data.songScores;

    		if (FlxG.save.data.songRating != null)
    			songRating = FlxG.save.data.songRating;
    	}
    public static function resetSong(song:String, diff:Int = 0):Void
    	{
    		var daSong:String = formatSong(song, diff);
    		setScore(daSong, 0);
    		setRating(daSong, 0);
    	}
    public static function resetWeek(week:String, diff:Int = 0):Void
    	{
    		var daWeek:String = formatSong(week, diff);
    		setWeekScore(daWeek, 0);
    	}
    public static function saveScore(song:String, score:Int = 0, ?diff:Int = 0, ?rating:Float = -1):Void
    	{
    		if(song == null) return;
    		var daSong:String = formatSong(song, diff);

    		if (songScores.exists(daSong))
    		{
    			if (songScores.get(daSong) < score)
    			{
    				setScore(daSong, score);
    				if(rating >= 0) setRating(daSong, rating);
    			}
    		}
    		else
    		{
    			setScore(daSong, score);
    			if(rating >= 0) setRating(daSong, rating);
    		}
    	}
    public static function saveWeekScore(week:String, score:Int = 0, ?diff:Int = 0):Void
    	{
    		var daWeek:String = formatSong(week, diff);

    		if (weekScores.exists(daWeek))
    		{
    			if (weekScores.get(daWeek) < score)
    				setWeekScore(daWeek, score);
    		}
    		else setWeekScore(daWeek, score);
    	}
    static function setRating(song:String, rating:Float):Void
    	{
    		// Reminder that I don't need to format this song, it should come formatted!
    		songRating.set(song, rating);
    		FlxG.save.data.songRating = songRating;
    		FlxG.save.flush();
    	}
    static function setScore(song:String, score:Int):Void
    	{
    		// Reminder that I don't need to format this song, it should come formatted!
    		songScores.set(song, score);
    		FlxG.save.data.songScores = songScores;
    		FlxG.save.flush();
    	}
    static function setWeekScore(week:String, score:Int):Void
    	{
    		// Reminder that I don't need to format this song, it should come formatted!
    		weekScores.set(week, score);
    		FlxG.save.data.weekScores = weekScores;
    		FlxG.save.flush();
    	}
}
