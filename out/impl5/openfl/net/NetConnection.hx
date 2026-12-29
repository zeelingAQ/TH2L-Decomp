package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class NetConnection {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetConnection.boot");
    }
    public function connect(command:String, p1 = null, p2 = null, p3 = null, p4 = null, p5 = null):Void
    	{
    		if (command != null)
    		{
    			throw "Error: Can only connect in \"HTTP streaming\" mode";
    		}

    		__connected = true;
    		this.dispatchEvent(new NetStatusEvent(NetStatusEvent.NET_STATUS, false, true, {code: NetConnection.CONNECT_SUCCESS}));
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO openfl.net.NetConnection.new");
    }
}
