package flixel.addons.transition;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TransitionEffect {

    function delayThenFinish():Void
    	{
    		new FlxTimer().start(_finalDelayTime, onFinish); // force one last render call before exiting
    	}
    override public function destroy():Void
    	{
    		super.destroy();
    		finishCallback = null;

    		if (_customCamera != null)
    		{
    			// may already be removed via state switching
    			if (FlxG.cameras.list.contains(_customCamera))
    				FlxG.cameras.remove(_customCamera, true);

    			_customCamera = null;
    		}
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.transition.TransitionEffect.new");
    }
    function onFinish(f:FlxTimer):Void
    	{
    		finished = true;

    		if (finishCallback != null)
    		{
    			var callback = finishCallback;
    			finishCallback = null;
    			callback();
    		}
    	}
    public function setStatus(newStatus:TransitionStatus):Void
    	{
    		// override per subclass
    	}
    public function start(newStatus:TransitionStatus):Void
    	{
    		_started = true;

    		if (newStatus == IN)
    		{
    			_endStatus = FULL;
    		}
    		else
    		{
    			_endStatus = EMPTY;
    		}

    		switch (_data.cameraMode)
    		{
    			case NEW:
    				// create a new camera above everything else
    				_customCamera = new FlxCamera(0, 0, Std.int(_data.region.width), Std.int(_data.region.height));
    				_customCamera.bgColor = 0x0;
    				FlxG.cameras.add(_customCamera, false);
    				camera = _customCamera;
    			case TOP:
    				// get the last added camera so it shows up on top of everything
    				final cams = FlxG.cameras.list;
    				camera = cams[cams.length - 1];
    			case DEFAULT:
    				// do nothing
    		}
    	}
}
