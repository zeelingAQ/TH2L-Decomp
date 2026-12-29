package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxSymbol {
    // ---- 字段（成员表实证，2 个）----
    public var length:Dynamic;
    public var layers:Dynamic;

    public function addCallbackTo(label:String, callback:Function, ?layer:EitherType<Int, String>)
    	{
    		var label = getFrameLabel(label, layer);
    		if (label == null)
    		{
    			return false;
    		}

    		if (label.callbacks.indexOf(callback) != -1)
    		{
    			FlxG.log.error("this callback already exists!");
    			return false;
    		}
    		label.callbacks.push(callback);
    		return true;
    	}
    public function destroy()
    	{
    		name = "";

    		timeline.destroy();
    	}
    public function fireCallbacks(?frame:Int)
    	{
    		if (frame == null)
    			frame = _curFrame;

    		for (layer in timeline.getList())
    		{
    			for (label in layer._labels.iterator())
    			{
    				if (label.index != frame)
    					continue;

    				label.fireCallbacks();
    			}
    		}
    		if (onCallback != null)
    			onCallback();
    	}
    public function getCallbackFrom(label:String, callback:EitherType<Function, Int>, ?layer:EitherType<Int, String>)
    	{
    		var label = getFrameLabel(name, layer);
    		if (label == null)
    		{
    			return null;
    		}
    		var c:Function = label.callbacks[(callback is Int) ? callback : label.callbacks.indexOf(callback)];
    		return c;
    	}
    public function getElement(index:Int, ?frame:Int = null)
    	{
    		if (frame == null)
    			frame = curFrame;
    		for (layer in timeline.getList())
    		{
    			var keyframe = layer.get(frame);

    			if (keyframe == null) continue;

    			var elements = keyframe.getList();

    			if (elements.length <= 0)
    				continue;

    			if (index > elements.length - 1)
    			{
    				index -= elements.length - 1;
    				continue;
    			}

    			return elements[index];
    		}
    		return null;
    	}
    public function getElementByName(name:String, ?frame:Int = null, ?layer:EitherType<Int, String> = null)
    	{
    		if (frame == null)
    			frame = curFrame;

    		if (layer != null)
    		{
    			var keyframe = timeline.get(layer).get(frame);

    			if (keyframe == null) return null;

    			for (element in keyframe.getList())
    			{
    				if (element.symbol == null)
    					continue;

    				if (element.symbol.name == name || element.symbol.instance == name)
    					return element;
    				else
    					continue;
    			}
    		}
    		else
    		{
    			for (layer in timeline.getList())
    			{
    				var keyframe = layer.get(frame);

    				if (keyframe == null) continue;

    				for (element in keyframe.getList())
    				{
    					if (element.symbol == null)
    						continue;

    					if (element.symbol.name == name || element.symbol.instance == name)
    						return element;
    					else
    						continue;
    				}
    			}
    		}
    		return null;
    	}
    public function getElementIndex(element:FlxElement, ?frame:Int = null)
    	{
    		if (frame == null)
    			frame = curFrame;

    		var list:Int = 0;
    		for (layer in timeline.getList())
    		{
    			var keyframe = layer.get(frame);

    			if (keyframe == null) continue;

    			for (e in keyframe.getList())
    			{
    				if (element == e)
    					return list;

    				list++;
    			}
    		}
    		return -1;
    	}
    public function getFrameLabel(name:String, ?layer:EitherType<Int, String> = null)
    	{
    		var frame:FlxKeyFrame = null;
    		var layers = (layer == null) ? timeline.getList() : [timeline.get(layer)];

    		for (layer in layers)
    		{
    			if (layer == null) continue;

    			var fr = layer.get(name);
    			if (fr != null)
    			{
    				frame = fr;
    				break;
    			}
    		}

    		if (frame == null)
    		{
    			FlxG.log.error('The frame label "$name" does not exist! maybe you misspelled it?');
    		}

    		return frame;
    	}
    public function getFrameLabelNames(?layer:EitherType<Int, String> = null)
    	{
    		var labels = getFrameLabels(layer);
    		var array = [];
    		for (label in labels)
    		{
    			array.push(label.name);
    		}

    		return array;
    	}
    public function getFrameLabels(?layer:EitherType<Int, String> = null)
    	{
    		var array = [];
    		var labels = [];
    		if (layer == null)
    		{
    			for (layer in timeline.getList())
    			{
    				@:privateAccess
    				for (label in layer._labels.iterator())
    				{
    					labels.push(label);
    				}
    			}
    		}
    		else
    		{
    			@:privateAccess
    			for (label in timeline.get(layer)._labels.iterator())
    			{
    				labels.push(label);
    			}
    		}
    		labels.sort((a, b) -> a.index - b.index);
    		for (label in labels)
    		{
    			array.push(label);
    		}

    		return array;
    	}
    public function getNextToFrameLabel(label:String, ?layer:EitherType<Int, String> = null)
    	@:privateAccess {
    		if (layer == null) layer = 0;
    		var label = getFrameLabel(label, layer);
    		if (label == null) return null;

    		var layer = timeline.get(layer);
    		var j = layer._keyframes.indexOf(label);
    		while (j++ < layer._keyframes.length)
    		{
    			var name = layer._keyframes[j].name;
    			//if ([null, label.name].indexOf(layer._keyframes[j].name) == -1)
    			if (name != null && name != label.name)
    				return layer._keyframes[j];
    		}

    		return null;
    	}
    public function get_curFrame():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxSymbol.get_curFrame");
    }
    public function get_layers():Dynamic {
        return layers;
    }
    public function get_length():Dynamic {
        return length;
    }
    public function hideLayer(layer:String)
    	{
    		timeline.hide(layer);
    	}
    public function new(name:String, timeline:FlxTimeline)
    	{
    		curFrame = 0;
    		this.timeline = timeline;
    		timeline._parent = this;

    		this.name = name;

    		activeCount = 0;
    	}
    public function removeAllCallbacksFrom(label:String, ?layer:EitherType<Int, String> = null)
    	{
    		var label = getFrameLabel(label, layer);
    		if (label == null)
    		{
    			return false;
    		}
    		label.removeCallbacks();
    		return true;
    	}
    public function removeCallbackFrom(label:String, callback:EitherType<Function, Int>, ?layer:EitherType<Int, String>)
    	{
    		var label = getFrameLabel(name, layer);
    		if (label == null)
    		{
    			return false;
    		}
    		var callback = (callback is Int) ? label.callbacks[callback] : callback;
    		if (label.callbacks.indexOf(callback) == -1)
    		{
    			FlxG.log.error("this callback doesn't exist!");
    		}
    		label.callbacks.remove(callback);
    		return true;
    	}
    function set_curFrame(value:Int)
    	{
    		return _curFrame = value;
    	}
    public function showLayer(layer:String)
    	{
    		timeline.show(layer);
    	}
    public function swapElements(oldElement:FlxElement, newElement:FlxElement, ?frame:Int = null)
    	{
    		if (frame == null)
    			frame = curFrame;

    		var index = getElementIndex(oldElement);

    		if (index == -1)
    		{
    			FlxG.log.error("oldElement doesnt exist in this symbol!");
    			return;
    		}
    		var oldElement = getElement(index);
    		oldElement = newElement;
    	}
    public inline function updateRender(elapsed:Float, curFrame:Int, dictionary:Map<String, FlxSymbol>, ?swfRender:Bool = false)
    	{
    		timeline.updateRender(elapsed, curFrame, dictionary, swfRender);
    	}
}
