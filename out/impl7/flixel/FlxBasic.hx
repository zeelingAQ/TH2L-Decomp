package flixel;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxBasic {
    // ---- 字段（成员表实证，4 个）----
    public var active:Dynamic;
    public var visible:Dynamic;
    public var alive:Dynamic;
    public var exists:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxBasic.boot");
    }
    public function destroy():Void
    	{
    		if (container != null)
    			container.remove(this);

    		container = null;
    		exists = false;
    		_cameras = null;
    	}
    public function draw():Void
    	{
    		#if FLX_DEBUG
    		visibleCount++;
    		#end
    	}
    function get_camera():FlxCamera
    	{
    		return (_cameras == null || _cameras.length == 0) ? FlxCamera._defaultCameras[0] : _cameras[0];
    	}
    function get_cameras():Array<FlxCamera>
    	{
    		return getCamerasLegacy();
    	}
    public function kill():Void
    	{
    		alive = false;
    		exists = false;
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.FlxBasic.new");
    }
    public function revive():Void
    	{
    		alive = true;
    		exists = true;
    	}
    function set_active(Value:Bool):Bool
    	{
    		return active = Value;
    	}
    function set_alive(Value:Bool):Bool
    	{
    		return alive = Value;
    	}
    function set_camera(Value:FlxCamera):FlxCamera
    	{
    		if (_cameras == null)
    			_cameras = [Value];
    		else
    			_cameras[0] = Value;
    		return Value;
    	}
    function set_cameras(Value:Array<FlxCamera>):Array<FlxCamera>
    	{
    		return _cameras = Value;
    	}
    function set_exists(Value:Bool):Bool
    	{
    		return exists = Value;
    	}
    function set_visible(Value:Bool):Bool
    	{
    		return visible = Value;
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("active", active),
    			LabelValuePair.weak("visible", visible),
    			LabelValuePair.weak("alive", alive),
    			LabelValuePair.weak("exists", exists)
    		]);
    	}
    public function update(elapsed:Float):Void
    	{
    		#if FLX_DEBUG
    		activeCount++;
    		#end
    	}
}
