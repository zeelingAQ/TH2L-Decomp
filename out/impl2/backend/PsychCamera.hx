package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychCamera {
    // ---- 字段（成员表实证，7 个）----
    public var update:Dynamic;
    public var updateFollowDelta:Dynamic;
    public var updateFlashSpritePosition:Dynamic;
    public var set_followLerp:Dynamic;
    public var setRotationOffset:Dynamic;
    public var fixUpdate:Dynamic;
    public var destroy:Dynamic;

    public function destroy():Dynamic {
        throw new haxe.Exception("TODO backend.PsychCamera.destroy");
    }
    public function fixUpdate():Dynamic {
        throw new haxe.Exception("TODO backend.PsychCamera.fixUpdate");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO backend.PsychCamera.new");
    }
    public function setRotationOffset():Dynamic {
        throw new haxe.Exception("TODO backend.PsychCamera.setRotationOffset");
    }
    override function set_followLerp(value:Float)
    	{
    		return followLerp = value;
    	}
    override public function update(elapsed:Float):Void
    	{
    		// follow the target, if there is one
    		if (target != null)
    		{
    			updateFollowDelta(elapsed);
    		}

    		updateScroll();
    		updateFlash(elapsed);
    		updateFade(elapsed);

    		flashSprite.filters = filtersEnabled ? filters : null;

    		updateFlashSpritePosition();
    		updateShake(elapsed);
    	}
    public function updateFlashSpritePosition():Dynamic {
        throw new haxe.Exception("TODO backend.PsychCamera.updateFlashSpritePosition");
    }
    public function updateFollowDelta(?elapsed:Float = 0):Void
    	{
    		// Either follow the object closely,
    		// or double check our deadzone and update accordingly.
    		if (deadzone == null)
    		{
    			target.getMidpoint(_point);
    			_point.addPoint(targetOffset);
    			_scrollTarget.set(_point.x - width * 0.5, _point.y - height * 0.5);
    		}
    		else
    		{
    			var edge:Float;
    			var targetX:Float = target.x + targetOffset.x;
    			var targetY:Float = target.y + targetOffset.y;

    			if (style == SCREEN_BY_SCREEN)
    			{
    				if (targetX >= viewRight)
    				{
    					_scrollTarget.x += viewWidth;
    				}
    				else if (targetX + target.width < viewLeft)
    				{
    					_scrollTarget.x -= viewWidth;
    				}

    				if (targetY >= viewBottom)
    				{
    					_scrollTarget.y += viewHeight;
    				}
    				else if (targetY + target.height < viewTop)
    				{
    					_scrollTarget.y -= viewHeight;
    				}

    				// without this we see weird behavior when switching to SCREEN_BY_SCREEN at arbitrary scroll positions
    				bindScrollPos(_scrollTarget);
    			}
    			else
    			{
    				edge = targetX - deadzone.x;
    				if (_scrollTarget.x > edge)
    				{
    					_scrollTarget.x = edge;
    				}
    				edge = targetX + target.width - deadzone.x - deadzone.width;
    				if (_scrollTarget.x < edge)
    				{
    					_scrollTarget.x = edge;
    				}

    				edge = targetY - deadzone.y;
    				if (_scrollTarget.y > edge)
    				{
    					_scrollTarget.y = edge;
    				}
    				edge = targetY + target.height - deadzone.y - deadzone.height;
    				if (_scrollTarget.y < edge)
    				{
    					_scrollTarget.y = edge;
    				}
    			}

    			if ((target is FlxSprite))
    			{
    				if (_lastTargetPosition == null)
    				{
    					_lastTargetPosition = FlxPoint.get(target.x, target.y); // Creates this point.
    				}
    				_scrollTarget.x += (target.x - _lastTargetPosition.x) * followLead.x;
    				_scrollTarget.y += (target.y - _lastTargetPosition.y) * followLead.y;

    				_lastTargetPosition.x = target.x;
    				_lastTargetPosition.y = target.y;
    			}
    		}

    		var mult:Float = 1 - Math.exp(-elapsed * followLerp / (1/60));
    		scroll.x += (_scrollTarget.x - scroll.x) * mult;
    		scroll.y += (_scrollTarget.y - scroll.y) * mult;
    		//trace('lerp on this frame: $mult');
    	}
}
