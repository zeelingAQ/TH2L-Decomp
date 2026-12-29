package flixel.tweens.motion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Motion {
    // ---- 字段（成员表实证，6 个）----
    public var destroy:Dynamic;
    public var setObject:Dynamic;
    public var update:Dynamic;
    public var onEnd:Dynamic;
    public var postUpdate:Dynamic;
    public var isTweenOf:Dynamic;

    override public function destroy():Void
    	{
    		super.destroy();
    		_object = null;
    	}
    override function isTweenOf(object:Dynamic, ?field:String):Bool
    	{
    		return _object == object
    			&& (field == null || field == "x" || field == "y");
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO flixel.tweens.motion.Motion.new");
    }
    override function onEnd():Void
    	{
    		_object.immovable = _wasObjectImmovable;
    		super.onEnd();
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
    override function update(elapsed:Float):Void
    	{
    		super.update(elapsed);
    		postUpdate();
    	}
}
