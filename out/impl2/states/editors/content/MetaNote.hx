package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class MetaNote {
    // ---- 字段（成员表实证，12 个）----
    public var getNoteSkin:Dynamic;
    public var refreshSustainAssets:Dynamic;
    public var applyRgbToSustains:Dynamic;
    public var changeNoteData:Dynamic;
    public var setStrumTime:Dynamic;
    public var setSustainLength:Dynamic;
    public var get_hasSustain:Dynamic;
    public var updateSustainToZoom:Dynamic;
    public var updateSustainToStepCrochet:Dynamic;
    public var findNoteTypeText:Dynamic;
    public var draw:Dynamic;
    public var destroy:Dynamic;

    public function applyRgbToSustains():Dynamic {
        throw new haxe.Exception("TODO states.editors.content.MetaNote.applyRgbToSustains");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO states.editors.content.MetaNote.boot");
    }
    public function changeNoteData(v:Int)
    	{
    		this.chartNoteData = v; //despite being so arbitrary its sadly needed to fix a bug on moving notes
    		this.songData[1] = v;
    		this.noteData = v % ChartingState.GRID_COLUMNS_PER_PLAYER;
    		this.mustPress = (v < ChartingState.GRID_COLUMNS_PER_PLAYER);

    		if(!PlayState.isPixelStage)
    			loadNoteAnims();
    		else
    			loadPixelNoteAnims();

    		if(Note.globalRgbShaders.contains(rgbShader.parent)) //Is using a default shader
    			rgbShader = new RGBShaderReference(this, Note.initializeGlobalRGBShader(noteData));

    		animation.play(Note.colArray[this.noteData % Note.colArray.length] + 'Scroll');
    		updateHitbox();
    		if(width > height)
    			setGraphicSize(ChartingState.GRID_SIZE);
    		else
    			setGraphicSize(0, ChartingState.GRID_SIZE);

    		updateHitbox();
    	}
    override function destroy()
    	{
    		sustainSprite = FlxDestroyUtil.destroy(sustainSprite);
    		super.destroy();
    	}
    override function draw()
    	{
    		if(sustainSprite != null && sustainSprite.exists && sustainSprite.visible && sustainLength > 0)
    		{
    			sustainSprite.x = this.x + this.width/2 - sustainSprite.width/2;
    			sustainSprite.y = this.y + this.height/2;
    			sustainSprite.alpha = this.alpha;
    			sustainSprite.draw();
    		}
    		super.draw();

    		if(_noteTypeText != null && _noteTypeText.exists && _noteTypeText.visible)
    		{
    			_noteTypeText.x = this.x + this.width/2 - _noteTypeText.width/2;
    			_noteTypeText.y = this.y + this.height/2 - _noteTypeText.height/2;
    			_noteTypeText.alpha = this.alpha;
    			_noteTypeText.draw();
    		}
    	}
    public function findNoteTypeText(num:Int)
    	{
    		var txt:FlxText = null;
    		if(num != 0)
    		{
    			if(!noteTypeTexts.exists(num))
    			{
    				txt = new FlxText(0, 0, ChartingState.GRID_SIZE, (num > 0) ? Std.string(num) : '?', 16);
    				txt.autoSize = false;
    				txt.alignment = CENTER;
    				txt.borderStyle = SHADOW;
    				txt.shadowOffset.set(2, 2);
    				txt.borderColor = FlxColor.BLACK;
    				txt.scrollFactor.x = 0;
    				noteTypeTexts.set(num, txt);
    			}
    			else txt = noteTypeTexts.get(num);
    		}
    		return (_noteTypeText = txt);
    	}
    public function getNoteSkin():Dynamic {
        throw new haxe.Exception("TODO states.editors.content.MetaNote.getNoteSkin");
    }
    function get_hasSustain() return (!isEvent && sustainLength > 0);

    	public function updateSustainToZoom(stepCrochet:Float, zoom:Float = 1)
    	{
    		if(_lastZoom == zoom) return;
    		setSustainLength(sustainLength, stepCrochet, zoom);
    	}
    public function new(time:Float, data:Int, songData:Array<Dynamic>)
    	{
    		super(time, data, null, false, true);
    		this.songData = songData;
    		this.strumTime = time;
    		this.chartNoteData = data;
    	}
    public function refreshSustainAssets():Dynamic {
        throw new haxe.Exception("TODO states.editors.content.MetaNote.refreshSustainAssets");
    }
    public function setStrumTime(v:Float)
    	{
    		this.songData[0] = v;
    		this.strumTime = v;
    	}
    public function setSustainLength(v:Float, stepCrochet:Float, zoom:Float = 1)
    	{
    		_lastZoom = zoom;
    		v = Math.round(v / (stepCrochet / 2)) * (stepCrochet / 2);
    		songData[2] = sustainLength = Math.max(Math.min(v, stepCrochet * 128), 0);

    		if(sustainLength > 0)
    		{
    			if(sustainSprite == null)
    			{
    				sustainSprite = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
    				sustainSprite.scrollFactor.x = 0;
    			}
    			sustainSprite.setGraphicSize(8, Math.max(ChartingState.GRID_SIZE/4, (Math.round((v * ChartingState.GRID_SIZE + ChartingState.GRID_SIZE) / stepCrochet) * zoom) - ChartingState.GRID_SIZE/2));
    			sustainSprite.updateHitbox();
    		}
    	}
    public function updateSustainToStepCrochet(stepCrochet:Float)
    	{
    		if(_lastZoom < 0) return;
    		setSustainLength(sustainLength, stepCrochet, _lastZoom);
    	}
    public function updateSustainToZoom(stepCrochet:Float, zoom:Float = 1)
    	{
    		if(_lastZoom == zoom) return;
    		setSustainLength(sustainLength, stepCrochet, zoom);
    	}
}
