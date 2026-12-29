package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AttachedText {

    public function new(text:String = "", ?offsetX:Float = 0, ?offsetY:Float = 0, ?bold = false, ?scale:Float = 1) {
    		super(0, 0, text, bold);

    		this.setScale(scale);
    		this.isMenuItem = false;
    		this.offsetX = offsetX;
    		this.offsetY = offsetY;
    	}
    override function update(elapsed:Float) {
    		if (sprTracker != null) {
    			setPosition(sprTracker.x + offsetX, sprTracker.y + offsetY);
    			if(copyVisible)
    				visible = sprTracker.visible;

    			if(copyAlpha)
    				alpha = sprTracker.alpha;
    		}

    		super.update(elapsed);
    	}
}
