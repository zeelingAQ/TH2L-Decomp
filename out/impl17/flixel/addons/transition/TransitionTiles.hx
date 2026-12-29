package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TransitionTiles {

    public override function destroy():Void
    	{
    		super.destroy();
    		_grpSprites = null;
    	}
    public function new(x:Float = 0, y:Float = 0, color:FlxColor = FlxColor.WHITE)
    	{
    		super(x, y);
    		this.color = color;

    		loadGraphic(Paths.image('philly/particle'));
    		antialiasing = ClientPrefs.data.antialiasing;
    		start();
    	}
    public override function setStatus(NewStatus:TransitionStatus):Void
    	{
    		super.setStatus(NewStatus);
    		_grpSprites.forEach(function(t:FlxTransitionSprite)
    		{
    			t.setStatus(NewStatus);
    		});
    	}
    public function start()
    	{
    		lifeTime = FlxG.random.float(0.6, 0.9);
    		decay = FlxG.random.float(0.8, 1);
    		if(!ClientPrefs.data.flashing)
    		{
    			decay *= 0.5;
    			alpha = 0.5;
    		}
    		else alpha = 1;

    		originalScale = FlxG.random.float(0.75, 1);
    		scale.set(originalScale, originalScale);

    		scrollFactor.set(FlxG.random.float(0.3, 0.75), FlxG.random.float(0.65, 0.75));
    		velocity.set(FlxG.random.float(-40, 40), FlxG.random.float(-175, -250));
    		acceleration.set(FlxG.random.float(-10, 10), 25);
    	}
    function update(elapsed:Float)
    	{
    		lifeTime -= elapsed;
    		if(lifeTime < 0)
    		{
    			lifeTime = 0;
    			alpha -= decay * elapsed;
    			if(alpha > 0)
    			{
    				scale.set(originalScale * alpha, originalScale * alpha);
    			}
    		}
    		this.update(elapsed);
    	}
}
