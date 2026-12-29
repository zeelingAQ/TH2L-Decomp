package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CheckboxThingie {
    // ---- 字段（成员表实证，4 个）----
    public var daValue:Dynamic;
    public var update:Dynamic;
    public var set_daValue:Dynamic;
    public var animationFinished:Dynamic;

    private function animationFinished(name:String)
    	{
    		switch(name)
    		{
    			case 'checking':
    				animation.play('checked', true);
    				offset.set(3, 12);

    			case 'unchecking':
    				animation.play('unchecked', true);
    				offset.set(0, 2);
    		}
    	}
    public function new(x:Float = 0, y:Float = 0, ?checked = false) {
    		super(x, y);

    		frames = Paths.getSparrowAtlas('checkboxanim');
    		animation.addByPrefix("unchecked", "checkbox0", 24, false);
    		animation.addByPrefix("unchecking", "checkbox anim reverse", 24, false);
    		animation.addByPrefix("checking", "checkbox anim0", 24, false);
    		animation.addByPrefix("checked", "checkbox finish", 24, false);

    		antialiasing = ClientPrefs.data.antialiasing;
    		setGraphicSize(Std.int(0.9 * width));
    		updateHitbox();

    		animationFinished(checked ? 'checking' : 'unchecking');
    		animation.finishCallback = animationFinished;
    		daValue = checked;
    	}
    private function set_daValue(check:Bool):Bool {
    		if(check) {
    			if(animation.curAnim.name != 'checked' && animation.curAnim.name != 'checking') {
    				animation.play('checking', true);
    				offset.set(34, 25);
    			}
    		} else if(animation.curAnim.name != 'unchecked' && animation.curAnim.name != 'unchecking') {
    			animation.play("unchecking", true);
    			offset.set(25, 28);
    		}
    		return check;
    	}
    override function update(elapsed:Float) {
    		if (sprTracker != null) {
    			setPosition(sprTracker.x - 130 + offsetX, sprTracker.y + 30 + offsetY);
    			if(copyAlpha) {
    				alpha = sprTracker.alpha;
    			}
    		}
    		super.update(elapsed);
    	}
}
