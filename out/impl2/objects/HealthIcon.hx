package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HealthIcon {
    // ---- 字段（成员表实证，4 个）----
    public var update:Dynamic;
    public var changeIcon:Dynamic;
    public var updateHitbox:Dynamic;
    public var getCharacter:Dynamic;

    public function changeIcon(char:String, ?allowGPU:Bool = true) {
    		if(this.char != char) {
    			var name:String = 'icons/' + char;
    			if(!Paths.fileExists('images/' + name + '.png', IMAGE)) name = 'icons/icon-' + char; //Older versions of psych engine's support
    			if(!Paths.fileExists('images/' + name + '.png', IMAGE)) name = 'icons/icon-face'; //Prevents crash from missing icon

    			var graphic = Paths.image(name, allowGPU);
    			var iSize:Float = Math.round(graphic.width / graphic.height);
    			loadGraphic(graphic, true, Math.floor(graphic.width / iSize), Math.floor(graphic.height));
    			iconOffsets[0] = (width - 150) / iSize;
    			iconOffsets[1] = (height - 150) / iSize;
    			updateHitbox();

    			animation.add(char, [for(i in 0...frames.frames.length) i], 0, false, isPlayer);
    			animation.play(char);
    			this.char = char;

    			if(char.endsWith('-pixel'))
    				antialiasing = false;
    			else
    				antialiasing = ClientPrefs.data.antialiasing;
    		}
    	}
    public function getCharacter():Dynamic {
        throw new haxe.Exception("TODO objects.HealthIcon.getCharacter");
    }
    public function new(char:String = 'face', isPlayer:Bool = false, ?allowGPU:Bool = true)
    	{
    		super();
    		this.isPlayer = isPlayer;
    		changeIcon(char, allowGPU);
    		scrollFactor.set();
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		if (sprTracker != null)
    			setPosition(sprTracker.x + sprTracker.width + 12, sprTracker.y - 30);
    	}
    override function updateHitbox()
    	{
    		super.updateHitbox();
    		if(autoAdjustOffset)
    		{
    			offset.x = iconOffsets[0];
    			offset.y = iconOffsets[1];
    		}
    	}
}
