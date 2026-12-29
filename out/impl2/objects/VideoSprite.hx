package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class VideoSprite {
    // ---- 字段（成员表实证，9 个）----
    public var canSkip:Dynamic;
    public var destroy:Dynamic;
    public var update:Dynamic;
    public var set_canSkip:Dynamic;
    public var updateSkipAlpha:Dynamic;
    public var resume:Dynamic;
    public var pause:Dynamic;
    public var getTime:Dynamic;
    public var setTime:Dynamic;

    public function boot():Dynamic {
        throw new haxe.Exception("TODO objects.VideoSprite.boot");
    }
    override function destroy()
    	{
    		if(alreadyDestroyed)
    			return;

    		trace('Video destroyed');
    		if(cover != null)
    		{
    			remove(cover);
    			cover.destroy();
    		}

    		finishCallback = null;
    		onSkip = null;

    		if(FlxG.state != null)
    		{
    			if(FlxG.state.members.contains(this))
    				FlxG.state.remove(this);

    			if(FlxG.state.subState != null && FlxG.state.subState.members.contains(this))
    				FlxG.state.subState.remove(this);
    		}
    		super.destroy();
    		alreadyDestroyed = true;
    	}
    public function getTime():Dynamic {
        throw new haxe.Exception("TODO objects.VideoSprite.getTime");
    }
    public function new(videoName:String, isWaiting:Bool, canSkip:Bool = false, shouldLoop:Dynamic = false) {
    		super();

    		this.videoName = videoName;
    		scrollFactor.set();
    		cameras = [FlxG.cameras.list[FlxG.cameras.list.length - 1]];

    		waiting = isWaiting;
    		if(!waiting)
    		{
    			cover = new FlxSprite().makeGraphic(1, 1, FlxColor.BLACK);
    			cover.scale.set(FlxG.width + 100, FlxG.height + 100);
    			cover.screenCenter();
    			cover.scrollFactor.set();
    			add(cover);
    		}

    		// initialize sprites
    		videoSprite = new FlxVideoSprite();
    		videoSprite.antialiasing = ClientPrefs.data.antialiasing;
    		add(videoSprite);
    		if(canSkip) this.canSkip = true;

    		// callbacks
    		if(!shouldLoop) videoSprite.bitmap.onEndReached.add(finishVideo);

    		videoSprite.bitmap.onFormatSetup.add(function()
    		{
    			/*
    			#if hxvlc
    			var wd:Int = videoSprite.bitmap.formatWidth;
    			var hg:Int = videoSprite.bitmap.formatHeight;
    			trace('Video Resolution: ${wd}x${hg}');
    			videoSprite.scale.set(FlxG.width / wd, FlxG.height / hg);
    			#end
    			*/
    			videoSprite.setGraphicSize(FlxG.width);
    			videoSprite.updateHitbox();
    			videoSprite.screenCenter();
    		});

    		// start video and adjust resolution to screen size
    		videoSprite.load(videoName, shouldLoop ? ['input-repeat=65545'] : null);
    	}
    public function pause():Dynamic {
        throw new haxe.Exception("TODO objects.VideoSprite.pause");
    }
    public function resume():Dynamic {
        throw new haxe.Exception("TODO objects.VideoSprite.resume");
    }
    public function setTime():Dynamic {
        throw new haxe.Exception("TODO objects.VideoSprite.setTime");
    }
    function set_canSkip(newValue:Bool)
    	{
    		canSkip = newValue;
    		if(canSkip)
    		{
    			if(skipSprite == null)
    			{
    				skipSprite = new FlxPieDial(0, 0, 40, FlxColor.WHITE, 40, true, 24);
    				skipSprite.replaceColor(FlxColor.BLACK, FlxColor.TRANSPARENT);
    				skipSprite.x = FlxG.width - (skipSprite.width + 80);
    				skipSprite.y = FlxG.height - (skipSprite.height + 72);
    				skipSprite.amount = 0;
    				add(skipSprite);
    			}
    		}
    		else if(skipSprite != null)
    		{
    			remove(skipSprite);
    			skipSprite.destroy();
    			skipSprite = null;
    		}
    		return canSkip;
    	}
    override function update(elapsed:Float)
    	{
    		if(canSkip)
    		{
    			if(Controls.instance.pressed('accept'))
    			{
    				holdingTime = Math.max(0, Math.min(_timeToSkip, holdingTime + elapsed));
    			}
    			else if (holdingTime > 0)
    			{
    				holdingTime = Math.max(0, FlxMath.lerp(holdingTime, -0.1, FlxMath.bound(elapsed * 3, 0, 1)));
    			}
    			updateSkipAlpha();

    			if(holdingTime >= _timeToSkip)
    			{
    				if(onSkip != null) onSkip();
    				finishCallback = null;
    				videoSprite.bitmap.onEndReached.dispatch();
    				trace('Skipped video');
    				return;
    			}
    		}
    		super.update(elapsed);
    	}
    function updateSkipAlpha()
    	{
    		if(skipSprite == null) return;

    		skipSprite.amount = Math.min(1, Math.max(0, (holdingTime / _timeToSkip) * 1.025));
    		skipSprite.alpha = FlxMath.remapToRange(skipSprite.amount, 0.025, 1, 0, 1);
    	}
}
