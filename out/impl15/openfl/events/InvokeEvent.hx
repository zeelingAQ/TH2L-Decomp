package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class InvokeEvent {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.InvokeEvent.boot");
    }
    override public function clone():InvokeEvent
    	{
    		return new InvokeEvent(type, bubbles, cancelable, currentDirectory, arguments, reason);
    	}
    public function new(type:EventType<InvokeEvent>, bubbles:Bool = false, cancelable:Bool = false, ?dir:File, ?argv:Array<Dynamic>,
    			reason:InvokeEventReason = STANDARD)
    	{
    		super(type, bubbles, cancelable);
    		this.currentDirectory = dir;
    		var stringArgs:Array<String> = [];
    		for (arg in argv)
    		{
    			stringArgs.push(Std.string(arg));
    		}
    		this.arguments = stringArgs;
    		this.reason = reason;
    	}
}
