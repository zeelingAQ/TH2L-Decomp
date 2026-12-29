package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSubState {
    // ---- 字段（成员表实证，5 个）----
    public var draw:Dynamic;
    public var destroy:Dynamic;
    public var close:Dynamic;
    public var get_bgColor:Dynamic;
    public var set_bgColor:Dynamic;

    public function close():Void
    	{
    		if (_parentState != null && _parentState.subState == this)
    			_parentState.closeSubState();
    	}
    override public function destroy():Void
    	{
    		super.destroy();
    		closeCallback = null;
    		openCallback = null;
    		_parentState = null;
    		_bgSprite = FlxDestroyUtil.destroy(_bgSprite);
    	}
    override public function draw():Void
    	{
    		// Draw background
    		if (FlxG.renderBlit)
    		{
    			for (camera in getCamerasLegacy())
    			{
    				camera.fill(bgColor);
    			}
    		}
    		else // FlxG.renderTile
    		{
    			if (_bgSprite != null && _bgSprite.visible)
    			{
    				_bgSprite.cameras = getCameras();
    				_bgSprite.draw();
    			}
    		}

    		// Now draw all children
    		super.draw();
    	}
    override inline function get_bgColor():FlxColor
    	{
    		return _bgColor;
    	}
    public function new(bgColor = FlxColor.TRANSPARENT)
    	{
    		super();
    		closeCallback = null;
    		openCallback = null;

    		if (FlxG.renderTile)
    		{
    			_bgSprite = new FlxBGSprite();
    		}
    		this.bgColor = bgColor;
    	}
    override function set_bgColor(value:FlxColor):FlxColor
    	{
    		if (FlxG.renderTile && _bgSprite != null)
    		{
    			_bgSprite.alpha = value.alphaFloat;
    			_bgSprite.visible = _bgSprite.alpha > 0;
    			_bgSprite.color = value.rgb;
    		}

    		return _bgColor = value;
    	}
}
