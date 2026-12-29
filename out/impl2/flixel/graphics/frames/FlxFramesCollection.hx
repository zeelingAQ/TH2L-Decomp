package flixel.graphics.frames;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxFramesCollection {
    // ---- 字段（成员表实证，23 个）----
    public var getByName:Dynamic;
    public var exists:Dynamic;
    public var getByIndex:Dynamic;
    public var getIndexByName:Dynamic;
    public var getFrameIndex:Dynamic;
    public var destroy:Dynamic;
    public var addEmptyFrame:Dynamic;
    public var addSpriteSheetFrame:Dynamic;
    public var addAtlasFrame:Dynamic;
    public var getAllByPrefix:Dynamic;
    public var forEachByPrefix:Dynamic;
    public var setFrameOffset:Dynamic;
    public var addFrameOffset:Dynamic;
    public var setFramesOffsetByPrefix:Dynamic;
    public var addFramesOffsetByPrefix:Dynamic;
    public var setFrameDuration:Dynamic;
    public var checkFrame:Dynamic;
    public var pushFrame:Dynamic;
    public var addBorder:Dynamic;
    public var toString:Dynamic;
    public var get_numFrames:Dynamic;
    public var get_framesHash:Dynamic;
    public var set_framesHash:Dynamic;

    public function addAtlasFrame(frame:FlxRect, sourceSize:FlxPoint, offset:FlxPoint, ?name:String, angle:FlxFrameAngle = 0, flipX = false, flipY = false,
    			duration = 0.0):FlxFrame
    	{
    		if (name != null && exists(name))
    			return getByName(name);

    		var texFrame:FlxFrame = new FlxFrame(parent, angle, flipX, flipY, duration);
    		texFrame.name = name;
    		texFrame.sourceSize.set(sourceSize.x, sourceSize.y);
    		texFrame.offset.set(offset.x, offset.y);
    		texFrame.frame = checkFrame(frame, name);

    		sourceSize = FlxDestroyUtil.put(sourceSize);
    		offset = FlxDestroyUtil.put(offset);

    		return pushFrame(texFrame);
    	}
    public function addBorder(border:FlxPoint):FlxFramesCollection
    	{
    		throw "To be overriden in subclasses";
    		return null;
    	}
    public function addEmptyFrame(size:FlxRect):FlxFrame
    	{
    		var frame = new FlxFrame(parent);
    		frame.type = FlxFrameType.EMPTY;
    		frame.frame = FlxRect.get();
    		frame.sourceSize.set(size.width, size.height);
    		frames.push(frame);
    		return frame;
    	}
    public function addFrameOffset(name:String, offsetX:Float, offsetY:Float)
    	{
    		if (exists(name))
    			getByName(name).offset.add(offsetX, offsetY);
    		else
    			FlxG.log.warn('No frame called $name');
    	}
    public function addFramesOffsetByPrefix(prefix:String, offsetX:Float, offsetY:Float, warnIfEmpty = true)
    	{
    		forEachByPrefix(prefix, (frame)->{ frame.offset.add(offsetX, offsetY); }, warnIfEmpty);
    	}
    public function addSpriteSheetFrame(region:FlxRect):FlxFrame
    	{
    		// Ensure region not a weak rect
    		region = FlxRect.get().copyFrom(region);
    		final frame = new FlxFrame(parent);
    		frame.frame = checkFrame(region);
    		frame.sourceSize.set(region.width, region.height);
    		frame.offset.set(0, 0);
    		return pushFrame(frame);
    	}
    function checkFrame(frame:FlxRect, ?name:String):FlxRect
    	{
    		var x:Float = FlxMath.bound(frame.x, 0, parent.width);
    		var y:Float = FlxMath.bound(frame.y, 0, parent.height);

    		var r:Float = FlxMath.bound(frame.right, 0, parent.width);
    		var b:Float = FlxMath.bound(frame.bottom, 0, parent.height);

    		frame.set(x, y, r - x, b - y);

    		if (frame.width <= 0 || frame.height <= 0)
    			FlxG.log.warn("The frame " + name + " has incorrect data and results in an image with the size of (0, 0)");

    		return frame;
    	}
    public function destroy():Void
    	{
    		frames = FlxDestroyUtil.destroyArray(frames);
    		border = FlxDestroyUtil.put(border);
    		framesByName = null;
    		parent = null;
    		type = null;
    	}
    public inline function exists(name:String):Bool
    	{
    		return framesByName.exists(name);
    	}
    public inline function forEachByPrefix(prefix:String, func:(FlxFrame)->Void, warnIfEmpty = true, ?warningMsg:String)
    	{
    		var warn = warnIfEmpty;
    		for (name => frame in framesByName)
    		{
    			if (name.indexOf(prefix) == 0)
    			{
    				warn = false;
    				func(frame);
    			}
    		}

    		if (warn)
    			FlxG.log.warn(warningMsg != null ? warningMsg : 'no frames found with the prefix "$prefix"');
    	}
    public function getAllByPrefix(prefix:String)
    	{
    		final list = new Array<FlxFrame>();
    		forEachByPrefix(prefix, (frame)->list.push(frame), false);
    		return list;
    	}
    public inline function getByIndex(index:Int):FlxFrame
    	{
    		return frames[index];
    	}
    public inline function getByName(name:String):FlxFrame
    	{
    		return framesByName.get(name);
    	}
    public inline function getFrameIndex(frame:FlxFrame):Int
    	{
    		return frames.indexOf(frame);
    	}
    public function getIndexByName(name:String):Int
    	{
    		for (i in 0...frames.length)
    		{
    			if (frames[i].name == name)
    				return i;
    		}

    		return -1;
    	}
    inline function get_framesHash()
    	{
    		return framesByName;
    	}
    inline function get_numFrames():Int
    	{
    		return frames.length;
    	}
    public function new(parent:FlxGraphic, ?type:FlxFrameCollectionType, ?border:FlxPoint)
    	{
    		this.parent = parent;
    		this.type = type;
    		this.border = (border == null) ? FlxPoint.get() : border;
    		frames = [];
    		framesByName = new Map<String, FlxFrame>();

    		if (parent != null)
    			parent.addFrameCollection(this);
    	}
    public function pushFrame(frameObj:FlxFrame, overwriteHash = false):FlxFrame
    	{
    		final name:String = frameObj.name;
    		if (name != null && exists(name) && !overwriteHash)
    			return getByName(name);

    		frames.push(frameObj);
    		frameObj.cacheFrameMatrix();

    		if (name != null)
    			framesByName.set(name, frameObj);

    		return frameObj;
    	}
    public function setFrameDuration(name:String, duration:Float)
    	{
    		if (exists(name))
    			getByName(name).duration = duration;
    		else
    			FlxG.log.warn('No frame called $name');
    	}
    public function setFrameOffset(name:String, offsetX:Float, offsetY:Float)
    	{
    		if (exists(name))
    			getByName(name).offset.set(offsetX, offsetY);
    		else
    			FlxG.log.warn('No frame called $name');
    	}
    public function setFramesOffsetByPrefix(prefix:String, offsetX:Float, offsetY:Float, warnIfEmpty = true)
    	{
    		forEachByPrefix(prefix, (frame)->{ frame.offset.set(offsetX, offsetY); }, warnIfEmpty);
    	}
    inline function set_framesHash(value)
    	{
    		return framesByName = value;
    	}
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([LabelValuePair.weak("frames", frames), LabelValuePair.weak("type", type)]);
    	}
}
