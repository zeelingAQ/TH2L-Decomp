package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MusicBeatSubstate {
    // ---- 字段（成员表实证，13 个）----
    public var get_controls:Dynamic;
    public var update:Dynamic;
    public var updateSection:Dynamic;
    public var rollbackSection:Dynamic;
    public var updateBeat:Dynamic;
    public var updateCurStep:Dynamic;
    public var stepHit:Dynamic;
    public var beatHit:Dynamic;
    public var sectionHit:Dynamic;
    public var getBeatsOnSection:Dynamic;
    public var close:Dynamic;
    public var destroy:Dynamic;
    public var cleanupMemory:Dynamic;

    public function beatHit():Void
    	{
    		//do literally nothing dumbass
    	}
    public function cleanupMemory():Dynamic {
        throw new haxe.Exception("TODO backend.MusicBeatSubstate.cleanupMemory");
    }
    public function close():Dynamic {
        throw new haxe.Exception("TODO backend.MusicBeatSubstate.close");
    }
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO backend.MusicBeatSubstate.destroy");
    }
    function getBeatsOnSection()
    	{
    		var val:Null<Float> = 4;
    		if(PlayState.SONG != null && PlayState.SONG.notes[curSection] != null) val = PlayState.SONG.notes[curSection].sectionBeats;
    		return val == null ? 4 : val;
    	}
    inline function get_controls():Controls
    		return Controls.instance;

    	override function update(elapsed:Float)
    	{
    		//everyStep();
    		if(!persistentUpdate) MusicBeatState.timePassedOnState += elapsed;
    		var oldStep:Int = curStep;

    		updateCurStep();
    		updateBeat();

    		if (oldStep != curStep)
    		{
    			if(curStep > 0)
    				stepHit();

    			if(PlayState.SONG != null)
    			{
    				if (oldStep < curStep)
    					updateSection();
    				else
    					rollbackSection();
    			}
    		}

    		super.update(elapsed);
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO backend.MusicBeatSubstate.new");
    }
    private function rollbackSection():Void
    	{
    		if(curStep < 0) return;

    		var lastSection:Int = curSection;
    		curSection = 0;
    		stepsToDo = 0;
    		for (i in 0...PlayState.SONG.notes.length)
    		{
    			if (PlayState.SONG.notes[i] != null)
    			{
    				stepsToDo += Math.round(getBeatsOnSection() * 4);
    				if(stepsToDo > curStep) break;

    				curSection++;
    			}
    		}

    		if(curSection > lastSection) sectionHit();
    	}
    public function sectionHit():Void
    	{
    		//yep, you guessed it, nothing again, dumbass
    	}
    public function stepHit():Void
    	{
    		if (curStep % 4 == 0)
    			beatHit();
    	}
    override function update(elapsed:Float)
    	{
    		//everyStep();
    		if(!persistentUpdate) MusicBeatState.timePassedOnState += elapsed;
    		var oldStep:Int = curStep;

    		updateCurStep();
    		updateBeat();

    		if (oldStep != curStep)
    		{
    			if(curStep > 0)
    				stepHit();

    			if(PlayState.SONG != null)
    			{
    				if (oldStep < curStep)
    					updateSection();
    				else
    					rollbackSection();
    			}
    		}

    		super.update(elapsed);
    	}
    private function updateBeat():Void
    	{
    		curBeat = Math.floor(curStep / 4);
    		curDecBeat = curDecStep/4;
    	}
    private function updateCurStep():Void
    	{
    		var lastChange = Conductor.getBPMFromSeconds(Conductor.songPosition);

    		var shit = ((Conductor.songPosition - ClientPrefs.data.noteOffset) - lastChange.songTime) / lastChange.stepCrochet;
    		curDecStep = lastChange.stepTime + shit;
    		curStep = lastChange.stepTime + Math.floor(shit);
    	}
    private function updateSection():Void
    	{
    		if(stepsToDo < 1) stepsToDo = Math.round(getBeatsOnSection() * 4);
    		while(curStep >= stepsToDo)
    		{
    			curSection++;
    			var beats:Float = getBeatsOnSection();
    			stepsToDo += Math.round(beats * 4);
    			sectionHit();
    		}
    	}
}
