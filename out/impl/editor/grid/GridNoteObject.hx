package editor.grid;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 /home/user/psych-1.0.4/source/objects/Note.hx 的同名方法（逐字搬运，未做语义改写）。
// 命中 2 / 40，未命中 38（见文件尾 TODO）。

class GridNoteObject {
    	public function new(strumTime:Float, noteData:Int, ?prevNote:Note, ?sustainNote:Bool = false, ?inEditor:Bool = false, ?createdFrom:Dynamic = null)
    	{
    		super();
    
    		animation = new PsychAnimationController(this);
    
    		antialiasing = ClientPrefs.data.antialiasing;
    		if(createdFrom == null) createdFrom = PlayState.instance;
    
    		if (prevNote == null)
    			prevNote = this;
    
    		this.prevNote = prevNote;
    		isSustainNote = sustainNote;
    		this.inEditor = inEditor;
    		this.moves = false;
    
    		x += (ClientPrefs.data.middleScroll ? PlayState.STRUM_X_MIDDLESCROLL : PlayState.STRUM_X) + 50;
    		// MAKE SURE ITS DEFINITELY OFF SCREEN?
    		y -= 2000;
    		this.strumTime = strumTime;
    		if(!inEditor) this.strumTime += ClientPrefs.data.noteOffset;
    
    		this.noteData = noteData;
    
    		if(noteData > -1)
    		{
    			rgbShader = new RGBShaderReference(this, initializeGlobalRGBShader(noteData));
    			if(PlayState.SONG != null && PlayState.SONG.disableNoteRGB) rgbShader.enabled = false;
    			texture = '';
    
    			x += swagWidth * (noteData);
    			if(!isSustainNote && noteData < colArray.length) { //Doing this 'if' check to fix the warnings on Senpai songs
    				var animToPlay:String = '';
    				animToPlay = colArray[noteData % colArray.length];
    				animation.play(animToPlay + 'Scroll');
    			}
    		}
    
    		// trace(prevNote);
    
    		if(prevNote != null)
    			prevNote.nextNote = this;
    
    		if (isSustainNote && prevNote != null)
    		{
    			alpha = 0.6;
    			multAlpha = 0.6;
    			hitsoundDisabled = true;
    			if(ClientPrefs.data.downScroll) flipY = true;
    
    			offsetX += width / 2;
    			copyAngle = false;
    
    			animation.play(colArray[noteData % colArray.length] + 'holdend');
    
    			updateHitbox();
    
    			offsetX -= width / 2;
    
    			if (PlayState.isPixelStage)
    				offsetX += 30;
    
    			if (prevNote.isSustainNote)
    			{
    				prevNote.animation.play(colArray[prevNote.noteData % colArray.length] + 'hold');
    
    				prevNote.scale.y *= Conductor.stepCrochet / 100 * 1.05;
    				if(createdFrom != null && createdFrom.songSpeed != null) prevNote.scale.y *= createdFrom.songSpeed;
    
    				if(PlayState.isPixelStage) {
    					prevNote.scale.y *= 1.19;
    					prevNote.scale.y *= (6 / height); //Auto adjust note size
    				}
    				prevNote.updateHitbox();
    				// prevNote.setGraphicSize();
    			}
    
    			if(PlayState.isPixelStage)
    			{
    				scale.y *= PlayState.daPixelZoom;
    				updateHitbox();
    			}
    			earlyHitMult = 0;
    		}
    		else if(!isSustainNote)
    		{
    			centerOffsets();
    			centerOrigin();
    		}
    		x += offsetX;
    	}

    	override function update(elapsed:Float)
    	{
    		super.update(elapsed);
    
    		if (mustPress)
    		{
    			canBeHit = (strumTime > Conductor.songPosition - (Conductor.safeZoneOffset * lateHitMult) &&
    						strumTime < Conductor.songPosition + (Conductor.safeZoneOffset * earlyHitMult));
    
    			if (strumTime < Conductor.songPosition - Conductor.safeZoneOffset && !wasGoodHit)
    				tooLate = true;
    		}
    		else
    		{
    			canBeHit = false;
    
    			if (!wasGoodHit && strumTime <= Conductor.songPosition)
    			{
    				if(!isSustainNote || (prevNote.wasGoodHit && !ignoreNote))
    					wasGoodHit = true;
    			}
    		}
    
    		if (tooLate && !inEditor)
    		{
    			if (alpha > 0.3)
    				alpha = 0.3;
    		}
    	}

    public function draw():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.draw");
    }

    public function markDirty():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.markDirty");
    }

    public function getNoteCount():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.getNoteCount");
    }

    public function clearNotes():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.clearNotes");
    }

    public function addNoteAt():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.addNoteAt");
    }

    public function removeNoteAt():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.removeNoteAt");
    }

    public function removeNote():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.removeNote");
    }

    public function toggleNoteAt():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.toggleNoteAt");
    }

    public function findNoteAt():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.findNoteAt");
    }

    public function setNoteSustainSteps():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.setNoteSustainSteps");
    }

    public function getNoteEndStep():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.getNoteEndStep");
    }

    public function hitTestScreen():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.hitTestScreen");
    }

    public function refreshVisuals():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.refreshVisuals");
    }

    public function _lowerBoundStep():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject._lowerBoundStep");
    }

    public function noteStepEqual():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.noteStepEqual");
    }

    public function screenXInLane():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.screenXInLane");
    }

    public function pointInRect():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.pointInRect");
    }

    public function rectVisible():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.rectVisible");
    }

    public function normalizeSustainSteps():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.normalizeSustainSteps");
    }

    public function normalizeStep():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.normalizeStep");
    }

    public function findNoteIndex():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.findNoteIndex");
    }

    public function ensurePoolCapacity():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.ensurePoolCapacity");
    }

    public function loadNoteAtlas():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.loadNoteAtlas");
    }

    public function makePooledNoteSprite():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.makePooledNoteSprite");
    }

    public function makePooledSustainBodySprite():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.makePooledSustainBodySprite");
    }

    public function makePooledSustainHandleSprite():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.makePooledSustainHandleSprite");
    }

    public function computeHeadRect():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.computeHeadRect");
    }

    public function computeSustainBodyRect():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.computeSustainBodyRect");
    }

    public function computeSustainHandleRect():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.computeSustainHandleRect");
    }

    public function setLaneNoteColor():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.setLaneNoteColor");
    }

    public function setLaneSustainColor():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.setLaneSustainColor");
    }

    public function laneToAnim():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.laneToAnim");
    }

    public function getDirectionOffset():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.getDirectionOffset");
    }

    public function defaultDirectionOffsetsX():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.defaultDirectionOffsetsX");
    }

    public function defaultDirectionOffsetsY():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.defaultDirectionOffsetsY");
    }

    public function needsRefresh():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.needsRefresh");
    }

    public function getHeadStepSpan():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.getHeadStepSpan");
    }

    public function boot():Dynamic {
        throw new haxe.Exception("TODO GridNoteObject.boot");
    }

}
