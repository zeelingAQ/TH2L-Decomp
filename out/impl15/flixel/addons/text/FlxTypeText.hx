package flixel.addons.text;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxTypeText {

    override public function applyMarkup(input:String, rules:Array<FlxTextFormatMarkerPair>):FlxText
    	{
    		super.applyMarkup(input, rules);
    		resetText(text); // Stops applyMarkup from misaligning the colored section of text.
    		return this;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.addons.text.FlxTypeText.boot");
    }
    public function erase(?Delay:Float, ForceRestart:Bool = false, ?SkipKeys:Array<FlxKey>, ?Callback:Void->Void):Void
    	{
    		_erasing = true;
    		_typing = false;
    		paused = false;
    		_waiting = false;

    		if (Delay != null)
    		{
    			eraseDelay = Delay;
    		}

    		if (ForceRestart)
    		{
    			_length = _finalText.length;
    			text = _finalText;
    		}

    		if (SkipKeys != null)
    		{
    			skipKeys = SkipKeys;
    		}

    		eraseCallback = Callback;

    		if (useDefaultSound)
    		{
    			loadDefaultSound();
    		}
    	}
    function insertBreakLines()
    	{
    		var saveText = text;

    		var last = _finalText.length;
    		var n0:Int = 0;
    		var n1:Int = 0;

    		while (true)
    		{
    			last = _finalText.substr(0, last).lastIndexOf(" ");

    			if (last <= 0)
    				break;

    			text = prefix + _finalText;
    			n0 = textField.numLines;

    			var nextText = _finalText.substr(0, last) + "\n" + _finalText.substr(last + 1, _finalText.length);

    			text = prefix + nextText;
    			n1 = textField.numLines;

    			if (n0 == n1)
    			{
    				_finalText = nextText;
    			}
    		}

    		text = saveText;
    	}
    function loadDefaultSound():Void
    	{
    		#if FLX_SOUND_SYSTEM
    			#if (flixel < version("6.2.0"))
    			_sound = FlxG.sound.load(new TypeSound());
    			#else
    			_sound = FlxG.sound.create(new TypeSound());
    			#end
    		#else
    			_sound = new FlxSound();
    			#if (flixel < version("6.2.0"))
    			_sound.loadEmbedded(new TypeSound());
    			#else
    			_sound.load(new TypeSound());
    			#end
    		#end
    	}
    public function new() {
        throw new haxe.Exception("TODO flixel.addons.text.FlxTypeText.new");
    }
    function onComplete():Void
    	{
    		_timer = 0;
    		_typing = false;

    		if (useDefaultSound)
    		{
    			_sound.stop();
    		}
    		else if (sounds != null)
    		{
    			for (sound in sounds)
    			{
    				sound.stop();
    			}
    		}

    		if (completeCallback != null)
    		{
    			completeCallback();
    		}

    		if (autoErase && waitTime <= 0)
    		{
    			_erasing = true;
    		}
    		else if (autoErase)
    		{
    			_waitTimer = waitTime;
    			_waiting = true;
    		}
    	}
    function onErased():Void
    	{
    		_timer = 0;
    		_erasing = false;

    		if (eraseCallback != null)
    		{
    			eraseCallback();
    		}
    	}
    public function resetText(Text:String):Void
    	{
    		text = prefix;
    		_finalText = Text;
    		_typing = false;
    		_erasing = false;
    		paused = false;
    		_waiting = false;
    		_length = 0;
    	}
    public function setTypingVariation(Amount:Float = 0.5, On:Bool = true):Void
    	{
    		_typingVariation = On;
    		_typeVarPercent = FlxMath.bound(Amount, 0, 1);
    	}
    public function skip():Void
    	{
    		if (_erasing || _waiting)
    		{
    			_length = 0;
    			_waiting = false;
    		}
    		else if (_typing)
    		{
    			_length = _finalText.length;
    		}
    	}
    public function start(?Delay:Float, ForceRestart:Bool = false, AutoErase:Bool = false, ?SkipKeys:Array<FlxKey>, ?Callback:Void->Void):Void
    	{
    		if (Delay != null)
    		{
    			delay = Delay;
    		}

    		_typing = true;
    		_erasing = false;
    		paused = false;
    		_waiting = false;

    		if (ForceRestart)
    		{
    			text = "";
    			_length = 0;
    		}

    		autoErase = AutoErase;

    		if (SkipKeys != null)
    		{
    			skipKeys = SkipKeys;
    		}

    		if (Callback != null)
    		{
    			completeCallback = Callback;
    		}

    		insertBreakLines();

    		if (useDefaultSound)
    		{
    			loadDefaultSound();
    		}
    	}
    override public function update(elapsed:Float):Void
    	{
    		// If the skip key was pressed, complete the animation.
    		#if FLX_KEYBOARD
    		if (skipKeys != null && skipKeys.length > 0 && FlxG.keys.anyJustPressed(skipKeys))
    		{
    			skip();
    		}
    		#end

    		if (_waiting && !paused)
    		{
    			_waitTimer -= elapsed;

    			if (_waitTimer <= 0)
    			{
    				_waiting = false;
    				_erasing = true;
    			}
    		}

    		// So long as we should be animating, increment the timer by time elapsed.
    		if (!_waiting && !paused)
    		{
    			if (_length < _finalText.length && _typing)
    			{
    				_timer += elapsed;
    			}

    			if (_length > 0 && _erasing)
    			{
    				_timer += elapsed;
    			}
    		}

    		// If the timer value is higher than the rate at which we should be changing letters, increase or decrease desired string length.

    		if (_typing || _erasing)
    		{
    			if (_typing && _timer >= delay)
    			{
    				_length += Std.int(_timer / delay);
    				if (_length > _finalText.length)
    					_length = _finalText.length;
    			}

    			if (_erasing && _timer >= eraseDelay)
    			{
    				_length -= Std.int(_timer / eraseDelay);
    				if (_length < 0)
    					_length = 0;
    			}

    			if ((_typing && _timer >= delay) || (_erasing && _timer >= eraseDelay))
    			{
    				if (_typingVariation)
    				{
    					if (_typing)
    					{
    						_timer = FlxG.random.float(-delay * _typeVarPercent / 2, delay * _typeVarPercent / 2);
    					}
    					else
    					{
    						_timer = FlxG.random.float(-eraseDelay * _typeVarPercent / 2, eraseDelay * _typeVarPercent / 2);
    					}
    				}
    				else
    				{
    					_timer %= delay;
    				}

    				if (sounds != null && !useDefaultSound)
    				{
    					if (!finishSounds)
    					{
    						for (sound in sounds)
    						{
    							sound.stop();
    						}
    					}

    					FlxG.random.getObject(sounds).play(!finishSounds);
    				}
    				else if (useDefaultSound)
    				{
    					_sound.play(!finishSounds);
    				}
    			}
    		}

    		// Update the helper string with what could potentially be the new text.
    		helperString = prefix + _finalText.substr(0, _length);

    		// Append the cursor if needed.
    		if (showCursor)
    		{
    			_cursorTimer += elapsed;

    			// Prevent word wrapping because of cursor
    			var isBreakLine = (prefix + _finalText).charAt(helperString.length) == "\n";

    			if (_cursorTimer > cursorBlinkSpeed / 2 && !isBreakLine)
    			{
    				helperString += cursorCharacter.charAt(0);
    			}

    			if (_cursorTimer > cursorBlinkSpeed)
    			{
    				_cursorTimer = 0;
    			}
    		}

    		// If the text changed, update it.
    		if (helperString != text)
    		{
    			text = helperString;

    			// If we're done typing, call the onComplete() function
    			if (_length >= _finalText.length && _typing && !_waiting && !_erasing)
    			{
    				onComplete();
    			}

    			// If we're done erasing, call the onErased() function
    			if (_length == 0 && _erasing && !_typing && !_waiting)
    			{
    				onErased();
    			}
    		}

    		super.update(elapsed);
    	}
}
