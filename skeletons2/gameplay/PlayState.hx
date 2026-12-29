package gameplay;
// 骨架 v2（自动生成）：方法名与顺序来自官方 exe 的字符串池；字段来自成员表（get/set 校验）。
// 方法体尚未恢复，占位为 throw。

class PlayState {
    // ---- 字段（成员表实证，62 个）----
    public var health:Dynamic;
    public var create:Dynamic;
    public var beginScriptLoadingPhase1:Dynamic;
    public var buildScriptQueuePhase1:Dynamic;
    public var computeInitialCamPos:Dynamic;
    public var finishCreateAfterScriptsPhase1:Dynamic;
    public var finishNoteGeneration:Dynamic;
    public var buildScriptQueuePhase2:Dynamic;
    public var finishCreateAfterScriptsPhase2:Dynamic;
    public var buildScriptQueuePhase3:Dynamic;
    public var getSongScriptFolders:Dynamic;
    public var getScriptPathsFromFolder:Dynamic;
    public var finishCreateAfterScriptsPhase3:Dynamic;
    public var isFadeTransitionSubState:Dynamic;
    public var openSubState:Dynamic;
    public var update:Dynamic;
    public var updateShadows:Dynamic;
    public var updateStrumShake:Dynamic;
    public var applyStrumShake:Dynamic;
    public var returnStrum:Dynamic;
    public var snapStrum:Dynamic;
    public var onBeatHit:Dynamic;
    public var set_health:Dynamic;
    public var reloadHealthBarColors:Dynamic;
    public var ensureBadAppleBG:Dynamic;
    public var getAccuracyTag:Dynamic;
    public var getAccuracyColor:Dynamic;
    public var doScoreBop:Dynamic;
    public var cachePopUpScore:Dynamic;
    public var popUpScore:Dynamic;
    public var goodNoteHit:Dynamic;
    public var opponentNoteHit:Dynamic;
    public var noteMiss:Dynamic;
    public var noteMissPress:Dynamic;
    public var noteMissCommon:Dynamic;
    public var checkEventNote:Dynamic;
    public var triggerEvent:Dynamic;
    public var startVideo:Dynamic;
    public var startDialogue:Dynamic;
    public var startNextDialogue:Dynamic;
    public var skipDialogue:Dynamic;
    public var doDeathCheck:Dynamic;
    public var openPauseMenu:Dynamic;
    public var openChartEditor:Dynamic;
    public var openCharacterEditor:Dynamic;
    public var endSong:Dynamic;
    public var onFocus:Dynamic;
    public var onFocusLost:Dynamic;
    public var resetRPC:Dynamic;
    public var onSongStart:Dynamic;
    public var onResumeFromPause:Dynamic;
    public var moveCamera:Dynamic;
    public var dynamicCamera:Dynamic;
    public var resetDynamicCamera:Dynamic;
    public var quickRestart:Dynamic;
    public var _triggerSongLoop:Dynamic;
    public var _softLoopSong:Dynamic;
    public var destroy:Dynamic;
    public var get_isPixelStage:Dynamic;
    public var sortByTime:Dynamic;
    public var sortHitNotes:Dynamic;
    public var getKeyFromEvent:Dynamic;

    // ---- 方法（官方声明顺序，69 个）----
    public function __default_fullComboFunction():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.__default_fullComboFunction");
    }
    public function __default_updateHealthBar():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateHealthBar");
    }
    public function __default_updateIconsPosition():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateIconsPosition");
    }
    public function __default_updateIconsScale():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateIconsScale");
    }
    public function __default_updateScore():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateScore");
    }
    public function __default_updateScoreText():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.__default_updateScoreText");
    }
    public function _softLoopSong():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState._softLoopSong");
    }
    public function _triggerSongLoop():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState._triggerSongLoop");
    }
    public function applyStrumShake():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.applyStrumShake");
    }
    public function beginScriptLoadingPhase1():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.beginScriptLoadingPhase1");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.boot");
    }
    public function buildScriptQueuePhase1():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.buildScriptQueuePhase1");
    }
    public function buildScriptQueuePhase2():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.buildScriptQueuePhase2");
    }
    public function buildScriptQueuePhase3():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.buildScriptQueuePhase3");
    }
    public function cachePopUpScore():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.cachePopUpScore");
    }
    public function checkEventNote():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.checkEventNote");
    }
    public function computeInitialCamPos():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.computeInitialCamPos");
    }
    public function create():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.create");
    }
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.destroy");
    }
    public function doDeathCheck():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.doDeathCheck");
    }
    public function doScoreBop():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.doScoreBop");
    }
    public function dynamicCamera():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.dynamicCamera");
    }
    public function endSong():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.endSong");
    }
    public function ensureBadAppleBG():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.ensureBadAppleBG");
    }
    public function finishCreateAfterScriptsPhase1():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.finishCreateAfterScriptsPhase1");
    }
    public function finishCreateAfterScriptsPhase2():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.finishCreateAfterScriptsPhase2");
    }
    public function finishCreateAfterScriptsPhase3():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.finishCreateAfterScriptsPhase3");
    }
    public function finishNoteGeneration():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.finishNoteGeneration");
    }
    public function getAccuracyColor():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.getAccuracyColor");
    }
    public function getAccuracyTag():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.getAccuracyTag");
    }
    public function getKeyFromEvent():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.getKeyFromEvent");
    }
    public function getScriptPathsFromFolder():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.getScriptPathsFromFolder");
    }
    public function getSongScriptFolders():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.getSongScriptFolders");
    }
    public function get_isPixelStage():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.get_isPixelStage");
    }
    public function goodNoteHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.goodNoteHit");
    }
    public function isFadeTransitionSubState():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.isFadeTransitionSubState");
    }
    public function moveCamera():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.moveCamera");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.new");
    }
    public function noteMiss():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.noteMiss");
    }
    public function noteMissCommon():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.noteMissCommon");
    }
    public function noteMissPress():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.noteMissPress");
    }
    public function onBeatHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.onBeatHit");
    }
    public function onFocus():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.onFocus");
    }
    public function onFocusLost():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.onFocusLost");
    }
    public function onResumeFromPause():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.onResumeFromPause");
    }
    public function onSongStart():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.onSongStart");
    }
    public function openCharacterEditor():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.openCharacterEditor");
    }
    public function openChartEditor():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.openChartEditor");
    }
    public function openPauseMenu():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.openPauseMenu");
    }
    public function openSubState():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.openSubState");
    }
    public function opponentNoteHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.opponentNoteHit");
    }
    public function popUpScore():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.popUpScore");
    }
    public function quickRestart():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.quickRestart");
    }
    public function reloadHealthBarColors():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.reloadHealthBarColors");
    }
    public function resetDynamicCamera():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.resetDynamicCamera");
    }
    public function resetRPC():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.resetRPC");
    }
    public function returnStrum():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.returnStrum");
    }
    public function set_health():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.set_health");
    }
    public function skipDialogue():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.skipDialogue");
    }
    public function snapStrum():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.snapStrum");
    }
    public function sortByTime():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.sortByTime");
    }
    public function sortHitNotes():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.sortHitNotes");
    }
    public function startDialogue():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.startDialogue");
    }
    public function startNextDialogue():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.startNextDialogue");
    }
    public function startVideo():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.startVideo");
    }
    public function triggerEvent():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.triggerEvent");
    }
    public function update():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.update");
    }
    public function updateShadows():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.updateShadows");
    }
    public function updateStrumShake():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayState.updateStrumShake");
    }
}
