package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class SampleDataEvent {

    @:noCompletion private function __init():Void
    	{
    		this.__init();
    		data = new ByteArray();
    		data.endian = Endian.LITTLE_ENDIAN;
    		position = 0.0;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.SampleDataEvent.boot");
    }
    public function clone():SampleDataEvent
    	{
    		var event = new SampleDataEvent(type, bubbles, cancelable);
    		event.target = target;
    		event.currentTarget = currentTarget;
    		event.eventPhase = eventPhase;
    		event.data = data;
    		event.position = position;
    		return event;
    	}
    private function getBufferSize():Int
    	{
    		var bufferSize:Int = Std.int(data.length / 4 / 2);
    		if (bufferSize > 0)
    		{
    			if (bufferSize >= 2048 && bufferSize <= 8192)
    			{
    				return bufferSize;
    			}
    			else
    			{
    				throw new Error("To be consistent with flash the listener function registered to SampleDataEvent has to provide between 2048 and 8192 samples.");
    			}
    		}
    		return bufferSize;
    	}
    private function getSamples(outputBuffer:ByteArray):Void
    	{
    		var bytesLength:Int = data.length;
    		var tempFloat:Float;
    		data.position = 0;
    		outputBuffer.position = 0;
    		while (data.position < bytesLength)
    		{
    			tempFloat = data.readFloat();
    			leftChannel = Std.int(tempFloat * 32768);
    			outputBuffer.writeShort(leftChannel);
    			tempFloat = data.readFloat();
    			rightChannel = Std.int(tempFloat * 32768);
    			outputBuffer.writeShort(rightChannel);
    		}

    		data.position = 0;
    	}
    public function new(type:String, bubbles:Bool = false, cancelable:Bool = false)
    	{
    		super(type, bubbles, cancelable);

    		data = new ByteArray();
    		data.endian = Endian.LITTLE_ENDIAN;
    		position = 0.0;
    	}
    public function toString():String
    	{
    		return __formatToString("SampleDataEvent", ["type", "bubbles", "cancelable"]);
    	}
}
