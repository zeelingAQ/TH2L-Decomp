package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxMetaData {

    public function destroy()
    	{
    		isPlaying = false;
    		curFrame = 0;
    		framerate = 0;
    		_tick = 0;
    		buttonMap = null;
    		animsMap = null;
    		curInstance = FlxDestroyUtil.destroy(curInstance);
    		stageInstance = FlxDestroyUtil.destroy(stageInstance);
    		metadata = FlxDestroyUtil.destroy(metadata);
    		swfRender = false;
    		_parent = null;
    		for (symbol in symbolDictionary.iterator())
    		{
    			symbol.destroy();
    		}
    		symbolDictionary = null;
    	}
    public function new(parent:FlxAnimate, ?coolParsed:AnimAtlas)
    	{
    		_tick = 0;
    		_parent = parent;
    		isPlaying = false;
    		if (coolParsed != null) _loadAtlas(coolParsed);
    	}
}
