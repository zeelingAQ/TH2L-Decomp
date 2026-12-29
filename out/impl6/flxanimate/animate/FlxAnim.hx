package flxanimate.animate;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAnim {
    // ---- 字段（成员表实证，3 个）----
    public var curSymbol:Dynamic;
    public var finished:Dynamic;
    public var framerate:Dynamic;

    function _loadAtlas(animationFile:AnimAtlas)
    	{
    		symbolDictionary = [];
    		library = new FlxSymbolDictionary();
    		library._parent = this;
    		stageInstance = null;

    		if (animationFile == null) return;

    		var bta = animationFile.MD.V != null;

    		if (!bta)
    			library.fromJSON(animationFile);
    		else
    			library.fromJSONEx(animationFile);

    		symbolDictionary = library.getList();

    		library.frames = _parent.frames;

    		stageInstance = (animationFile.AN.STI != null) ? ((!bta) ? FlxElement.fromJSON(cast animationFile.AN.STI) : FlxElement.fromJSONEx(cast animationFile.AN.STI)) : new FlxElement(new SymbolParameters(animationFile.AN.SN));


    		curInstance = stageInstance;


    		curFrame = stageInstance.symbol.firstFrame;

    		_parent.origin.copyFrom(stageInstance.symbol.transformationPoint);
    		metadata = new FlxMetaData(animationFile.AN.N, animationFile.MD.FRT);
    		framerate = metadata.frameRate;
    		if (bta)
    			metadata.version = animationFile.MD.V;
    	}
    public function addByAnimIndices(Name:String, Indices:Array<Int>, FrameRate:Float = 0)
    	{
    		addBySymbolIndices(Name, stageInstance.symbol.name, Indices, FrameRate, stageInstance.symbol.loop == Loop, 0,0);
    	}
    public function addByCustomTimeline(Name:String, Timeline:FlxTimeline, FrameRate:Float = 0, Looped:Bool = true):Void
    	{
    		symbolDictionary.set(Name, new FlxSymbol(haxe.io.Path.withoutDirectory(Name), Timeline));
    		var params = new FlxElement(new SymbolParameters((Looped) ? Loop : PlayOnce));
    		animsMap.set(Name, {instance: params, frameRate: FrameRate});
    	}
    public function addByFrameLabel(Name:String, FrameLabel:String, FrameRate:Float = 0, Looped:Bool = true, X:Float = 0, Y:Float = 0) {
    		var keyFrame = getFrameLabel(FrameLabel);
    		addBySymbolIndices(Name, stageInstance.symbol.name, keyFrame.getFrameIndices(), FrameRate, Looped, X, Y);
    	}
    public function addBySymbol(Name:String, SymbolName:String, FrameRate:Float = 0, Looped:Bool = true, X:Float = 0, Y:Float = 0)
    	{
    		if (symbolDictionary == null)
    		{
    			return;
    		}
    		var params = new FlxElement(new SymbolParameters((Looped) ? Loop : PlayOnce), new FlxMatrix(1,0,0,1,X,Y));
    		for (name in symbolDictionary.keys())
    		{
    			if (startsWith(name, SymbolName))
    			{
    				params.symbol.name = name;
    				break;
    			}
    		}
    		if (params.symbol.name != null)
    			animsMap.set(Name, {instance: params, frameRate: FrameRate});
    		else
    			FlxG.log.error('No symbol was found with the name $SymbolName!');
    	}
    public function addBySymbolIndices(Name:String, SymbolName:String, Indices:Array<Int>, FrameRate:Float = 0, Looped:Bool = true, X:Float = 0, Y:Float = 0)
    	{
    		if (symbolDictionary == null)
    		{
    			return;
    		}
    		if (!symbolDictionary.exists(SymbolName))
    		{
    			FlxG.log.error('$SymbolName does not exist as a symbol! maybe you misspelled it?');
    			return;
    		}
    		var params = new FlxElement(new SymbolParameters((Looped) ? Loop : PlayOnce), new FlxMatrix(1,0,0,1,X,Y));
    		var timeline = new FlxTimeline();
    		timeline.add("Layer 1");

    		for (index in 0...Indices.length)
    		{
    			var i = Indices[index];
    			var keyframe = new FlxKeyFrame(index);


    			var params = new SymbolParameters(SymbolName, params.symbol.loop);
    			params.firstFrame = i;
    			keyframe.add(new FlxElement(params));
    			timeline.get(0).add(keyframe);
    		}
    		var symbol = new FlxSymbol(Name, timeline);
    		params.symbol.name = symbol.name;

    		symbolDictionary.set(symbol.name, symbol);


    		animsMap.set(Name, {instance: params, frameRate: FrameRate});
    	}
    public function addCallbackTo(label:String, callback:()->Void):Bool
    	{
    		return curSymbol.addCallbackTo(label, callback);
    	}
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
    public function finish()
    	{
    		stop();

    		if (!reversed)
    			curFrame = length - 1;
    	}
    public function getByInstance(instance:String, ?frame:Int = null, ?layer:EitherType<String, Int>)
    	{
    		if (frame == null) frame = curFrame;


    		var symbol:FlxSymbol = null;

    		var layers = (layer == null) ? curSymbol.timeline.getList() : [curSymbol.timeline.get(layer)];

    		for (layer in layers)
    		{
    			if (layer == null) continue;
    			var elements = layer.get(frame);

    			if (elements == null) continue;

    			for (element in elements.getList())
    			{
    				if (element.symbol == null) continue;
    				if (element.symbol.instance != "" && element.symbol.instance == instance)
    				{
    					return symbolDictionary.get(element.symbol.name);
    				}
    			}
    		}

    		FlxG.log.error("This instance doesn't exist! Have you checked if the layer exists or the instance isn't misspelled?");
    		return null;
    	}
    public function getByName(name:String):SymbolStuff
    	{
    		return animsMap.get(name);
    	}
    public function getFrameLabel(name:String, ?layer:EitherType<Int, String>):FlxKeyFrame
    	{
    		return curSymbol.getFrameLabel(name, layer);
    	}
    public function getFrameLabels(?layer:EitherType<Int, String>):Array<FlxKeyFrame>
    	{
    		return curSymbol.getFrameLabels(layer);
    	}
    public function getNextToFrameLabel(name:String):Null<String>
    	{
    		return curSymbol.getNextToFrameLabel(name).name;
    	}
    function get_curFrame()
    	{
    		return (curSymbol != null) ? curSymbol.curFrame : 0;
    	}
    public function get_curSymbol():Dynamic {
        return curSymbol;
    }
    public function get_finished():Dynamic {
        return finished;
    }
    public function get_length():Int
    	{
    		return (curSymbol != null) ? curSymbol.length : 0;
    	}
    function get_loopType():Loop
    	{
    		return curInstance.symbol.loop;
    	}
    function get_reversed():Bool
    	{
    		return curInstance.symbol.reverse;
    	}
    function get_symbolType():SymbolT
    	{
    		return curInstance.symbol.type;
    	}
    public function goToFrameLabel(name:String, ?layer:EitherType<Int, String>):Void
    	{
    		pause();

    		var label = getFrameLabel(name, layer);


    		if (label != null)
    			curFrame = label.index;

    		resume();
    	}
    public function new(parent:FlxAnimate, ?coolParsed:AnimAtlas)
    	{
    		_tick = 0;
    		_parent = parent;
    		isPlaying = false;
    		if (coolParsed != null) _loadAtlas(coolParsed);
    	}
    public function pause():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxAnim.pause");
    }
    public function play(?Name:String = "", ?Force:Bool = false, ?Reverse:Bool = false, ?Frame:Int = 0)
    	{
    		pause();

    		Force = (Force || finished);

    		if (Name != "")
    		{
    			if (!animsMap.exists(Name))
    			{
    				if (Name == metadata.name)
    					curInstance = stageInstance;
    				else if (symbolDictionary.exists(Name))
    				{
    					curInstance.symbol.reset();
    					curInstance.symbol.name = Name;
    				}
    				else
    					FlxG.log.error('There\'s no animation called $Name!');
    			}
    			else
    			{
    				var curThing = animsMap.get(Name);

    				framerate = (curThing.frameRate == 0) ? metadata.frameRate : curThing.frameRate;

    				Force = (Force || curInstance != curThing.instance);

    				curInstance = curThing.instance;
    			}
    		}


    		if (Force)
    			curFrame = (Reverse) ? Frame - length : Frame;

    		reversed = Reverse;



    		resume();

    		curSymbol.fireCallbacks();
    	}
    public function playElement(element:FlxElement, ?Force:Bool = false, ?Reverse:Bool = false, ?Frame:Int = 0)
    	{
    		if (finished || curInstance != element)
    			Force = true;

    		if (curInstance == element && !Force) return;

    		pause();

    		if (element != null)
    			curInstance = element;
    		else
    		{
    			curInstance = stageInstance;
    		}

    		if (Force)
    			curFrame = (!Reverse) ? Frame : length - 1 - Frame;

    		resume();
    	}
    public function removeAllCallbacksFrom(label:String):Bool
    	{
    		return curSymbol.removeAllCallbacksFrom(label);
    	}
    public function removeCallbackFrom(label:String, callback:()->Void):Bool
    	{
    		return curSymbol.removeCallbackFrom(label, callback);
    	}
    public function resume():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxAnim.resume");
    }
    function setSymbols(Anim:AnimAtlas)
    	{

    		symbolDictionary.set(Anim.AN.SN, new FlxSymbol(haxe.io.Path.withoutDirectory(Anim.AN.SN), FlxTimeline.fromJSON(Anim.AN.TL)));

    		if (Anim.SD != null)
    		{
    			for (symbol in Anim.SD.S)
    			{
    				symbolDictionary.set(symbol.SN, new FlxSymbol(haxe.io.Path.withoutDirectory(symbol.SN), FlxTimeline.fromJSON(symbol.TL)));
    			}
    		}
    	}
    function set_curFrame(Value:Int)
    	{
    		if (curSymbol == null)
    			return 0;

    		curSymbol.curFrame = switch (loopType)
    		{
    			case Loop: (Value < 0) ? curSymbol.length - 1 : Value % curSymbol.length;
    			case PlayOnce: cast FlxMath.bound(Value, 0, curSymbol.length - 1);
    			case _: Value;
    		}

    		if (symbolType == MovieClip && !swfRender)
    			curSymbol.curFrame = 0;


    		return curSymbol.curFrame;
    	}
    public function set_framerate(v:Dynamic):Dynamic {
        return framerate = v;
    }
    function set_loopType(type:Loop):Loop
    	{
    		return curInstance.symbol.loop = type;
    	}
    function set_reversed(value:Bool):Bool
    	{
    		if (curInstance != null)
    			return curInstance.symbol.reverse = value;
    		else
    			return value;
    	}
    function set_symbolType(type:SymbolT):SymbolT
    	{
    		return curInstance.symbol.type = type;
    	}
    function startsWith(reference:String, string:String):Bool
    	{
    		if (StringTools.endsWith(string, "\\"))
    			return reference == string.substring(0, string.length - 1)
    		else
    			return StringTools.startsWith(reference, string);
    	}
    public function stop():Dynamic {
        throw new haxe.Exception("TODO flxanimate.animate.FlxAnim.stop");
    }
    public function toString():String
    	{
    		return FlxStringUtil.getDebugString([
    			LabelValuePair.weak("symbolDictionary", symbolDictionary),
    			LabelValuePair.weak("framerate", framerate)
    		]);
    	}
    public function update(elapsed:Float)
    	{
    		if (curInstance != null)
    			curInstance.updateRender(elapsed * timeScale #if (flixel >= "5.5.0") * FlxG.animationTimeScale #end, curFrame, symbolDictionary, swfRender);
    		if (frameDelay == 0 || !isPlaying || finished) return;

    		_tick += elapsed * timeScale #if (flixel >= "5.5.0") * FlxG.animationTimeScale #end;


    		while (_tick > frameDelay)
    		{
    			(reversed) ? curFrame-- : curFrame++;
    			curSymbol.fireCallbacks();
    			onFrame.dispatch(curFrame);

    			_tick -= frameDelay;
    		}


    		if (loopType != SingleFrame && curFrame == (reversed ? 0 : length - 1))
    		{
    			if (loopType == PlayOnce)
    				pause();

    			onComplete.dispatch();
    		}
    	}
}
