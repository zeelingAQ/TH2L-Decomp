package openfl.events;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileListEvent {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.events.FileListEvent.boot");
    }
    override public function clone():Event
    	{
    		return new FileListEvent(type, files, bubbles, cancelable);
    	}
    public function new(type:String, files:Array<File>, bubbles:Bool = false, cancelable:Bool = false)
    	{
    		super(type, bubbles, cancelable);
    		this.files = files;
    	}
}
