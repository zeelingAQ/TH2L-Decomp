package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Joystick {
    // ---- 字段（成员表实证，6 个）----
    public var get_guid:Dynamic;
    public var get_name:Dynamic;
    public var get_numAxes:Dynamic;
    public var get_numButtons:Dynamic;
    public var get_numHats:Dynamic;
    public var get_numTrackballs:Dynamic;

    public function __connect():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.__connect");
    }
    public function __disconnect():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.__disconnect");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.boot");
    }
    public function get_guid():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.get_guid");
    }
    public function get_name():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.get_name");
    }
    public function get_numAxes():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.get_numAxes");
    }
    public function get_numButtons():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.get_numButtons");
    }
    public function get_numHats():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.get_numHats");
    }
    public function get_numTrackballs():Dynamic {
        throw new haxe.Exception("TODO lime.ui.Joystick.get_numTrackballs");
    }
    public function new(id:Int)
    	{
    		this.id = id;
    		connected = true;
    	}
}
