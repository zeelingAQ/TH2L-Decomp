package gameplay;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PlayStateBase {
    // ---- 字段（成员表实证，3 个）----
    public var playbackRate:Dynamic;
    public var songSpeed:Dynamic;
    public var loopSong:Dynamic;

    public function _triggerSongLoop():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase._triggerSongLoop");
    }
    public function addBehindBF():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.addBehindBF");
    }
    public function addBehindDad():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.addBehindDad");
    }
    public function addBehindGF():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.addBehindGF");
    }
    public function addCharacterToList():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.addCharacterToList");
    }
    public function addTextToDebug():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.addTextToDebug");
    }
    public function beatHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.beatHit");
    }
    public function beginScriptLoadPhase():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.beginScriptLoadPhase");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.boot");
    }
    public function buildNoteGenTasks():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.buildNoteGenTasks");
    }
    public function cacheCountdown():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.cacheCountdown");
    }
    public function callOnHScript():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.callOnHScript");
    }
    public function callOnLuas():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.callOnLuas");
    }
    public function callOnScripts():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.callOnScripts");
    }
    public function characterBopper():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.characterBopper");
    }
    public function clearBotVirtualReleases():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.clearBotVirtualReleases");
    }
    public function clearLoadingOverlay():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.clearLoadingOverlay");
    }
    public function clearNotesBefore():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.clearNotesBefore");
    }
    public function closeSubState():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.closeSubState");
    }
    public function createNoteFromDesc():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.createNoteFromDesc");
    }
    public function createRuntimeShader():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.createRuntimeShader");
    }
    public function destroy():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.destroy");
    }
    public function endSong():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.endSong");
    }
    public function eventEarlyTrigger():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.eventEarlyTrigger");
    }
    public function eventPushed():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.eventPushed");
    }
    public function finishSong():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.finishSong");
    }
    public function forcePauseAllVideos():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.forcePauseAllVideos");
    }
    public function generateSongComplete():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateSongComplete");
    }
    public function generateSongSetup():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateSongSetup");
    }
    public function generateSongSyncNotesOnly():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateSongSyncNotesOnly");
    }
    public function generateStaticArrows():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.generateStaticArrows");
    }
    public function getLuaObject():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.getLuaObject");
    }
    public function goodNoteHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.goodNoteHit");
    }
    public function hasBotVirtualKeyRelease():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.hasBotVirtualKeyRelease");
    }
    public function initHScript():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.initHScript");
    }
    public function initLuaShader():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.initLuaShader");
    }
    public function invalidateNote():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.invalidateNote");
    }
    public function keyPressed():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.keyPressed");
    }
    public function keyReleased():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.keyReleased");
    }
    public function keysCheck():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.keysCheck");
    }
    public function loadStage():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.loadStage");
    }
    public function makeEvent():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.makeEvent");
    }
    public function makeLoadingOverlay():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.makeLoadingOverlay");
    }
    public function moveCamera():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.moveCamera");
    }
    public function moveCameraSection():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.moveCameraSection");
    }
    public function moveCameraToGirlfriend():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.moveCameraToGirlfriend");
    }
    public function new():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.new");
    }
    public function noteMiss():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.noteMiss");
    }
    public function noteMissCommon():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.noteMissCommon");
    }
    public function noteMissPress():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.noteMissPress");
    }
    public function onBeatHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onBeatHit");
    }
    public function onKeyPress():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onKeyPress");
    }
    public function onKeyRelease():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onKeyRelease");
    }
    public function onResumeFromPause():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onResumeFromPause");
    }
    public function onSongStart():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.onSongStart");
    }
    public function openSubState():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.openSubState");
    }
    public function opponentFakeNote():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.opponentFakeNote");
    }
    public function opponentNoteHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.opponentNoteHit");
    }
    public function playerDance():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.playerDance");
    }
    public function processNoteGenBatch():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.processNoteGenBatch");
    }
    public function processScriptQueue():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.processScriptQueue");
    }
    public function queueBotVirtualRelease():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.queueBotVirtualRelease");
    }
    public function releaseChartRawData():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.releaseChartRawData");
    }
    public function restartCamPos():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.restartCamPos");
    }
    public function resyncVocals():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.resyncVocals");
    }
    public function saveOriginalCamPos():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.saveOriginalCamPos");
    }
    public function saveOriginalStrumPositions():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.saveOriginalStrumPositions");
    }
    public function sectionHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.sectionHit");
    }
    public function setAllActiveVideosPaused():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setAllActiveVideosPaused");
    }
    public function setOnHScript():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setOnHScript");
    }
    public function setOnLuas():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setOnLuas");
    }
    public function setOnScripts():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setOnScripts");
    }
    public function setSongTime():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setSongTime");
    }
    public function setVideoBasicPaused():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.setVideoBasicPaused");
    }
    public function set_loopSong():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.set_loopSong");
    }
    public function set_playbackRate():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.set_playbackRate");
    }
    public function set_songSpeed():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.set_songSpeed");
    }
    public function shakeStrums():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.shakeStrums");
    }
    public function startAndEnd():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startAndEnd");
    }
    public function startCharacterPos():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startCharacterPos");
    }
    public function startCharacterScripts():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startCharacterScripts");
    }
    public function startCountdown():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startCountdown");
    }
    public function startHScriptsNamed():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startHScriptsNamed");
    }
    public function startHScriptsNamed_absolute():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startHScriptsNamed_absolute");
    }
    public function startLuasNamed():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startLuasNamed");
    }
    public function startLuasNamed_absolute():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startLuasNamed_absolute");
    }
    public function startSong():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.startSong");
    }
    public function stepHit():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.stepHit");
    }
    public function strumPlayAnim():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.strumPlayAnim");
    }
    public function syncLoadingOverlay():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.syncLoadingOverlay");
    }
    public function updateAttackShakeFx():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.updateAttackShakeFx");
    }
    public function updateScreenShakeFx():Dynamic {
        throw new haxe.Exception("TODO gameplay.PlayStateBase.updateScreenShakeFx");
    }
}
