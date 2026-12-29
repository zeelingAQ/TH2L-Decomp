package flixel.animation;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAnimationController {
    // ---- 字段（成员表实证，61 个）----
    public var paused:Dynamic;
    public var pause:Dynamic;
    public var resume:Dynamic;
    public var name:Dynamic;
    public var numFrames:Dynamic;
    public var frameIndex:Dynamic;
    public var update:Dynamic;
    public var copyFrom:Dynamic;
    public var createPrerotated:Dynamic;
    public var destroyAnimations:Dynamic;
    public var destroy:Dynamic;
    public var getFrameDuration:Dynamic;
    public var clearPrerotated:Dynamic;
    public var clearAnimations:Dynamic;
    public var add:Dynamic;
    public var remove:Dynamic;
    public var append:Dynamic;
    public var addByNames:Dynamic;
    public var appendByNames:Dynamic;
    public var addByStringIndices:Dynamic;
    public var appendByStringIndices:Dynamic;
    public var addByIndices:Dynamic;
    public var appendByIndices:Dynamic;
    public var findSpriteFrame:Dynamic;
    public var addByPrefix:Dynamic;
    public var appendByPrefix:Dynamic;
    public var play:Dynamic;
    public var reset:Dynamic;
    public var finish:Dynamic;
    public var stop:Dynamic;
    public var pause:Dynamic;
    public var resume:Dynamic;
    public var reverse:Dynamic;
    public var getByName:Dynamic;
    public var randomFrame:Dynamic;
    public var fireCallback:Dynamic;
    public var fireFinishCallback:Dynamic;
    public var byNamesHelper:Dynamic;
    public var byStringIndicesHelper:Dynamic;
    public var byIndicesHelper:Dynamic;
    public var byPrefixHelper:Dynamic;
    public var findByPrefix:Dynamic;
    public var removeInvalidFrames:Dynamic;
    public var set_frameIndex:Dynamic;
    public var get_frameName:Dynamic;
    public var set_frameName:Dynamic;
    public var get_name:Dynamic;
    public var set_name:Dynamic;
    public var getAnimationList:Dynamic;
    public var getNameList:Dynamic;
    public var exists:Dynamic;
    public var rename:Dynamic;
    public var get_curAnim:Dynamic;
    public var set_curAnim:Dynamic;
    public var get_paused:Dynamic;
    public var set_paused:Dynamic;
    public var get_finished:Dynamic;
    public var set_finished:Dynamic;
    public var get_frames:Dynamic;
    public var get_numFrames:Dynamic;
    public var getFrameIndex:Dynamic;

    public function add(name:String, frames:Array<Int>, frameRate = 30.0, looped = true, flipX = false, flipY = false):Void
    	{
    		if (numFrames == 0)
    		{
    			FlxG.log.warn('Could not create animation: "$name", this sprite has no frames');
    			return;
    		}

    		// Check _animations frames
    		var framesToAdd:Array<Int> = frames;
    		var hasInvalidFrames = false;
    		var i = framesToAdd.length;
    		while (i-- > 0)
    		{
    			final frame = framesToAdd[i];
    			if (frame >= numFrames)
    			{
    				// log if frames are excluded
    				hasInvalidFrames = true;

    				// Splicing original Frames array could lead to unexpected results
    				// So we are cloning it (only once) and will use its copy
    				if (framesToAdd == frames)
    					framesToAdd = frames.copy();

    				framesToAdd.splice(i, 1);
    			}
    		}

    		if (framesToAdd.length > 0)
    		{
    			var anim = new FlxAnimation(this, name, framesToAdd, frameRate, looped, flipX, flipY);
    			_animations.set(name, anim);

    			if (hasInvalidFrames)
    				FlxG.log.warn('Could not add frames above ${numFrames - 1} to animation: "$name"');
    		}
    		else
    			FlxG.log.warn('Could not create animation: "$name", no valid frames were given');
    	}
    public function addByIndices(Name:String, Prefix:String, Indices:Array<Int>, Postfix:String, FrameRate:Float = 30, Looped:Bool = true, FlipX:Bool = false,
    			FlipY:Bool = false):Void
    	{
    		if (_sprite.frames != null)
    		{
    			var frameIndices:Array<Int> = new Array<Int>();
    			// finds frames and appends them to the blank array
    			byIndicesHelper(frameIndices, Prefix, Indices, Postfix);

    			if (frameIndices.length > 0)
    			{
    				var anim:FlxAnimation = new FlxAnimation(this, Name, frameIndices, FrameRate, Looped, FlipX, FlipY);
    				_animations.set(Name, anim);
    			}
    		}
    	}
    public function addByNames(Name:String, FrameNames:Array<String>, FrameRate:Float = 30, Looped:Bool = true, FlipX:Bool = false, FlipY:Bool = false):Void
    	{
    		if (_sprite.frames != null)
    		{
    			var indices:Array<Int> = new Array<Int>();
    			byNamesHelper(indices, FrameNames); // finds frames and appends them to the blank array

    			if (indices.length > 0)
    			{
    				var anim = new FlxAnimation(this, Name, indices, FrameRate, Looped, FlipX, FlipY);
    				_animations.set(Name, anim);
    			}
    		}
    	}
    public function addByPrefix(name:String, prefix:String, frameRate = 30.0, looped = true, flipX = false, flipY = false):Void
    	{
    		if (_sprite.frames != null)
    		{
    			final animFrames:Array<FlxFrame> = new Array<FlxFrame>();
    			findByPrefix(animFrames, prefix); // adds valid frames to animFrames

    			if (animFrames.length > 0)
    			{
    				final frameIndices:Array<Int> = [];
    				byPrefixHelper(frameIndices, animFrames, prefix); // finds frames and appends them to the blank array
    				final anim = new FlxAnimation(this, name, frameIndices, frameRate, looped, flipX, flipY);
    				_animations.set(name, anim);
    			}
    			else
    				FlxG.log.warn('Could not create animation: "$name", no frames were found with the prefix "$prefix" ');
    		}
    	}
    public function addByStringIndices(Name:String, Prefix:String, Indices:Array<String>, Postfix:String, FrameRate:Float = 30, Looped:Bool = true,
    			FlipX:Bool = false, FlipY:Bool = false):Void
    	{
    		if (_sprite.frames != null)
    		{
    			var frameIndices:Array<Int> = new Array<Int>();
    			// finds frames and appends them to the blank array
    			byStringIndicesHelper(frameIndices, Prefix, Indices, Postfix);

    			if (frameIndices.length > 0)
    			{
    				var anim:FlxAnimation = new FlxAnimation(this, Name, frameIndices, FrameRate, Looped, FlipX, FlipY);
    				_animations.set(Name, anim);
    			}
    		}
    	}
    public function append(name:String, frames:Array<Int>):Void
    	{
    		final anim:FlxAnimation = _animations.get(name);
    		if (anim == null)
    		{
    			// anim must already exist
    			FlxG.log.warn('No animation called "$name"');
    			return;
    		}

    		var hasInvalidFrames = false;

    		// Check _animations frames
    		for (frame in frames)
    		{
    			if (frame < numFrames)
    				anim.frames.push(frame);
    			else
    				hasInvalidFrames = true;
    		}

    		if (hasInvalidFrames)
    			FlxG.log.warn('Could not append frames above ${numFrames - 1} to animation: "$name"');
    	}
    public function appendByIndices(name:String, prefix:String, indices:Array<Int>, suffix:String):Void
    	{
    		final anim:FlxAnimation = _animations.get(name);
    		if (anim == null)
    		{
    			FlxG.log.warn('No animation called "$name"');
    			return;
    		}

    		if (_sprite.frames != null)
    		{
    			// finds frames and appends them to the existing array
    			byIndicesHelper(anim.frames, prefix, indices, suffix);
    		}
    	}
    public function appendByNames(name:String, frameNames:Array<String>):Void
    	{
    		final anim:FlxAnimation = _animations.get(name);
    		if (anim == null)
    		{
    			FlxG.log.warn('No animation called "$name"');
    			return;
    		}

    		if (_sprite.frames != null)
    		{
    			byNamesHelper(anim.frames, frameNames); // finds frames and appends them to the existing array
    		}
    	}
    public function appendByPrefix(name:String, prefix:String):Void
    	{
    		final anim:FlxAnimation = _animations.get(name);
    		if (anim == null)
    		{
    			FlxG.log.warn('No animation called "$name"');
    			return;
    		}

    		if (_sprite.frames != null)
    		{
    			final animFrames:Array<FlxFrame> = new Array<FlxFrame>();
    			findByPrefix(animFrames, prefix); // adds valid frames to animFrames

    			if (animFrames.length > 0)
    			{
    				// finds frames and appends them to the existing array
    				byPrefixHelper(anim.frames, animFrames, prefix);
    			}
    			else
    				FlxG.log.warn('Could not append to animation: "$name", no frames were found with the prefix: "$prefix"');
    		}
    	}
    public function appendByStringIndices(name:String, prefix:String, indices:Array<String>, suffix:String):Void
    	{
    		final anim:FlxAnimation = _animations.get(name);
    		if (anim == null)
    		{
    			FlxG.log.warn('No animation called "$name"');
    			return;
    		}

    		if (_sprite.frames != null)
    		{
    			// finds frames and appends them to the existing array
    			byStringIndicesHelper(anim.frames, prefix, indices, suffix);
    		}
    	}
    function byIndicesHelper(addTo:Array<Int>, prefix:String, indices:Array<Int>, suffix:String):Void
    	{
    		for (index in indices)
    		{
    			final indexToAdd = findSpriteFrame(prefix, index, suffix);
    			if (indexToAdd != -1)
    				addTo.push(indexToAdd);
    		}
    	}
    function byNamesHelper(addTo:Array<Int>, frameNames:Array<String>):Void
    	{
    		for (frameName in frameNames)
    		{
    			if (_sprite.frames.exists(frameName))
    			{
    				var frameToAdd = _sprite.frames.getByName(frameName);
    				addTo.push(getFrameIndex(frameToAdd));
    			}
    		}
    	}
    function byPrefixHelper(addTo:Array<Int>, frames:Array<FlxFrame>, prefix:String):Void
    	{
    		final name = frames[0].name;
    		final postIndex = name.indexOf(".", prefix.length);
    		final suffix = name.substring(postIndex == -1 ? name.length : postIndex, name.length);
    		FlxFrame.sortFrames(frames, prefix, suffix);

    		for (frame in frames)
    		{
    			addTo.push(getFrameIndex(frame));
    		}
    	}
    function byStringIndicesHelper(addTo:Array<Int>, prefix:String, indices:Array<String>, suffix:String):Void
    	{
    		for (index in indices)
    		{
    			final name = prefix + index + suffix;
    			if (_sprite.frames.exists(name))
    			{
    				final frameToAdd = _sprite.frames.getByName(name);
    				addTo.push(getFrameIndex(frameToAdd));
    			}
    		}
    	}
    function clearAnimations():Void
    	{
    		if (_animations != null)
    		{
    			var anim:FlxAnimation;
    			for (key in _animations.keys())
    			{
    				anim = _animations.get(key);
    				if (anim != null)
    				{
    					anim.destroy();
    				}
    			}
    		}

    		_animations = new Map<String, FlxAnimation>();
    		_curAnim = null;
    	}
    function clearPrerotated():Void
    	{
    		if (_prerotated != null)
    		{
    			_prerotated.destroy();
    		}
    		_prerotated = null;
    	}
    public function copyFrom(controller:FlxAnimationController):FlxAnimationController
    	{
    		destroyAnimations();

    		for (anim in controller._animations)
    		{
    			add(anim.name, anim.frames, anim.frameRate, anim.looped, anim.flipX, anim.flipY);
    		}

    		if (controller._prerotated != null)
    		{
    			createPrerotated();
    		}

    		if (controller.name != null)
    		{
    			name = controller.name;
    		}

    		frameIndex = controller.frameIndex;

    		return this;
    	}
    public function createPrerotated(?Controller:FlxAnimationController):Void
    	{
    		destroyAnimations();
    		Controller = (Controller != null) ? Controller : this;
    		_prerotated = new FlxPrerotatedAnimation(Controller, Controller._sprite.bakedRotationAngle);
    		_prerotated.angle = _sprite.angle;
    	}
    public function destroy():Void
    	{
    		FlxDestroyUtil.destroy(onFrameChange);
    		FlxDestroyUtil.destroy(onFinish);
    		FlxDestroyUtil.destroy(onLoop);

    		destroyAnimations();
    		_animations = null;
    		callback = null;
    		finishCallback = null;
    		_sprite = null;
    	}
    public function destroyAnimations():Void
    	{
    		clearAnimations();
    		clearPrerotated();
    	}
    public function exists(name:String):Bool
    	{
    		return _animations.exists(name);
    	}
    function findByPrefix(animFrames:Array<FlxFrame>, prefix:String, logError = true):Void
    	{
    		for (frame in _sprite.frames.frames)
    		{
    			if (frame.name != null && frame.name.startsWith(prefix))
    			{
    				animFrames.push(frame);
    			}
    		}

    		// prevent and log errors for invalid frames
    		final invalidFrames = removeInvalidFrames(animFrames);
    		#if FLX_DEBUG
    		if (invalidFrames.length == 0 || !logError)
    			return;

    		final names = invalidFrames.map((f)->'"${f.name}"').join(", ");
    		FlxG.log.error('Attempting to use frames that belong to a destroyed graphic, frame names: $names');
    		#end
    	}
    function findSpriteFrame(prefix:String, index:Int, postfix:String):Int
    	{
    		final frames = _sprite.frames.frames;
    		for (i in 0...frames.length)
    		{
    			final frame = frames[i];
    			final name = frame.name;
    			if (name.startsWith(prefix) && name.endsWith(postfix))
    			{
    				final frameIndex:Null<Int> = Std.parseInt(name.substring(prefix.length, name.length - postfix.length));
    				if (frameIndex == index)
    					return i;
    			}
    		}

    		return -1;
    	}
    public function finish():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.finish();
    		}
    	}
    function fireCallback():Void
    	{
    		final name = (_curAnim != null) ? (_curAnim.name) : null;
    		final number = (_curAnim != null) ? (_curAnim.curFrame) : frameIndex;
    		if (callback != null)
    		{
    			callback(name, number, frameIndex);
    		}

    		onFrameChange.dispatch(name, number, frameIndex);
    	}
    function fireFinishCallback(?name:String):Void
    	{
    		if (finishCallback != null)
    		{
    			finishCallback(name);
    		}

    		onFinish.dispatch(name);
    	}
    public function getAnimationList():Array<FlxAnimation>
    	{
    		var animList:Array<FlxAnimation> = [];

    		for (anims in _animations)
    		{
    			animList.push(anims);
    		}

    		return animList;
    	}
    public inline function getByName(name:String):FlxAnimation
    	{
    		return _animations.get(name);
    	}
    function getFrameDuration(index:Int)
    	{
    		return _sprite.frames.frames[index].duration;
    	}
    public inline function getFrameIndex(frame:FlxFrame):Int
    	{
    		return _sprite.frames.frames.indexOf(frame);
    	}
    public function getNameList():Array<String>
    	{
    		var namesList:Array<String> = [];
    		for (names in _animations.keys())
    		{
    			namesList.push(names);
    		}

    		return namesList;
    	}
    inline function get_curAnim():FlxAnimation
    	{
    		return _curAnim;
    	}
    function get_finished():Bool
    	{
    		var finished = true;
    		if (_curAnim != null)
    		{
    			finished = _curAnim.finished;
    		}
    		return finished;
    	}
    inline function get_frameName():String
    	{
    		return _sprite.frame.name;
    	}
    public function get_frames():Dynamic {
        throw new haxe.Exception("TODO flixel.animation.FlxAnimationController.get_frames");
    }
    function get_name():String
    	{
    		var animName:String = null;
    		if (_curAnim != null)
    		{
    			animName = _curAnim.name;
    		}
    		return animName;
    	}
    inline function get_numFrames():Int
    	{
    		return _sprite.numFrames;
    	}
    inline function get_paused():Bool
    	{
    		var paused = false;
    		if (_curAnim != null)
    		{
    			paused = _curAnim.paused;
    		}
    		return paused;
    	}
    public function new(sprite:FlxSprite)
    	{
    		_sprite = sprite;
    	}
    public inline function pause():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.pause();
    		}
    	}
    public function play(animName:String, force = false, reversed = false, frame = 0):Void
    	{
    		if (animName == null)
    		{
    			if (_curAnim != null)
    			{
    				_curAnim.stop();
    			}
    			_curAnim = null;
    		}

    		if (animName == null || _animations.get(animName) == null)
    		{
    			FlxG.log.warn('No animation called "$animName"');
    			return;
    		}

    		var oldFlipX:Bool = false;
    		var oldFlipY:Bool = false;

    		if (_curAnim != null && animName != _curAnim.name)
    		{
    			oldFlipX = _curAnim.flipX;
    			oldFlipY = _curAnim.flipY;
    			_curAnim.stop();
    		}
    		_curAnim = _animations.get(animName);
    		_curAnim.play(force, reversed, frame);

    		if (oldFlipX != _curAnim.flipX || oldFlipY != _curAnim.flipY)
    		{
    			_sprite.dirty = true;
    		}
    	}
    public function randomFrame():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.stop();
    			_curAnim = null;
    		}
    		frameIndex = FlxG.random.int(0, numFrames - 1);
    	}
    public function remove(Name:String):Void
    	{
    		var anim:FlxAnimation = _animations.get(Name);
    		if (anim != null)
    		{
    			_animations.remove(Name);
    			anim.destroy();
    		}
    	}
    function removeInvalidFrames(frames:Array<FlxFrame>)
    	{
    		final invalid:Array<FlxFrame> = [];
    		var i = frames.length;
    		while (i-- > 0)
    		{
    			final frame = frames[i];
    			if (frame.parent.shader == null)
    				invalid.unshift(frames.splice(i, 1)[0]);
    		}

    		return invalid;
    	}
    public function rename(oldName:String, newName:String)
    	{
    		var anim = _animations.get(oldName);
    		if (anim == null)
    		{
    			FlxG.log.warn('No animation called "$oldName"');
    			return;
    		}
    		_animations.set(newName, anim);
    		anim.name = newName;
    		_animations.remove(oldName);
    	}
    public inline function reset():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.reset();
    		}
    	}
    public inline function resume():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.resume();
    		}
    	}
    public inline function reverse():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.reverse();
    		}
    	}
    inline function set_curAnim(anim:FlxAnimation):FlxAnimation
    	{
    		if (anim != _curAnim)
    		{
    			if (_curAnim != null)
    			{
    				_curAnim.stop();
    			}

    			if (anim != null)
    			{
    				anim.play();
    			}
    		}
    		return _curAnim = anim;
    	}
    inline function set_finished(value:Bool):Bool
    	{
    		if (value && _curAnim != null)
    		{
    			_curAnim.finish();
    		}
    		return value;
    	}
    function set_frameIndex(Frame:Int):Int
    	{
    		if (_sprite.frames != null && numFrames > 0)
    		{
    			if (Frame < 0)
    			{
    				FlxG.log.warn('frameIndex must be a positive number, got $Frame, using 0, instead');
    				Frame = 0;
    			}
    			else if (Frame >= numFrames)
    			{
    				FlxG.log.warn('frameIndex must be less than $numFrames, got $Frame, wrapping to ${Frame % numFrames}, instead');
    				Frame = Frame % numFrames;
    			}

    			_sprite.frame = _sprite.frames.frames[Frame];
    			frameIndex = Frame;
    			fireCallback();
    		}

    		return frameIndex;
    	}
    function set_frameName(Value:String):String
    	{
    		if (_sprite.frames != null && _sprite.frames.exists(Value))
    		{
    			if (_curAnim != null)
    			{
    				_curAnim.stop();
    				_curAnim = null;
    			}

    			var frame = _sprite.frames.getByName(Value);
    			if (frame != null)
    			{
    				frameIndex = getFrameIndex(frame);
    			}
    		}

    		return Value;
    	}
    function set_name(AnimName:String):String
    	{
    		play(AnimName);
    		return AnimName;
    	}
    inline function set_paused(value:Bool):Bool
    	{
    		if (_curAnim != null)
    		{
    			if (value)
    			{
    				_curAnim.pause();
    			}
    			else
    			{
    				_curAnim.resume();
    			}
    		}
    		return value;
    	}
    public function stop():Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.stop();
    		}
    	}
    public function update(elapsed:Float):Void
    	{
    		if (_curAnim != null)
    		{
    			_curAnim.update(elapsed * (timeScale * FlxG.animationTimeScale));
    		}
    		else if (_prerotated != null)
    		{
    			_prerotated.angle = _sprite.angle;
    		}
    	}
}
