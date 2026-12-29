package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AttachedSprite {

    public function new(?file:String = null, ?anim:String = null, ?parentFolder:String = null, ?loop:Bool = false)
    	{
    		super();
    		if(anim != null) {
    			frames = Paths.getSparrowAtlas(file, parentFolder);
    			animation.addByPrefix('idle', anim, 24, loop);
    			animation.play('idle');
    		} else if(file != null) {
    			loadGraphic(Paths.image(file, parentFolder));
    		}
    		antialiasing = ClientPrefs.data.antialiasing;
    		scrollFactor.set();
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if (sprTracker != null) {
    			setPosition(sprTracker.x + xAdd, sprTracker.y + yAdd);
    			scrollFactor.set(sprTracker.scrollFactor.x, sprTracker.scrollFactor.y);

    			if(copyAngle)
    				angle = sprTracker.angle + angleAdd;

    			if(copyAlpha)
    				alpha = sprTracker.alpha * alphaMult;

    			if(copyVisible) 
    				visible = sprTracker.visible;
    		}
    	}
}
