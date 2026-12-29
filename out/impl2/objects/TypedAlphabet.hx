package objects;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class TypedAlphabet {
    // ---- 字段（成员表实证，5 个）----
    public var set_text:Dynamic;
    public var update:Dynamic;
    public var showCharacterUpTo:Dynamic;
    public var resetDialogue:Dynamic;
    public var finishText:Dynamic;

    public function finishText()
    	{
    		if(finishedText) return;

    		showCharacterUpTo(letters.length - 1);
    		if(sound != '') FlxG.sound.play(Paths.sound(sound), volume);
    		finishedText = true;

    		if(onFinish != null) onFinish();
    		_timeToUpdate = 0;
    	}
    public function new(x:Float, y:Float, text:String = "", ?delay:Float = 0.05, ?bold:Bool = false)
    	{
    		super(x, y, text, bold);

    		this.delay = delay;
    	}
    public function resetDialogue()
    	{
    		_curLetter = -1;
    		finishedText = false;
    		_timeToUpdate = 0;
    		for (letter in letters)
    		{
    			letter.visible = false;
    		}
    	}
    override private function set_text(newText:String)
    	{
    		super.set_text(newText);

    		resetDialogue();
    		return newText;
    	}
    public function showCharacterUpTo(upTo:Int)
    	{
    		var start:Int = _curLetter;
    		if(start < 0) start = 0;

    		for (i in start...(upTo+1))
    		{
    			if(letters[i] != null) letters[i].visible = true;
    			//trace('test, showing: $i');
    		}
    	}
    override function update(elapsed:Float)
    	{
    		if(!finishedText)
    		{
    			var playedSound:Bool = false;
    			_timeToUpdate += elapsed;
    			while(_timeToUpdate >= delay)
    			{
    				showCharacterUpTo(_curLetter + 1);
    				if(!playedSound && sound != '' && (delay > 0.025 || _curLetter % 2 == 0))
    				{
    					FlxG.sound.play(Paths.sound(sound), volume);
    				}
    				playedSound = true;

    				_curLetter++;
    				if(_curLetter >= letters.length - 1)
    				{
    					finishedText = true;
    					if(onFinish != null) onFinish();
    					_timeToUpdate = 0;
    					break;
    				}
    				_timeToUpdate = 0;
    			}
    		}

    		super.update(elapsed);
    	}
}
