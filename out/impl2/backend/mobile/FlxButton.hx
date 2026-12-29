package backend.mobile;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxButton {
    // ---- 字段（成员表实证，4 个）----
    public var idleAlpha:Dynamic;
    public var pressedAlpha:Dynamic;
    public var idleColor:Dynamic;
    public var pressedColor:Dynamic;

    public function _applyVisuals():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton._applyVisuals");
    }
    public function _clearState():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton._clearState");
    }
    public function _resolveClaimOnPress():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton._resolveClaimOnPress");
    }
    public function _resolveInput():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton._resolveInput");
    }
    public function _resolveSlideIn():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton._resolveSlideIn");
    }
    public function _restoreHitArea():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton._restoreHitArea");
    }
    override public function destroy():Void
    	{
    		label = FlxDestroyUtil.destroy(label);
    		_spriteLabel = null;

    		onUp = FlxDestroyUtil.destroy(onUp);
    		onDown = FlxDestroyUtil.destroy(onDown);
    		onOver = FlxDestroyUtil.destroy(onOver);
    		onOut = FlxDestroyUtil.destroy(onOut);

    		labelOffsets = FlxDestroyUtil.putArray(labelOffsets);

    		labelAlphas = null;
    		currentInput = null;
    		input = null;

    		#if FLX_MOUSE
    		FlxG.stage.removeEventListener(MouseEvent.MOUSE_UP, onUpEventListener);
    		#end

    		super.destroy();
    	}
    public function get_alphaHeld():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.get_alphaHeld");
    }
    public function get_alphaIdle():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.get_alphaIdle");
    }
    public function makeGraphic():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.makeGraphic");
    }
    public function new(X:Float = 0, Y:Float = 0, ?Text:String, ?OnClick:Void->Void)
    	{
    		super(X, Y, OnClick);

    		for (point in labelOffsets)
    			point.set(point.x, point.y + 3);

    		initLabel(Text);
    	}
    public function setNormalGraphic():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.setNormalGraphic");
    }
    public function setPressedGraphic():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.setPressedGraphic");
    }
    public function set_alphaHeld():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.set_alphaHeld");
    }
    public function set_alphaIdle():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.set_alphaIdle");
    }
    public function set_idleAlpha():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.set_idleAlpha");
    }
    public function set_idleColor():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.set_idleColor");
    }
    public function set_pressedAlpha():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.set_pressedAlpha");
    }
    public function set_pressedColor():Dynamic {
        throw new haxe.Exception("TODO backend.mobile.FlxButton.set_pressedColor");
    }
    override public function update(elapsed:Float):Void
    	{
    		super.update(elapsed);

    		if (visible)
    		{
    			// Update the button, but only if at least either mouse or touches are enabled
    			#if FLX_POINTER_INPUT
    			updateButton();
    			#end

    			// Trigger the animation only if the button's input status changes.
    			if (lastStatus != status)
    			{
    				updateStatusAnimation();
    				lastStatus = status;
    			}
    		}

    		input.update();
    	}
}
