package editor.grid;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 /home/user/psych-1.0.4/source/states/editors/ChartingState.hx 的同名方法（逐字搬运，未做语义改写）。
// 命中 2 / 52，未命中 50（见文件尾 TODO）。

class EditorGrid {
    	public function new(?shouldReset:Bool = true)
    	{
    		this._shouldReset = shouldReset;
    		super();
    	}

    	override function update(elapsed:Float)
    	{
    		if(!fileDialog.completed)
    		{
    			lastFocus = PsychUIInputText.focusOn;
    			return;
    		}
    
    		for (num => key in keysArray)
    			_keysPressedBuffer[num] = FlxG.keys.checkStatus(key, JUST_PRESSED);
    
    		if(autoSaveCap > 0)
    		{
    			autoSaveTime += elapsed / 60.0;
    			//trace(autoSaveTime);
    			//#if debug if(FlxG.keys.justPressed.J) autoSaveTime += 20/60.0; #end
    			if(autoSaveTime >= autoSaveCap #if debug || FlxG.keys.justPressed.NUMPADMULTIPLY #end)
    			{
    				FlxTween.cancelTweensOf(autoSaveIcon);
    				autoSaveTime = 0;
    				autoSaveIcon.alpha = 0;
    				updateChartData();
    				var chartName:String = 'unknown';
    				if(Song.chartPath != null)
    				{
    					chartName = Song.chartPath.replace('\\', '/');
    					chartName = chartName.substring(chartName.lastIndexOf('/')+1, chartName.lastIndexOf('.'));
    				}
    				chartName += DateTools.format(Date.now(), '_%Y-%m-%d_%H-%M-%S');
    				var songCopy:SwagSong = Reflect.copy(PlayState.SONG);
    				Reflect.setField(songCopy, '__original_path', Song.chartPath);
    				var dataToSave:String = haxe.Json.stringify(songCopy);
    				//trace(chartName, dataToSave);
    				if(!FileSystem.isDirectory('backups')) FileSystem.createDirectory('backups');
    				File.saveContent('backups/$chartName.$BACKUP_EXT', dataToSave);
    
    				if(backupLimit > 0)
    				{
    					var files:Array<String> = FileSystem.readDirectory('backups/').filter((file:String) -> file.endsWith('.$BACKUP_EXT'));
    					if(files.length > backupLimit)
    					{
    						var incorrect:Array<String> = [];
    						var map:Map<String, Float> = [];
    						for(file in files)
    						{
    							var split:Array<String> = file.split('_');
    							if(split.length > 2) //is properly formatted
    							{
    								try
    								{
    									var timeStr:String = split[split.length-1].replace('-', ':');
    									timeStr = timeStr.substr(0, timeStr.indexOf('.'));
    
    									var fileJoin:String = split[split.length-2] + ' ' + timeStr;
    									var date:Date = Date.fromString(fileJoin);
    									//trace(fileJoin, date.getTime());
    									map.set(file, date.getTime());
    								}
    								catch(e:Exception)
    								{
    									incorrect.push(file);
    								}
    							}
    							else incorrect.push(file);
    						}
    
    						if(incorrect.length > 0) files = files.filter((file:String) -> !incorrect.contains(file));
    						files.sort(function(a:String, b:String) return map.get(a) > map.get(b) ? 1 : -1);
    
    						while(files.length > backupLimit)
    						{
    							var file = files.shift();
    							//trace('removed $file');
    							try
    							{
    								FileSystem.deleteFile('backups/$file');
    							}
    							catch(e:Exception) {}
    						}
    					}
    				}
    
    				FlxTween.tween(autoSaveIcon, {alpha: 1}, 0.5, {onComplete: function(_)
    					FlxTween.tween(autoSaveIcon, {alpha: 0}, 0.5, {startDelay: 2})
    				});
    			}
    		}
    
    		ClientPrefs.toggleVolumeKeys(PsychUIInputText.focusOn == null);
    
    		var lastTime:Float = Conductor.songPosition;
    		outputAlpha = Math.max(0, outputAlpha - elapsed);
    		var holdingAlt:Bool = FlxG.keys.pressed.ALT;
    		if(FlxG.sound.music != null)
    		{
    			if(PsychUIInputText.focusOn == null) //If not typing anything
    			{
    				if(FlxG.keys.justPressed.F12)
    				{
    					super.update(elapsed);
    					openEditorPlayState();
    					lastFocus = PsychUIInputText.focusOn;
    					return;
    				}
    				else if(FlxG.keys.justPressed.F1)
    				{
    					var vis:Bool = !fullTipText.visible;
    					tipBg.visible = tipBg.active = fullTipText.visible = fullTipText.active = vis;
    				}
    
    				var goingBack:Bool = false;
    				if(FlxG.keys.pressed.RBRACKET || (FlxG.keys.pressed.LBRACKET && (goingBack = true)))
    				{
    					if(holdingAlt)
    					{
    						if(playbackRate != 1)
    						{
    							playbackRate = 1;
    							setPitch();
    						}
    					}
    					else
    					{
    						playbackRate = FlxMath.bound(playbackRate + elapsed * (!goingBack ? 1 : -1), playbackSlider.min, playbackSlider.max);
    						setPitch();
    					}
    					playbackSlider.value = playbackRate;
    				}
    
    				if(vortexEnabled && _keysPressedBuffer.contains(true))
    				{
    					var typeSelected:String = noteTypes[noteTypeDropDown.selectedIndex];
    					if(typeSelected != null)
    					{
    						typeSelected = typeSelected.trim();
    						if(typeSelected.length < 1) typeSelected = null;
    					}
    
    					var sectionStart:Float = cachedSectionTimes[curSec];
    					var strumTime:Float = Conductor.songPosition - sectionStart;
    					strumTime -= strumTime % (Conductor.stepCrochet * 16 / curQuant);
    					strumTime += sectionStart;
    
    					trace('Vortex editor press at time: $strumTime');
    					var deletedNotes:Array<MetaNote> = [];
    					var addedNotes:Array<MetaNote> = [];
    					for (num => press in _keysPressedBuffer)
    					{
    						if(!press) continue;
    
    						// Try to find a note to delete first
    						var didDelete:Bool = false;
    						for (note in curRenderedNotes)
    						{
    							if(note == null || note.isEvent) continue;
    
    							if(note.songData[1] == num && Math.abs(strumTime - note.strumTime) < 1)
    							{
    								deletedNotes.push(note);
    								didDelete = true;
    								break;
    							}
    						}
    
    						if(didDelete) continue;
    
    						// If no notes were found, add a new in its place
    						var didAdd:Bool = false;
    						var noteSetupData:Array<Dynamic> = [strumTime, num, 0];
    						if(typeSelected != null) noteSetupData.push(typeSelected);
    	
    						var noteAdded:MetaNote = createNote(noteSetupData);
    						for (num in sectionFirstNoteID...notes.length)
    						{
    							var note = notes[num];
    							if(note.strumTime >= strumTime)
    							{
    								notes.insert(num, noteAdded);
    								didAdd = true;
    								break;
    							}
    						}
    						if(!didAdd) notes.push(noteAdded);
    						addedNotes.push(noteAdded);
    					}
    
    					if(deletedNotes.length > 0)
    					{
    						var wasSelected:Bool = false;
    						for (note in deletedNotes)
    						{
    							if(selectedNotes.contains(note))
    							{
    								selectedNotes.remove(note);
    								wasSelected = true;
    							}
    							notes.remove(note);
    						}
    						if(wasSelected) onSelectNote();
    						addUndoAction(DELETE_NOTE, {notes: deletedNotes});
    					}
    					if(addedNotes.length > 0)
    						addUndoAction(ADD_NOTE, {notes: addedNotes});
    
    					softReloadNotes(true);
    				}
    				else if(FlxG.keys.justPressed.A != FlxG.keys.justPressed.D && !holdingAlt)
    				{
    					if(FlxG.sound.music.playing)
    						setSongPlaying(false);
    
    					var shiftAdd:Int = FlxG.keys.pressed.SHIFT ? 4 : 1;
    
    					if(FlxG.keys.justPressed.A)
    					{
    						if(curSec - shiftAdd < 0) shiftAdd = curSec;
    
    						if(shiftAdd > 0)
    						{
    							loadSection(curSec - shiftAdd);
    							Conductor.songPosition = FlxG.sound.music.time = cachedSectionTimes[curSec] - Conductor.offset + 0.000001;
    						}
    					}
    					else if(FlxG.keys.justPressed.D)
    					{
    						if(curSec + shiftAdd >= PlayState.SONG.notes.length) shiftAdd = PlayState.SONG.notes.length - curSec - 1;
    						
    						if(shiftAdd > 0)
    						{
    							loadSection(curSec + shiftAdd);
    							Conductor.songPosition = FlxG.sound.music.time = cachedSectionTimes[curSec] - Conductor.offset + 0.000001;
    						}
    					}
    				}
    				else if(FlxG.keys.justPressed.HOME)
    				{
    					setSongPlaying(false);
    					Conductor.songPosition = FlxG.sound.music.time = 0;
    					loadSection(0);
    				}
    				else if(FlxG.keys.justPressed.END)
    				{
    					setSongPlaying(false);
    					Conductor.songPosition = FlxG.sound.music.time = FlxG.sound.music.length - 1;
    					loadSection(PlayState.SONG.notes.length - 1);
    				}
    				else if(FlxG.keys.justPressed.R)
    				{
    					var timeToGoBack:Float = 0;
    					if(!FlxG.keys.pressed.SHIFT) timeToGoBack = cachedSectionTimes[curSec] + (curSec > 0 ? 0.000001 : 0);
    					else loadSection(0);
    					Conductor.songPosition = FlxG.sound.music.time = vocals.time = opponentVocals.time = timeToGoBack;
    				}
    				else if(FlxG.keys.pressed.W != FlxG.keys.pressed.S || FlxG.mouse.wheel != 0)
    				{
    					if(FlxG.sound.music.playing)
    						setSongPlaying(false);
    
    					if(mouseSnapCheckBox.checked && FlxG.mouse.wheel != 0)
    					{
    						var snap:Float = Conductor.stepCrochet / (curQuant/16) / curZoom;
    						var timeAdd:Float = (FlxG.keys.pressed.SHIFT ? 4 : 1) / (holdingAlt ? 4 : 1) * -FlxG.mouse.wheel * snap;
    						var time:Float = Math.round((FlxG.sound.music.time + timeAdd) / snap) * snap;
    						if(time > 0) time += 0.000001; //goes at the start of a section more properly
    						FlxG.sound.music.time = time;
    					}
    					else
    					{
    						var speedMult:Float = (FlxG.keys.pressed.SHIFT ? 4 : 1) * (FlxG.mouse.wheel != 0 ? 4 : 1) / (holdingAlt ? 4 : 1);
    						if(FlxG.keys.pressed.W || FlxG.mouse.wheel > 0)
    							FlxG.sound.music.time -= Conductor.crochet * speedMult * 1.5 * elapsed / curZoom;
    						else if(FlxG.keys.pressed.S || FlxG.mouse.wheel < 0)
    							FlxG.sound.music.time += Conductor.crochet * speedMult * 1.5 * elapsed / curZoom;
    					}
    
    					FlxG.sound.music.time = FlxMath.bound(FlxG.sound.music.time, 0, FlxG.sound.music.length - 1);
    					if(FlxG.sound.music.playing) setSongPlaying(!FlxG.sound.music.playing);
    				}
    				else if(FlxG.keys.justPressed.SPACE)
    				{
    					setSongPlaying(!FlxG.sound.music.playing);
    				}
    			}
    
    			if(!songFinished) Conductor.songPosition = FlxMath.bound(FlxG.sound.music.time + Conductor.offset, 0, FlxG.sound.music.length - 1);
    			updateScrollY();
    		}
    
    		super.update(elapsed);
    		
    		if(songFinished)
    		{
    			onSongComplete();
    			lastTime = FlxG.sound.music.time;
    			songFinished = false;
    		}
    		else if(FlxG.sound.music != null)
    		{
    			if(FlxG.sound.music.time >= vocals.length)
    				vocals.pause();
    			if(FlxG.sound.music.time >= opponentVocals.length)
    				opponentVocals.pause();
    
    			while(curSec > 0 && Conductor.songPosition < cachedSectionTimes[curSec])
    				loadSection(curSec - 1);
    			while(curSec < cachedSectionTimes.length - 1 && Conductor.songPosition >= cachedSectionTimes[curSec + 1])
    				loadSection(curSec + 1);
    		}
    
    		if(PsychUIInputText.focusOn == null && lastFocus == null)
    		{
    			var doCut:Bool = false;
    			var canContinue:Bool = true;
    			if(FlxG.keys.justPressed.ENTER)
    			{
    				goToPlayState();
    				return;
    			}
    			else if(FlxG.keys.pressed.CONTROL && !isMovingNotes && (FlxG.keys.justPressed.Z || FlxG.keys.justPressed.Y || FlxG.keys.justPressed.X ||
    				FlxG.keys.justPressed.C || FlxG.keys.justPressed.V || FlxG.keys.justPressed.A || FlxG.keys.justPressed.S))
    			{
    				canContinue = false;
    				if(FlxG.keys.justPressed.Z)
    					undo();
    				else if(FlxG.keys.justPressed.Y)
    					redo();
    				else if((doCut = FlxG.keys.justPressed.X) || FlxG.keys.justPressed.C) // Cut (Ctrl + X) and Copy (Ctrl + C)
    				{
    					if(selectedNotes.length > 0)
    					{
    						copiedNotes = [];
    						copiedEvents = [];
    						var pushedNotes:Array<Array<Dynamic>> = [];
    
    						for (note in selectedNotes)
    						{
    							if(note == null) continue;
    
    							var copied:Array<Dynamic> = makeNoteDataCopy(note.songData, note.isEvent);
    							pushedNotes.push(copied);
    							if(note.isEvent) copiedEvents.push(copied);
    							else copiedNotes.push(copied);
    						}
    						pushedNotes.sort((a:Array<Dynamic>, b:Array<Dynamic>) -> FlxSort.byValues(FlxSort.ASCENDING, a[0], b[0]));
    						
    						var minTime:Float = pushedNotes[0][0];
    						for (note in pushedNotes)
    							note[0] -= minTime;
    					}
    				}
    				else if(FlxG.keys.justPressed.V) // Paste (Ctrl + V)
    				{
    					if(copiedNotes.length > 0 || copiedEvents.length > 0)
    					{
    						selectionBox.visible = false;
    						stopMovingNotes();
    						resetSelectedNotes();
    						selectedNotes = pasteCopiedNotesToSection();
    						selectedNotes.sort(PlayState.sortByTime);
    
    						var didFind:Bool = false;
    						var minNoteData:Float = Math.POSITIVE_INFINITY;
    						for (note in selectedNotes)
    						{
    							if(note == null || note.isEvent) continue;
    
    							if(minNoteData > note.songData[1]) minNoteData = note.songData[1];
    							didFind = true;
    						}
    						if(!didFind) minNoteData = 0;
    						
    						var pushedNotes:Array<MetaNote> = [];
    						var pushedEvents:Array<EventMetaNote> = [];
    						for (note in selectedNotes)
    						{
    							if(note == null) continue;
    
    							if(!note.isEvent)
    							{
    								note.changeNoteData(Std.int(note.songData[1] - minNoteData));
    								pushedNotes.push(note);
    							}
    							else pushedEvents.push(cast (note, EventMetaNote));
    						}
    						addUndoAction(ADD_NOTE, {notes: pushedNotes, events: pushedEvents});
    						moveSelectedNotes(Std.int(minNoteData), selectedNotes[0].y);
    					}
    				}
    				else if(FlxG.keys.justPressed.A) // Select All (Ctrl + A)
    				{
    					var sel = selectedNotes;
    					selectedNotes = curRenderedNotes.members.copy();
    					addUndoAction(SELECT_NOTE, {old: sel, current: selectedNotes.copy()});
    					onSelectNote();
    					trace('Notes selected: ' + selectedNotes.length);
    				}
    				else if(FlxG.keys.justPressed.S) // Save (Ctrl + S)
    					saveChart();
    			}
    			
    			if(doCut || FlxG.keys.justPressed.DELETE || FlxG.keys.justPressed.BACKSPACE || (isMovingNotes && (FlxG.mouse.justPressedRight || FlxG.keys.justPressed.ESCAPE))) // Delete button
    			{
    				if(selectedNotes.length > 0)
    				{
    					var removedNotes:Array<MetaNote> = [];
    					var removedEvents:Array<EventMetaNote> = [];
    					while(selectedNotes.length > 0)
    					{
    						var note:MetaNote = selectedNotes[0];
    						selectedNotes.shift();
    						if(note == null) continue;
    		
    						var kind:String = !note.isEvent ? 'note' : 'event';
    						trace('Removed $kind at time: ${note.strumTime}');
    						if(!note.isEvent)
    						{
    							notes.remove(note);
    							removedNotes.push(note);
    						}
    						else
    						{
    							var ev:EventMetaNote = cast (note, EventMetaNote);
    							events.remove(ev);
    							removedEvents.push(ev);
    						}
    					}
    					movingNotes.clear();
    					isMovingNotes = false;
    					selectedNotes = [];
    					onSelectNote();
    					softReloadNotes();
    					addUndoAction(DELETE_NOTE, {notes: removedNotes, events: removedEvents});
    				}
    			}
    			else if(canContinue)
    			{
    				if(FlxG.keys.justPressed.LEFT != FlxG.keys.justPressed.RIGHT) //Lower/Higher quant
    				{
    					if(FlxG.keys.justPressed.LEFT)
    						curQuant = quantizations[Std.int(Math.max(quantizations.indexOf(curQuant) - 1, 0))];
    					else
    						curQuant = quantizations[Std.int(Math.min(quantizations.indexOf(curQuant) + 1, quantizations.length - 1))];
    					forceDataUpdate = true;
    				}
    				else if(FlxG.keys.justPressed.Z != FlxG.keys.justPressed.X) //Decrease/Increase Zoom
    				{
    					if(FlxG.keys.justPressed.Z)
    						curZoom = zoomList[Std.int(Math.max(zoomList.indexOf(curZoom) - 1, 0))];
    					else
    						curZoom = zoomList[Std.int(Math.min(zoomList.indexOf(curZoom) + 1, zoomList.length - 1))];
    	
    					notes.sort(PlayState.sortByTime);
    					var noteSec:Int = 0;
    					var nextSectionTime:Float = cachedSectionTimes[noteSec + 1];
    					var curSectionTime:Float = cachedSectionTimes[noteSec];
    					for (num => note in notes)
    					{
    						if(note == null) continue;
    			
    						while(cachedSectionTimes[noteSec + 1] <= note.strumTime)
    						{
    							noteSec++;
    							nextSectionTime = cachedSectionTimes[noteSec + 1];
    							curSectionTime = cachedSectionTimes[noteSec];
    						}
    						positionNoteYOnTime(note, noteSec);
    						note.updateSustainToZoom(cachedSectionCrochets[noteSec] / 4, curZoom);
    					}
    	
    					for (event in events)
    					{
    						var secNum:Int = 0;
    						for (time in cachedSectionTimes)
    						{
    							if(time > event.strumTime) break;
    							secNum++;
    						}
    						positionNoteYOnTime(event, secNum);
    					}
    					loadSection();
    					showOutput('Zoom: ${Math.round(curZoom * 100)}%');
    					updateScrollY();
    				}
    			}
    		}
    
    		if(selectionBox.visible)
    		{
    			if(FlxG.mouse.releasedRight)
    			{
    				var sel = selectedNotes.copy();
    				updateSelectionBox();
    				if(!FlxG.keys.pressed.SHIFT && !holdingAlt)
    					resetSelectedNotes();
    
    				var selectionBounds = selectionBox.getScreenBounds(null, camUI);
    				for (note in curRenderedNotes)
    				{
    					if(note == null) continue;
    
    					if(!selectedNotes.contains(note) || holdingAlt /*&& FlxG.overlap(selectionBox, note)*/) //overlap doesnt work here
    					{
    						var noteBounds = note.getScreenBounds(null, camUI);
    						noteBounds.top -= scrollY;
    						noteBounds.bottom -= scrollY;
    
    						if(selectionBounds.overlaps(noteBounds))
    						{
    							if(holdingAlt && selectedNotes.contains(note))
    							{
    								selectedNotes.remove(note);
    								note.colorTransform.redMultiplier = note.colorTransform.greenMultiplier = note.colorTransform.blueMultiplier = 1;
    								if(note.animation.curAnim != null) note.animation.curAnim.curFrame = 0;
    							}
    							else selectedNotes.push(note);
    							onSelectNote();
    						}
    					}
    				}
    				selectionBox.visible = false;
    				addUndoAction(SELECT_NOTE, {old: sel, current: selectedNotes.copy()});
    			}
    			else if(FlxG.mouse.justMoved)
    				updateSelectionBox();
    		}
    		else if(FlxG.mouse.pressedRight && (FlxG.mouse.deltaScreenX != 0 || FlxG.mouse.deltaScreenY != 0))
    		{
    			selectionBox.setPosition(FlxG.mouse.screenX, FlxG.mouse.screenY);
    			selectionStart.set(FlxG.mouse.screenX, FlxG.mouse.screenY);
    			selectionBox.visible = true;
    			updateSelectionBox();
    		}
    		
    		if(FlxG.mouse.justPressed && (FlxG.mouse.overlaps(mainBox.bg) || FlxG.mouse.overlaps(infoBox.bg)))
    			ignoreClickForThisFrame = true;
    
    		var minX:Float = gridBg.x;
    		if(SHOW_EVENT_COLUMN && lockedEvents) minX += GRID_SIZE;
    
    		if(isMovingNotes && FlxG.mouse.justReleased)
    			stopMovingNotes();
    
    		if(FlxG.mouse.x >= minX && FlxG.mouse.x < gridBg.x + gridBg.width)
    		{
    			var diffX:Float = FlxG.mouse.x - gridBg.x;
    			var diffY:Float = FlxG.mouse.y - gridBg.y;
    			if(!FlxG.keys.pressed.SHIFT)
    				diffY -= diffY % (GRID_SIZE / (curQuant/16));
    
    			if(nextGridBg.visible) diffY = Math.min(diffY, gridBg.height + nextGridBg.height);
    			else diffY = Math.min(diffY, gridBg.height);
    
    			if(prevGridBg.visible) diffY = Math.max(diffY, -prevGridBg.height);
    			else diffY = Math.max(diffY, 0);
    
    			var noteData:Int = Math.floor(diffX / GRID_SIZE);
    			dummyArrow.visible = !selectionBox.visible;
    			dummyArrow.x = gridBg.x + noteData * GRID_SIZE;
    			if(SHOW_EVENT_COLUMN)
    				noteData--;
    
    			if(FlxG.keys.pressed.SHIFT || FlxG.mouse.y >= gridBg.y || !prevGridBg.visible)
    				dummyArrow.y = gridBg.y + diffY;
    			else
    			{
    				var t:Float = (diffY - (GRID_SIZE / (curQuant/16)));
    				if(FlxG.mouse.y >= gridBg.y) t *= curZoom;
    				dummyArrow.y = gridBg.y + t;
    			}
    
    			if(isMovingNotes)
    			{
    				// Move note data
    				var nData:Int = Std.int(Math.max(0, noteData));
    				if(movingNotesLastData != nData)
    				{
    					var isFirst:Bool = true;
    					var movingNotesMinData:Int = 0;
    					var movingNotesMaxData:Int = 0;
    					for (note in selectedNotes) //Find boundaries first
    					{
    						if(note == null || note.isEvent) continue;
    	
    						var data:Int = note.songData[1];
    						if(isFirst || data < movingNotesMinData) movingNotesMinData = data;
    						if(data > movingNotesMaxData) movingNotesMaxData = data;
    						isFirst = false;
    					}
    
    					var diff:Int = nData - movingNotesLastData;
    					var maxn:Int = (GRID_PLAYERS * GRID_COLUMNS_PER_PLAYER) - 1;
    					movingNotesMinData += diff;
    					movingNotesMaxData += diff;
    					if(movingNotesMinData < 0)
    						diff -= movingNotesMinData;
    					else if(movingNotesMaxData > maxn)
    						diff -= movingNotesMaxData - maxn;
    
    					for (note in movingNotes)
    					{
    						if(note == null || note.isEvent) continue; //Events shouldn't change note data as they don't have one
    
    						note.changeNoteData(note.songData[1] + diff);
    						positionNoteXByData(note);
    					}
    				}
    				movingNotesLastData = nData;
    
    				// Move note strum time
    				if(dummyArrow.y != movingNotesLastY)
    				{
    					var diff:Float = dummyArrow.y - movingNotesLastY;
    					var curSecRow:Int = 0;
    					for (note in movingNotes) //Try to figure out new strum time for the notes, DEFINITELY INACCURATE WITH BPM CHANGING, ALTHOUGH UNTESTED
    					{
    						if(note == null) continue;
    
    						note.chartY += diff;
    						var row:Float = (note.chartY / GRID_SIZE) * curZoom;
    						while(curSecRow + 1 < cachedSectionRow.length && cachedSectionRow[curSecRow] <= row)
    						{
    							curSecRow++;
    						}
    
    						note.setStrumTime(Math.max(-5000, note.strumTime + (diff * cachedSectionCrochets[curSecRow] / 4) / GRID_SIZE * curZoom));
    						positionNoteYOnTime(note, curSecRow);
    						if(note.isEvent) cast (note, EventMetaNote).updateEventText();
    					}
    					movingNotesLastY = dummyArrow.y;
    				}
    			}
    			else if(FlxG.mouse.justPressed && !ignoreClickForThisFrame)
    			{
    				if(FlxG.keys.pressed.CONTROL && FlxG.mouse.justPressed)
    				{
    					if(selectedNotes.length > 0)
    						moveSelectedNotes(noteData, dummyArrow.y);
    					else
    						showOutput('You must select notes to move them!', true);
    				}
    				else if(FlxG.mouse.x >= gridBg.x && FlxG.mouse.x < gridBg.x + gridBg.width)
    				{
    					var closeNotes:Array<MetaNote> = curRenderedNotes.members.filter(function(note:MetaNote)
    					{
    						var chartY:Float = FlxG.mouse.y - note.chartY;
    						return ((note.isEvent && noteData < 0) || (!note.isEvent && note.songData[1] == noteData)) && chartY >= 0 && chartY < GRID_SIZE;
    					});
    					closeNotes.sort(function(a:MetaNote, b:MetaNote) return Math.abs(a.strumTime - FlxG.mouse.y) < Math.abs(b.strumTime - FlxG.mouse.y) ? 1 : -1);
    
    					var closest = closeNotes[0];
    					if(closest != null && (!closest.isEvent || !lockedEvents))
    					{
    						if(FlxG.keys.pressed.SHIFT || holdingAlt) // Select Note/Event
    						{
    							var sel = selectedNotes.copy();
    							if(!selectedNotes.contains(closest))
    							{
    								selectedNotes.push(closest);
    								addUndoAction(SELECT_NOTE, {old: sel, current: selectedNotes.copy()});
    							}
    							else if(!holdingAlt)
    							{
    								resetSelectedNotes();
    								selectedNotes.remove(closest);
    								addUndoAction(SELECT_NOTE, {old: sel, current: selectedNotes.copy()});
    							}
    							trace('Notes selected: ' + selectedNotes.length);
    						}
    						else if(!FlxG.keys.pressed.CONTROL) // Remove Note/Event
    						{
    							var kind:String = !closest.isEvent ? 'note' : 'event';
    							trace('Removed $kind at time: ${closest.strumTime}');
    							if(!closest.isEvent)
    								notes.remove(closest);
    							else
    								events.remove(cast (closest, EventMetaNote));
    
    							selectedNotes.remove(closest);
    							curRenderedNotes.remove(closest, true);
    							addUndoAction(DELETE_NOTE, !closest.isEvent ? {notes: [closest]} : {events: [closest]});
    						}
    						if(selectedNotes.length == 1) onSelectNote();
    						forceDataUpdate = true;
    					}
    					else if(!holdingAlt && FlxG.mouse.y >= gridBg.y && FlxG.mouse.y < gridBg.y + gridBg.height) // Add note
    					{
    						var strumTime:Float = (diffY / GRID_SIZE * Conductor.stepCrochet / curZoom) + cachedSectionTimes[curSec];
    						if(noteData >= 0)
    						{
    							trace('Added note at time: $strumTime');
    							var didAdd:Bool = false;
    
    							var noteSetupData:Array<Dynamic> = [strumTime, noteData, 0];
    							var typeSelected:String = noteTypes[noteTypeDropDown.selectedIndex].trim();
    							if(typeSelected != null && typeSelected.length > 0)
    								noteSetupData.push(typeSelected);
    
    							var noteAdded:MetaNote = createNote(noteSetupData);
    							for (num in sectionFirstNoteID...notes.length)
    							{
    								var note = notes[num];
    								if(note.strumTime >= strumTime)
    								{
    									notes.insert(num, noteAdded);
    									didAdd = true;
    									break;
    								}
    							}
    							if(!didAdd) notes.push(noteAdded);
    
    							if(!holdingAlt)
    								resetSelectedNotes();
    
    							selectedNotes.push(noteAdded);
    							addUndoAction(ADD_NOTE, {notes: [noteAdded]});
    						}
    						else if(!lockedEvents)
    						{
    							trace('Added event at time: $strumTime');
    							var didAdd:Bool = false;
    
    							var eventAdded:EventMetaNote = createEvent([strumTime, [[eventsList[Std.int(Math.max(eventDropDown.selectedIndex, 0))][0], value1InputText.text, value2InputText.text]]]);
    							for (num in sectionFirstEventID...events.length)
    							{
    								var event = events[num];
    								if(event.strumTime >= strumTime)
    								{
    									events.insert(num, eventAdded);
    									didAdd = true;
    									break;
    								}
    							}
    							if(!didAdd) events.push(eventAdded);
    
    							if(!holdingAlt)
    								resetSelectedNotes();
    
    							selectedNotes.push(eventAdded);
    							addUndoAction(ADD_NOTE, {events: [eventAdded]});
    						}
    						onSelectNote();
    						softReloadNotes();
    					}
    				}
    			}
    		}
    		else if(!ignoreClickForThisFrame)
    		{
    			if(FlxG.mouse.justPressed)
    				resetSelectedNotes();
    
    			dummyArrow.visible = false;
    		}
    		ignoreClickForThisFrame = false;
    
    		if(Conductor.songPosition != lastTime || forceDataUpdate)
    		{
    			var curTime:String = FlxStringUtil.formatTime(Conductor.songPosition / 1000, true);
    			var songLength:String = (FlxG.sound.music != null) ? FlxStringUtil.formatTime(FlxG.sound.music.length / 1000, true) : '???';
    			var str:String =  '$curTime / $songLength' +
    							  '\n\nSection: $curSec' +
    							  '\nBeat: $curBeat' +
    							  '\nStep: $curStep' +
    							  '\n\nBeat Snap: ${curQuant} / 16' +
    							  '\nSelected: ${selectedNotes.length}';
    
    			if(str != infoText.text)
    			{
    				infoText.text = str;
    				if(infoText.autoSize) infoText.autoSize = false;
    			}
    
    			var vortexPlaying:Bool = (vortexEnabled && FlxG.sound.music != null && FlxG.sound.music.playing);
    			var canPlayHitSound:Bool = (FlxG.sound.music != null && FlxG.sound.music.playing && lastTime < Conductor.songPosition);
    			var hitSoundPlayer:Bool = (hitsoundPlayerStepper.value > 0);
    			var hitSoundOpp:Bool = (hitsoundOpponentStepper.value > 0);
    			for (note in curRenderedNotes)
    			{
    				if(note == null || note.isEvent) continue;
    
    				note.alpha = (note.strumTime >= Conductor.songPosition) ? 1 : 0.6;
    				if(Conductor.songPosition > note.strumTime && lastTime <= note.strumTime)
    				{
    					if(canPlayHitSound)
    					{
    						if(hitSoundPlayer && note.mustPress)
    						{
    							FlxG.sound.play(Paths.sound('hitsound'), hitsoundPlayerStepper.value);
    							hitSoundPlayer = false;
    						}
    						else if(hitSoundOpp && !note.mustPress)
    						{
    							FlxG.sound.play(Paths.sound('hitsound'), hitsoundOpponentStepper.value);
    							hitSoundOpp = false;
    						}
    					}
    
    					if(vortexPlaying)
    					{
    						var strumNote:StrumNote = strumLineNotes.members[note.songData[1]];
    						if(strumNote != null)
    						{
    							strumNote.playAnim('confirm', true);
    							strumNote.resetAnim = Math.max(Conductor.stepCrochet * 1.25, note.sustainLength) / 1000 / playbackRate;
    						}
    					}
    				}
    			}
    			forceDataUpdate = false;
    			
    			// moved from beatHit()
    			if(metronomeStepper.value > 0 && lastBeatHit != curBeat)
    				FlxG.sound.play(Paths.sound('Metronome_Tick'), metronomeStepper.value);
    
    			lastBeatHit = curBeat;
    		}
    
    		if(selectedNotes.length > 0)
    		{
    			noteSelectionSine += elapsed;
    			var sineValue:Float = 0.75 + Math.cos(Math.PI * noteSelectionSine * (isMovingNotes ? 8 : 2)) / 4;
    			//trace(sineValue);
    
    			var qPress = FlxG.keys.justPressed.Q;
    			var ePress = FlxG.keys.justPressed.E;
    			var addSus = (FlxG.keys.pressed.SHIFT ? 4 : 1) * (Conductor.stepCrochet / 2);
    			if(qPress) addSus *= -1;
    
    			if(qPress != ePress && selectedNotes.length != 1)
    				susLengthStepper.value += addSus;
    
    			var noteSec:Int = 0;
    			for (note in selectedNotes)
    			{
    				if(note == null || !note.exists) continue;
    
    				if(!note.isEvent)
    				{
    					if(qPress != ePress)
    					{
    						while(cachedSectionTimes.length > noteSec + 1 && cachedSectionTimes[noteSec + 1] <= note.strumTime)
    							noteSec++;
    
    						note.setSustainLength(note.sustainLength + addSus, cachedSectionCrochets[noteSec] / 4, curZoom);
    						if(selectedNotes.length == 1)
    							susLengthStepper.value = note.sustainLength;
    					}
    					note.animation.update(elapsed); //let selected notes be animated for better visibility
    				}
    				note.colorTransform.redMultiplier = note.colorTransform.greenMultiplier = note.colorTransform.blueMultiplier = sineValue;
    			}
    		}
    		else noteSelectionSine = 0;
    
    		outputTxt.alpha = outputAlpha;
    		outputTxt.visible = (outputAlpha > 0);
    		FlxG.camera.scroll.y = scrollY;
    		lastFocus = PsychUIInputText.focusOn;
    	}

    public function draw():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.draw");
    }

    public function setViewport():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setViewport");
    }

    public function setTiming():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setTiming");
    }

    public function setStyle():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setStyle");
    }

    public function setLaneCount():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setLaneCount");
    }

    public function setLaneWidth():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setLaneWidth");
    }

    public function fitLaneWidthToViewport():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.fitLaneWidthToViewport");
    }

    public function setBasePixelsPerStep():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setBasePixelsPerStep");
    }

    public function set_measureSteps():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.set_measureSteps");
    }

    public function set_snapDivision():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.set_snapDivision");
    }

    public function setZoom():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setZoom");
    }

    public function setScroll():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setScroll");
    }

    public function addScroll():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.addScroll");
    }

    public function setSectionMarkers():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.setSectionMarkers");
    }

    public function refreshGrid():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.refreshGrid");
    }

    public function getPixelsPerStep():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.getPixelsPerStep");
    }

    public function laneToX():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.laneToX");
    }

    public function laneCenterX():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.laneCenterX");
    }

    public function getGridWidth():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.getGridWidth");
    }

    public function getGridHeight():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.getGridHeight");
    }

    public function containsScreenPoint():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.containsScreenPoint");
    }

    public function clampStepToStart():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.clampStepToStart");
    }

    public function originScreenY():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.originScreenY");
    }

    public function stepToLocalY():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.stepToLocalY");
    }

    public function stepToY():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.stepToY");
    }

    public function beatToY():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.beatToY");
    }

    public function timeToY():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.timeToY");
    }

    public function screenToStep():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.screenToStep");
    }

    public function screenToTime():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.screenToTime");
    }

    public function screenToLane():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.screenToLane");
    }

    public function getVisibleStepRange():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.getVisibleStepRange");
    }

    public function stepToSectionIndex():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.stepToSectionIndex");
    }

    public function rebuildStaticBackground():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.rebuildStaticBackground");
    }

    public function updateLaneDividers():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.updateLaneDividers");
    }

    public function updateStepLines():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.updateStepLines");
    }

    public function getStepDivisionLevel():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.getStepDivisionLevel");
    }

    public function _getStepDiv():Dynamic {
        throw new haxe.Exception("TODO EditorGrid._getStepDiv");
    }

    public function applySnapColor():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.applySnapColor");
    }

    public function updateSectionLines():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.updateSectionLines");
    }

    public function ensureStepLineCapacity():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.ensureStepLineCapacity");
    }

    public function ensureLaneDividerCapacity():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.ensureLaneDividerCapacity");
    }

    public function raiseLaneDividers():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.raiseLaneDividers");
    }

    public function ensureSectionLineCapacity():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.ensureSectionLineCapacity");
    }

    public function makePooledLine():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.makePooledLine");
    }

    public function applyArgb():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.applyArgb");
    }

    public function _clampLineY():Dynamic {
        throw new haxe.Exception("TODO EditorGrid._clampLineY");
    }

    public function alignToStepSize():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.alignToStepSize");
    }

    public function lowerBound():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.lowerBound");
    }

    public function defaultStyle():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.defaultStyle");
    }

    public function boot():Dynamic {
        throw new haxe.Exception("TODO EditorGrid.boot");
    }

}
