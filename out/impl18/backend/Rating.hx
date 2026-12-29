package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Rating {

    public static function loadDefault():Array<Rating>
    	{
    		var ratingsData:Array<Rating> = [new Rating('sick')]; //highest rating goes first

    		var rating:Rating = new Rating('good');
    		rating.ratingMod = 0.67;
    		rating.score = 200;
    		rating.noteSplash = false;
    		ratingsData.push(rating);

    		var rating:Rating = new Rating('bad');
    		rating.ratingMod = 0.34;
    		rating.score = 100;
    		rating.noteSplash = false;
    		ratingsData.push(rating);

    		var rating:Rating = new Rating('shit');
    		rating.ratingMod = 0;
    		rating.score = 50;
    		rating.noteSplash = false;
    		ratingsData.push(rating);
    		return ratingsData;
    	}
    public function new(name:String)
    	{
    		this.name = name;
    		this.image = name;
    		this.hitWindow = 0;

    		var window:String = name + 'Window';
    		try
    		{
    			this.hitWindow = Reflect.field(ClientPrefs.data, window);
    		}
    		catch(e) FlxG.log.error(e);
    	}
}
