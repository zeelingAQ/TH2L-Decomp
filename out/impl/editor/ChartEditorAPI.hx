package editor;

// 反编译移植：方法名与顺序来自官方 exe；方法体来自 /home/user/psych-1.0.4/source/states/editors/ChartingState.hx 的同名方法（逐字搬运，未做语义改写）。
// 命中 5 / 57，未命中 52（见文件尾 TODO）。

class ChartEditorAPI {
    	public function new(?shouldReset:Bool = true)
    	{
    		this._shouldReset = shouldReset;
    		super();
    	}

    	function loadChart(song:SwagSong)
    	{
    		PlayState.SONG = song;
    		StageData.loadDirectory(PlayState.SONG);
    		Conductor.bpm = PlayState.SONG.bpm;
    	}

    	function saveChart(canQuickSave:Bool = true)
    	{
    		updateChartData();
    		var chartData:String = PsychJsonPrinter.print(PlayState.SONG, ['sectionNotes', 'events']);
    		if(canQuickSave && Song.chartPath != null)
    		{
    			File.saveContent(Song.chartPath, chartData);
    			showOutput('Chart saved successfully to: ${Song.chartPath}');
    		}
    		else
    		{
    			var chartName:String = Paths.formatToSongPath(PlayState.SONG.song) + '.json';
    			if(Song.chartPath != null) chartName = Song.chartPath.substr(Song.chartPath.lastIndexOf('/')).trim();
    			fileDialog.save(chartName, chartData,
    				function()
    				{
    					var newPath:String = fileDialog.path;
    					Song.chartPath = newPath.replace('\\', '/');
    					reloadNotesDropdowns();
    					showOutput('Chart saved successfully to: $newPath');
    
    				}, null, function() showOutput('Error on saving chart!', true));
    		}
    	}

    	function undo()
    	{
    		if(isMovingNotes || currentUndo >= undoActions.length)
    		{
    			FlxG.sound.play(Paths.sound('cancelMenu'), 0.4);
    			return;
    		}
    
    		var action:UndoStruct = undoActions[currentUndo];
    		switch(action.action)
    		{
    			case ADD_NOTE:
    				actionRemoveNotes(action.data.notes, action.data.events);
    
    			case DELETE_NOTE:
    				actionPushNotes(action.data.notes, action.data.events);
    
    			case MOVE_NOTE:
    				actionRemoveNotes(action.data.movedNotes, action.data.movedEvents);
    				actionPushNotes(action.data.originalNotes, action.data.originalEvents);
    				onSelectNote();
    
    			case SELECT_NOTE:
    				resetSelectedNotes();
    				selectedNotes = action.data.old;
    				if(lockedEvents) selectedNotes = selectedNotes.filter((note:MetaNote) -> !note.isEvent);
    				onSelectNote();
    		}
    		showOutput('Undo #${currentUndo+1}: ${action.action}');
    		FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
    		currentUndo++;
    	}

    	function redo()
    	{
    		if(isMovingNotes || currentUndo < 1)
    		{
    			FlxG.sound.play(Paths.sound('cancelMenu'), 0.4);
    			return;
    		}
    
    		currentUndo--;
    		var action:UndoStruct = undoActions[currentUndo];
    		switch(action.action)
    		{
    			case ADD_NOTE:
    				actionPushNotes(action.data.notes, action.data.events);
    
    			case DELETE_NOTE:
    				actionRemoveNotes(action.data.notes, action.data.events);
    
    			case MOVE_NOTE:
    				actionRemoveNotes(action.data.originalNotes, action.data.originalEvents);
    				actionPushNotes(action.data.movedNotes, action.data.movedEvents);
    				onSelectNote();
    
    			case SELECT_NOTE:
    				resetSelectedNotes();
    				selectedNotes = action.data.current;
    				if(lockedEvents) selectedNotes = selectedNotes.filter((note:MetaNote) -> !note.isEvent);
    				onSelectNote();
    		}
    		showOutput('Redo #${currentUndo+1}: ${action.action}');
    		FlxG.sound.play(Paths.sound('scrollMenu'), 0.4);
    	}

    public function loadChartFromFile():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.loadChartFromFile");
    }

    public function saveChartAs():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.saveChartAs");
    }

    public function newChart():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.newChart");
    }

    public function loadAudio():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.loadAudio");
    }

    public function play():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.play");
    }

    public function pause():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.pause");
    }

    public function stop():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.stop");
    }

    public function togglePlayback():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.togglePlayback");
    }

    public function seekMs():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.seekMs");
    }

    public function seekStep():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.seekStep");
    }

    public function setPlaybackRate():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.setPlaybackRate");
    }

    public function toggleMetronome():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.toggleMetronome");
    }

    public function toggleHitsounds():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.toggleHitsounds");
    }

    public function setVolume():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.setVolume");
    }

    public function setMuted():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.setMuted");
    }

    public function get_isPlaying():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_isPlaying");
    }

    public function get_isSongLoaded():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_isSongLoaded");
    }

    public function get_songLengthMs():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_songLengthMs");
    }

    public function get_positionMs():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_positionMs");
    }

    public function get_playbackRate():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_playbackRate");
    }

    public function setZoom():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.setZoom");
    }

    public function get_zoom():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_zoom");
    }

    public function setSnapDivision():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.setSnapDivision");
    }

    public function get_snapDivision():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_snapDivision");
    }

    public function scrollToStep():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.scrollToStep");
    }

    public function scrollToStepSmooth():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.scrollToStepSmooth");
    }

    public function scrollToTime():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.scrollToTime");
    }

    public function get_scrollStep():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_scrollStep");
    }

    public function addNote():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.addNote");
    }

    public function removeNote():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.removeNote");
    }

    public function get_noteCount():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_noteCount");
    }

    public function get_allNotes():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_allNotes");
    }

    public function selectAll():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.selectAll");
    }

    public function clearSelection():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.clearSelection");
    }

    public function deleteSelected():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.deleteSelected");
    }

    public function get_selectedCount():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_selectedCount");
    }

    public function copy():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.copy");
    }

    public function cut():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.cut");
    }

    public function paste():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.paste");
    }

    public function get_canUndo():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_canUndo");
    }

    public function get_canRedo():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_canRedo");
    }

    public function get_songName():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_songName");
    }

    public function get_difficulty():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_difficulty");
    }

    public function get_bpm():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_bpm");
    }

    public function get_speed():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_speed");
    }

    public function get_isDirty():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_isDirty");
    }

    public function get_player1():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_player1");
    }

    public function get_player2():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.get_player2");
    }

    public function cycleWaveform():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.cycleWaveform");
    }

    public function setWaveformTrack():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI.setWaveformTrack");
    }

    public function _clearEditorState():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI._clearEditorState");
    }

    public function _applyLoadedChart():Dynamic {
        throw new haxe.Exception("TODO ChartEditorAPI._applyLoadedChart");
    }

}
