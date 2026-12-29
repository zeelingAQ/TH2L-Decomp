package flixel.tweens.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Motion {

    override public function destroy():Void
    	{
    		this.destroy();
    		_object = null;
    	}
    function isTweenOf(object:Dynamic, ?field:String):Bool
    	{
    		return _object == object
    			&& (field == null || field == "x" || field == "y");
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.tweens.motion.Motion.new");
    }
    function onEnd():Void
    	{
    		_object.immovable = _wasObjectImmovable;
    		this.onEnd();
    	}
    function postUpdate():Void
    	{
    		if (_object != null)
    		{
    			_object.setPosition(x, y);
    		}
    	}
    public function setObject(object:FlxObject):Motion
    	{
    		_object = object;
    		_wasObjectImmovable = _object.immovable;
    		_object.immovable = true;
    		return this;
    	}
    function update(elapsed:Float):Void
    	{
    		this.update(elapsed);
    		postUpdate();
    	}
}
