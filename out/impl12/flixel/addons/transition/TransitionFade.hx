package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TransitionFade {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionFade.boot");
    }
    public function destroy():Void
    	{
    		this.destroy();
    		back = null;
    	}

    	public function start(newStatus:TransitionStatus):Void
    	{
    		this.start(newStatus);

    		final endValues:TweenEndValues = {};
    		setTweenValues(newStatus == IN, _data.direction.x, _data.direction.y, back, endValues);

    		_data.tweenOptions.onComplete = finishTween;
    		FlxTween.tween(back, endValues, _data.duration, _data.tweenOptions);
    	}

    	function setTweenValues(isIn:Bool, dirX:Float, dirY:Float, sprite:FlxSprite, values:TweenEndValues):Void
    	{
    		final isOut = !isIn;
    		if (dirX == 0 && dirY == 0)
    		{
    			// no direction
    			sprite.alpha = isIn ? 0 : 1;
    			values.alpha = isOut ? 0 : 1;
    		}
    		else if (dirX != 0 && dirY != 0)
    		{
    			// diagonal wipe
    			if (dirX > 0)
    			{
    				sprite.x = isIn ? -back.width : 0;
    				values.x = isOut ? -back.width : 0;
    			}
    			else
    			{
    				sprite.x = isIn ? FlxG.width : FlxG.width - back.width;
    				values.x = isOut ? FlxG.width : FlxG.width - back.width;
    			}

    			return;
    		}
    		else if (dirX != 0)
    		{
    			// horizontal wipe
    			if (dirX > 0)
    			{
    				sprite.x = isIn ? -back.width : 0;
    				values.x = isOut ? -back.width : 0;
    			}
    			else
    			{
    				sprite.x = isIn ? FlxG.width : -back.width / 2;
    				values.x = isOut ? FlxG.width : -back.width / 2;
    			}
    		}
    		else
    		{
    			// vertical wipe
    			if (dirY > 0)
    			{
    				sprite.y = isIn ? -back.height : 0;
    				values.y = isOut ? -back.height : 0;
    			}
    			else
    			{
    				sprite.y = isIn ? FlxG.height : -back.height / 2;
    				values.y = isOut ? FlxG.height : -back.height / 2;
    			}
    		}
    	}
    public function finishTween():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionFade.finishTween");
    }
    public function getBitmapKey():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionFade.getBitmapKey");
    }
    public function getGradient():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionFade.getGradient");
    }
    public function makeSprite():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionFade.makeSprite");
    }
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionFade.new");
    }
    function setTweenValues(isIn:Bool, dirX:Float, dirY:Float, sprite:FlxSprite, values:TweenEndValues):Void
    	{
    		final isOut = !isIn;
    		if (dirX == 0 && dirY == 0)
    		{
    			// no direction
    			sprite.alpha = isIn ? 0 : 1;
    			values.alpha = isOut ? 0 : 1;
    		}
    		else if (dirX != 0 && dirY != 0)
    		{
    			// diagonal wipe
    			if (dirX > 0)
    			{
    				sprite.x = isIn ? -back.width : 0;
    				values.x = isOut ? -back.width : 0;
    			}
    			else
    			{
    				sprite.x = isIn ? FlxG.width : FlxG.width - back.width;
    				values.x = isOut ? FlxG.width : FlxG.width - back.width;
    			}

    			return;
    		}
    		else if (dirX != 0)
    		{
    			// horizontal wipe
    			if (dirX > 0)
    			{
    				sprite.x = isIn ? -back.width : 0;
    				values.x = isOut ? -back.width : 0;
    			}
    			else
    			{
    				sprite.x = isIn ? FlxG.width : -back.width / 2;
    				values.x = isOut ? FlxG.width : -back.width / 2;
    			}
    		}
    		else
    		{
    			// vertical wipe
    			if (dirY > 0)
    			{
    				sprite.y = isIn ? -back.height : 0;
    				values.y = isOut ? -back.height : 0;
    			}
    			else
    			{
    				sprite.y = isIn ? FlxG.height : -back.height / 2;
    				values.y = isOut ? FlxG.height : -back.height / 2;
    			}
    		}
    	}
    public function start(newStatus:TransitionStatus):Void
    	{
    		this.start(newStatus);

    		final endValues:TweenEndValues = {};
    		setTweenValues(newStatus == IN, _data.direction.x, _data.direction.y, back, endValues);

    		_data.tweenOptions.onComplete = finishTween;
    		FlxTween.tween(back, endValues, _data.duration, _data.tweenOptions);
    	}

    	function setTweenValues(isIn:Bool, dirX:Float, dirY:Float, sprite:FlxSprite, values:TweenEndValues):Void
    	{
    		final isOut = !isIn;
    		if (dirX == 0 && dirY == 0)
    		{
    			// no direction
    			sprite.alpha = isIn ? 0 : 1;
    			values.alpha = isOut ? 0 : 1;
    		}
    		else if (dirX != 0 && dirY != 0)
    		{
    			// diagonal wipe
    			if (dirX > 0)
    			{
    				sprite.x = isIn ? -back.width : 0;
    				values.x = isOut ? -back.width : 0;
    			}
    			else
    			{
    				sprite.x = isIn ? FlxG.width : FlxG.width - back.width;
    				values.x = isOut ? FlxG.width : FlxG.width - back.width;
    			}

    			return;
    		}
    		else if (dirX != 0)
    		{
    			// horizontal wipe
    			if (dirX > 0)
    			{
    				sprite.x = isIn ? -back.width : 0;
    				values.x = isOut ? -back.width : 0;
    			}
    			else
    			{
    				sprite.x = isIn ? FlxG.width : -back.width / 2;
    				values.x = isOut ? FlxG.width : -back.width / 2;
    			}
    		}
    		else
    		{
    			// vertical wipe
    			if (dirY > 0)
    			{
    				sprite.y = isIn ? -back.height : 0;
    				values.y = isOut ? -back.height : 0;
    			}
    			else
    			{
    				sprite.y = isIn ? FlxG.height : -back.height / 2;
    				values.y = isOut ? FlxG.height : -back.height / 2;
    			}
    		}
    	}
}
