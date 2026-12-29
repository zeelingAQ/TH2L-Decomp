package editor;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class ChartEditorAPI {
    // ---- 字段（成员表实证，4 个）----
    public var bpm:Dynamic;
    public var speed:Dynamic;
    public var player1:Dynamic;
    public var player2:Dynamic;

    public function _applyLoadedChart():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI._applyLoadedChart");
    }
    public function _clearEditorState():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI._clearEditorState");
    }
    public function addNote():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.addNote");
    }
    public function clearSelection():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.clearSelection");
    }
    public function copy():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.copy");
    }
    public function cut():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.cut");
    }
    public function cycleWaveform():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.cycleWaveform");
    }
    public function deleteSelected():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.deleteSelected");
    }
    public function get_allNotes():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_allNotes");
    }
    public function get_bpm():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_bpm");
    }
    public function get_canRedo():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_canRedo");
    }
    public function get_canUndo():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_canUndo");
    }
    public function get_difficulty():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_difficulty");
    }
    public function get_isDirty():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_isDirty");
    }
    public function get_isPlaying():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_isPlaying");
    }
    public function get_isSongLoaded():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_isSongLoaded");
    }
    public function get_noteCount():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_noteCount");
    }
    public function get_playbackRate():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_playbackRate");
    }
    public function get_player1():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_player1");
    }
    public function get_player2():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_player2");
    }
    public function get_positionMs():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_positionMs");
    }
    public function get_scrollStep():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_scrollStep");
    }
    public function get_selectedCount():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_selectedCount");
    }
    public function get_snapDivision():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_snapDivision");
    }
    public function get_songLengthMs():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_songLengthMs");
    }
    public function get_songName():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_songName");
    }
    public function get_speed():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_speed");
    }
    public function get_zoom():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.get_zoom");
    }
    public function loadAudio():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.loadAudio");
    }
    public function loadChart():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.loadChart");
    }
    public function loadChartFromFile():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.loadChartFromFile");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.new");
    }
    public function newChart():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.newChart");
    }
    public function paste():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.paste");
    }
    public function pause():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.pause");
    }
    public function play():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.play");
    }
    public function redo():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.redo");
    }
    public function removeNote():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.removeNote");
    }
    public function saveChart():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.saveChart");
    }
    public function saveChartAs():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.saveChartAs");
    }
    public function scrollToStep():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.scrollToStep");
    }
    public function scrollToStepSmooth():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.scrollToStepSmooth");
    }
    public function scrollToTime():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.scrollToTime");
    }
    public function seekMs():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.seekMs");
    }
    public function seekStep():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.seekStep");
    }
    public function selectAll():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.selectAll");
    }
    public function setMuted():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setMuted");
    }
    public function setPlaybackRate():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setPlaybackRate");
    }
    public function setSnapDivision():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setSnapDivision");
    }
    public function setVolume():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setVolume");
    }
    public function setWaveformTrack():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setWaveformTrack");
    }
    public function setZoom():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.setZoom");
    }
    public function stop():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.stop");
    }
    public function toggleHitsounds():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.toggleHitsounds");
    }
    public function toggleMetronome():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.toggleMetronome");
    }
    public function togglePlayback():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.togglePlayback");
    }
    public function undo():Dynamic {
        throw new haxe.Exception("TODO editor.ChartEditorAPI.undo");
    }
}
