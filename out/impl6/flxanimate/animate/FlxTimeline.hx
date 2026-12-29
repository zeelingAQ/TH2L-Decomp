package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTimeline {
    // ---- 字段（成员表实证，2 个）----
    public var length:Dynamic;
    public var totalFrames:Dynamic;

    public function add(?position:Int = 0, name:EitherType<String, FlxLayer>)
    	{
    		var layer:FlxLayer = null;
    		if (name is String || name == null)
    		{
    			layer = new FlxLayer(name);
    		}
    		else
    		{
    			layer = name;
    		}

    		layer._parent = this;
    		_layers.insert(position, layer);
    		return layer;
    	}
    public function destroy()
    	{
    		for (layer in _layers)
    		{
    			layer.destroy();
    		}
    		_layers = null;
    	}
    public static function fromJSON(timeline:Timeline)
    	{
    		if (timeline == null || timeline.L == null) return null;
    		var layers = [];
    		for (layer in timeline.L)
    		{
    			layers.push(FlxLayer.fromJSON(layer));
    		}

    		return new FlxTimeline(layers);
    	}
    public function get(name:EitherType<String, Int>)
    	{
    		if (name is Int) return _layers[name];

    		for (layer in _layers)
    		{
    			if (layer.name == name) return layer;
    		}

    		return null;
    	}
    public function getList():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxTimeline.getList");
    }
    public function getListNames()
    	{
    		return [for (layer in _layers) layer.name];
    	}
    public function get_length():Dynamic {
        return length;
    }
    public function get_totalFrames():Dynamic {
        return totalFrames;
    }
    public function hide(name:EitherType<String, Int>)
    	{
    		var layer = get(name);
    		var name:String = (name is String) ? name : layer.name;
    		if (layer == null)
    		{
    			FlxG.log.error('There\'s no layer called "$name"!');
    			return;
    		}
    		if (!layer.visible)
    		{
    			FlxG.log.error('The layer called "$name" is already hidden!');
    			return;
    		}
    		layer.hide();
    	}
    public function new(?layers:Array<FlxLayer>)
    	{
    		_layers = (layers != null) ? layers : [];
    		for (layer in _layers)
    			layer._parent = this;
    	}
    public function remove(name:EitherType<String, FlxLayer>)
    	{
    		var layer:FlxLayer = null;
    		if (name is String || name == null)
    		{
    			layer = get(name);
    		}
    		else if (_layers.indexOf(name) != -1)
    		{
    		   layer = name;
    		}
    		if (layer == null)
    		{
    			FlxG.log.error('There\'s no layer called "$name"!');
    			return null;
    		}
    		layer._parent = null;
    		_layers.remove(layer);
    		return layer;
    	}
    public function show(name:EitherType<String, Int>)
    	{
    		var layer = get(name);

    		var name:String = (name is String) ? name : layer.name;
    		if (layer == null)
    		{
    			FlxG.log.error('There\'s no layer called "$name"!');
    			return;
    		}
    		if (layer.visible)
    		{
    			FlxG.log.error('The layer called "$name" is not hidden!');
    			return;
    		}

    		layer.show();
    	}
    public inline function updateRender(elapsed:Float, curFrame:Int, dictionary:Map<String, FlxSymbol>, ?swfRender:Bool = false)
    	{
    		for (layer in _layers)
    		{
    			layer.updateRender(elapsed, curFrame, dictionary, swfRender);
    		}
    	}
}
