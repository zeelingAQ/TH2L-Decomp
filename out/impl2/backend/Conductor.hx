package backend;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Conductor {
    // ---- 字段（成员表实证，14 个）----
    public var bpm:Dynamic;
    public var judgeNote:Dynamic;
    public var getCrotchetAtTime:Dynamic;
    public var getBPMFromSeconds:Dynamic;
    public var getBPMFromStep:Dynamic;
    public var beatToSeconds:Dynamic;
    public var getStep:Dynamic;
    public var getStepRounded:Dynamic;
    public var getBeat:Dynamic;
    public var getBeatRounded:Dynamic;
    public var mapBPMChanges:Dynamic;
    public var getSectionBeats:Dynamic;
    public var calculateCrochet:Dynamic;
    public var set_bpm:Dynamic;

    public static function beatToSeconds(beat:Float): Float{
    		var step = beat * 4;
    		var lastChange = getBPMFromStep(step);
    		return lastChange.songTime + ((step - lastChange.stepTime) / (lastChange.bpm / 60)/4) * 1000; // TODO: make less shit and take BPM into account PROPERLY
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.Conductor.boot");
    }
    inline public static function calculateCrochet(bpm:Float){
    		return (60/bpm)*1000;
    	}
    public static function getBPMFromSeconds(time:Float){
    		var lastChange:BPMChangeEvent = {
    			stepTime: 0,
    			songTime: 0,
    			bpm: bpm,
    			stepCrochet: stepCrochet
    		}
    		for (i in 0...Conductor.bpmChangeMap.length)
    		{
    			if (time >= Conductor.bpmChangeMap[i].songTime)
    				lastChange = Conductor.bpmChangeMap[i];
    		}

    		return lastChange;
    	}
    public static function getBPMFromStep(step:Float){
    		var lastChange:BPMChangeEvent = {
    			stepTime: 0,
    			songTime: 0,
    			bpm: bpm,
    			stepCrochet: stepCrochet
    		}
    		for (i in 0...Conductor.bpmChangeMap.length)
    		{
    			if (Conductor.bpmChangeMap[i].stepTime<=step)
    				lastChange = Conductor.bpmChangeMap[i];
    		}

    		return lastChange;
    	}
    public static function getBeat(time:Float){
    		return getStep(time)/4;
    	}
    public static function getBeatRounded(time:Float):Int{
    		return Math.floor(getStepRounded(time)/4);
    	}
    public static function getCrotchetAtTime(time:Float){
    		var lastChange = getBPMFromSeconds(time);
    		return lastChange.stepCrochet*4;
    	}
    static function getSectionBeats(song:SwagSong, section:Int)
    	{
    		var val:Null<Float> = null;
    		if(song.notes[section] != null) val = song.notes[section].sectionBeats;
    		return val != null ? val : 4;
    	}
    public static function getStep(time:Float){
    		var lastChange = getBPMFromSeconds(time);
    		return lastChange.stepTime + (time - lastChange.songTime) / lastChange.stepCrochet;
    	}
    public static function getStepRounded(time:Float){
    		var lastChange = getBPMFromSeconds(time);
    		return lastChange.stepTime + Math.floor(time - lastChange.songTime) / lastChange.stepCrochet;
    	}
    public static function judgeNote(arr:Array<Rating>, diff:Float=0):Rating // die
    	{
    		var data:Array<Rating> = arr;
    		for(i in 0...data.length-1) //skips last window (Shit)
    			if (diff <= data[i].hitWindow)
    				return data[i];

    		return data[data.length - 1];
    	}
    public static function mapBPMChanges(song:SwagSong)
    	{
    		bpmChangeMap = [];

    		var curBPM:Float = song.bpm;
    		var totalSteps:Int = 0;
    		var totalPos:Float = 0;
    		for (i in 0...song.notes.length)
    		{
    			if(song.notes[i].changeBPM && song.notes[i].bpm != curBPM)
    			{
    				curBPM = song.notes[i].bpm;
    				var event:BPMChangeEvent = {
    					stepTime: totalSteps,
    					songTime: totalPos,
    					bpm: curBPM,
    					stepCrochet: calculateCrochet(curBPM)/4
    				};
    				bpmChangeMap.push(event);
    			}

    			var deltaSteps:Int = Math.round(getSectionBeats(song, i) * 4);
    			totalSteps += deltaSteps;
    			totalPos += ((60 / curBPM) * 1000 / 4) * deltaSteps;
    		}
    		trace("new BPM map BUDDY " + bpmChangeMap);
    	}
    public static function set_bpm(newBPM:Float):Float {
    		bpm = newBPM;
    		crochet = calculateCrochet(bpm);
    		stepCrochet = crochet / 4;

    		return bpm = newBPM;
    	}
}
