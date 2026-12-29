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
    private function get_numControls():Int;
    	private function get_sampleInterval():Int;
    	private function set_enabled(value:Bool):Bool;
    	private function set_sampleInterval(value:Int):Int;
    	#end
    }
    #else
    typedef GameInputDevice = openfl.ui.GameInputDevice;
    #end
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
    public function startCachingSamples(numSamples:Int, controls:Vector<String>):Void {}
}
