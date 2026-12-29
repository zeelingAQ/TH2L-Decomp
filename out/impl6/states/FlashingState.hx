package states;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlashingState {

    public function boot():Dynamic {
        throw new haxe.Exception("TODO states.FlashingState.boot");
    }
    override function create()
    	{
    		super.create();

    		bg = new FlxSprite().makeGraphic(FlxG.width, FlxG.height, FlxColor.BLACK);
    		add(bg);

    		texts = new FlxTypedSpriteGroup<FlxText>();
    		texts.alpha = 0.0;
    		add(texts);

    		var warnText:FlxText = new FlxText(0, 0, FlxG.width,
    			"Hey, watch out!\n
    			This Mod contains some flashing lights!\n
    			Do you wish to disable them?");
    		warnText.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER);
    		warnText.screenCenter(Y);
    		texts.add(warnText);

    		final keys = ["Yes", "No"];
    		for (i in 0...keys.length) {
    			final button = new FlxText(0, 0, FlxG.width, keys[i]);
    			button.setFormat(Paths.font("vcr.ttf"), 32, FlxColor.WHITE, CENTER);
    			button.y = (warnText.y + warnText.height) + 24;
    			button.x += (128 * i) - 80;
    			texts.add(button);
    		}

    		FlxTween.tween(texts, {alpha: 1.0}, 0.5, {
    			onComplete: (_) -> updateItems()
    		});
    	}
    public function new(error:String, accept:Void->Void = null, back:Void->Void = null)
    	{
    		this.errorMsg = error;
    		this.acceptCallback = accept;
    		this.backCallback = back;

    		super();
    	}
    override function update(elapsed:Float)
    	{
    		if(leftState) {
    			super.update(elapsed);
    			return;
    		}
    		var back:Bool = controls.BACK;
    		if (controls.UI_LEFT_P || controls.UI_RIGHT_P) {
    			FlxG.sound.play(Paths.sound("scrollMenu"), 0.7);
    			isYes = !isYes;
    			updateItems();
    		}
    		if (controls.ACCEPT || back) {
    			leftState = true;
    			FlxTransitionableState.skipNextTransIn = true;
    			FlxTransitionableState.skipNextTransOut = true;
    			if(!back) {
    				ClientPrefs.data.flashing = !isYes;
    				ClientPrefs.saveSettings();
    				FlxG.sound.play(Paths.sound('confirmMenu'));
    				final button = texts.members[isYes ? 1 : 2];
    				FlxFlicker.flicker(button, 1, 0.1, false, true, function(flk:FlxFlicker) {
    					new FlxTimer().start(0.5, function (tmr:FlxTimer) {
    						FlxTween.tween(texts, {alpha: 0}, 0.2, {
    							onComplete: (_) -> MusicBeatState.switchState(new TitleState())
    						});
    					});
    				});
    			} else {
    				FlxG.sound.play(Paths.sound('cancelMenu'));
    				FlxTween.tween(texts, {alpha: 0}, 1, {
    					onComplete: (_) -> MusicBeatState.switchState(new TitleState())
    				});
    			}
    		}
    		super.update(elapsed);
    	}
}
