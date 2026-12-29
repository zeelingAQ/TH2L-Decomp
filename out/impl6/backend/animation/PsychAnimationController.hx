package backend.animation;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychAnimationController {

    public function new():Dynamic {
        throw new haxe.Exception("TODO backend.animation.PsychAnimationController.new");
    }
    public override function update(elapsed:Float):Void {
    		if (_curAnim != null) {
                var speed:Float = timeScale;
                if (followGlobalSpeed) speed *= FlxG.animationTimeScale;
    			_curAnim.update(elapsed * speed);
    		}
    		else if (_prerotated != null) {
    			_prerotated.angle = _sprite.angle;
    		}
    	}
}
