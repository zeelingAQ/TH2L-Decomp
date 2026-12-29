package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GameInput {

    public function __getDevice():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.__getDevice");
    }
    public function __onGamepadAxisMove():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.__onGamepadAxisMove");
    }
    public function __onGamepadButtonDown():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.__onGamepadButtonDown");
    }
    public function __onGamepadButtonUp():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.__onGamepadButtonUp");
    }
    public function __onGamepadConnect():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.__onGamepadConnect");
    }
    public function __onGamepadDisconnect():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.__onGamepadDisconnect");
    }
    public function addEventListener():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.addEventListener");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInput.boot");
    }
    public static function getDeviceAt(index:Int):GameInputDevice
    	{
    		if (index >= 0 && index < __deviceList.length)
    		{
    			return __deviceList[index];
    		}

    		return null;
    	}
    public function new()
    	{
    		super();

    		__instances.push(this);
    	}
}
