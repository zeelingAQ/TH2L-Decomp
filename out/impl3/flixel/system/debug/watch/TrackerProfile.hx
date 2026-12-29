package flixel.system.debug.watch;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TrackerProfile {

    public function new(Profile:TrackerProfile, ObjectOrClass:Dynamic, ?WindowTitle:String)
    	{
    		super(true);

    		initProfiles();
    		_object = ObjectOrClass;
    		objectsBeingTracked.push(_object);

    		initWatchEntries(Profile);

    		_title.text = (WindowTitle == null) ? FlxStringUtil.getClassName(_object, true) : WindowTitle;
    		visible = true;

    		resize(200, entriesContainer.height + 30);

    		// Small x and y offset
    		x = _numTrackerWindows * 80;
    		y = _numTrackerWindows * 25 + 20;
    		_numTrackerWindows++;

    		FlxG.signals.preStateSwitch.add(close);
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("variables", variables),
    			LabelValuePair.weak("extensions", extensions)
    		]);
    	}
}
