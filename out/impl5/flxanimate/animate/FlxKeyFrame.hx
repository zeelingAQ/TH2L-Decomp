package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxKeyFrame {
    // ---- 字段（成员表实证，6 个）----
    public var name:Dynamic;
    public var classicTween:Dynamic;
    public var index:Dynamic;
    public var duration:Dynamic;
    public var colorEffect:Dynamic;
    public var filters:Dynamic;

    public function add(element:EitherType<FlxElement, Function>)
    	{
    		if (element is FlxElement)
    		{
    			var element:FlxElement = element;
    			if (element == null)
    			{
    				FlxG.log.error("this element is null!");
    				return null;
    			}
    			element._parent = this;
    			_elements.push(element);
    		}
    		else
    		{
    			if (element == null)
    			{
    				FlxG.log.error("this callback is null!");
    				return null;
    			}
    			callbacks.push(element);
    		}

    		return element;
    	}
    public function clone()
    	{
    		var keyframe = new FlxKeyFrame(duration, _elements, colorEffect, name);
    		keyframe.callbacks = callbacks;
    		return keyframe;
    	}
    public function destroy()
    	{
    		_parent = null;
    		name = null;
    		index = 0;
    		duration = 0;
    		callbacks = null;
    		colorEffect = null;
    		for (element in _elements)
    		{
    			element.destroy();
    		}
    	}
    public function fireCallbacks()
    	{
    		var i = 0;
    		while (i < callbacks.length)
    		{
    			callbacks[i]();
    			i++;
    		}
    	}
    public static function fromJSON(frame:Frame)
    	{
    		if (frame == null) return null;

    		var keyframe = new FlxKeyFrame(frame.I, frame.DU, frame.N);
    		keyframe.colorEffect = AnimationData.fromColorJson(frame.C);

    		if (frame.E != null)
    		{
    			for (element in frame.E)
    			{
    				keyframe.add(FlxElement.fromJSON(element));
    			}
    		}
    		keyframe.filters = AnimationData.fromFilterJson(frame.F);

    		return keyframe;
    	}
    public function get(element:Int)
    	{
    		return _elements[element];
    	}
    public function getFrameIndices():Array<Int> {
    		return [for (i in index...(index + duration)) i];
    	}
    public function getList():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxKeyFrame.getList");
    }
    public function new(index:Int, ?duration:Int = 1, ?elements:Array<FlxElement> = null, ?colorEffect:FlxColorEffect = null, ?name:String = null)
    	{
    		this.index = index;
    		this.duration = duration;

    		this.name = name;
    		_elements = (elements == null) ? [] : elements;
    		this.colorEffect = colorEffect;
    		callbacks = [];
    		_bitmapMatrix = new FlxMatrix();
    	}
    public function remove(element:EitherType<FlxElement, Function>)
    	{
    		if (element == null) return null;

    		if (element is FlxElement)
    		{
    			if (element == null || !_elements.remove(element))
    			{
    				FlxG.log.error("this element doesn't exist!");
    				return null;
    			}
    		}
    		else
    		{
    			if (element == null || !callbacks.remove(element))
    			{
    				FlxG.log.error("this callback doesn't exist!");
    				return null;
    			}
    		}
    		return element;
    	}
    public function removeCallbacks():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxKeyFrame.removeCallbacks");
    }
    public function set_classicTween(v:Dynamic):Dynamic {
        return classicTween = v;
    }
    public function set_colorEffect(v:Dynamic):Dynamic {
        return colorEffect = v;
    }
    public function set_duration(v:Dynamic):Dynamic {
        return duration = v;
    }
    public function set_filters(v:Dynamic):Dynamic {
        return filters = v;
    }
    public function set_index(v:Dynamic):Dynamic {
        return index = v;
    }
    public function set_name(v:Dynamic):Dynamic {
        return name = v;
    }
    public function toString()
    	{
    		return '{index: $index, duration: $duration}';
    	}
    public function update(frame:Int)
    	{
    		if (filters == null || filters.length == 0 || _renderDirty) return;

    		for (filter in filters)
    		{
    			@:privateAccess
    			if (filter.__renderDirty)
    			{
    				_renderDirty = true;
    				return;
    			}
    		}
    	}
    public function updateRender(elapsed:Float, curFrame:Int, dictionary:Map<String, FlxSymbol>, ?swfRender:Bool = false)
    	{
    		var curFrame = curFrame - index;

    		update(curFrame);

    		for (element in _elements)
    		{
    			element.updateRender(elapsed, curFrame, dictionary);
    		}
    	}
}
