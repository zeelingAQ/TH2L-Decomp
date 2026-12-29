package openfl.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GameInputDevice {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInputDevice.boot");
    }
    public function getCachedSamples(data:ByteArray, append:Bool = false):Int
    	{
    		return 0;
    	}
    public function getControlAt(i:Int):GameInputControl
    	{
    		if (i >= 0 && i < __controls.length)
    		{
    			return __controls[i];
    		}

    		return null;
    	}
    public function get_numControls():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInputDevice.get_numControls");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInputDevice.new");
    }
    public function rumble():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInputDevice.rumble");
    }
    public function set_gamepad():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInputDevice.set_gamepad");
    }
    public function startCachingSamples(numSamples:Int, controls:Vector<String>):Void {}
    public function stopCachingSamples():Dynamic {
        throw new haxe.Exception("TODO openfl.ui.GameInputDevice.stopCachingSamples");
    }
}
