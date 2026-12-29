package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Prompt {
    // ---- 字段（成员表实证，2 个）----
    public var promptCreate:Dynamic;
    public var close:Dynamic;

    override function close()
    	{
    		if(noFunction != null) noFunction();
    		super.close();
    	}
    public function new(?finishCallback:Void->Void)
    	{
    		super('There\'s unsaved progress,\nare you sure you want to exit?', function()
    		{
    			FlxG.mouse.visible = false;
    			MusicBeatState.switchState(new states.editors.MasterEditorMenu());
    			FlxG.sound.playMusic(Paths.music('freakyMenu'));
    			if(finishCallback != null) finishCallback();
    		}, 'Exit');
    	}
    function promptCreate(_)
    	{
    		var btnY = 390;
    		var btn:PsychUIButton = new PsychUIButton(0, btnY, _yesTxt, function() {
    			yesFunction();
    			close();
    		});
    		btn.normalStyle.bgColor = FlxColor.RED;
    		btn.normalStyle.textColor = FlxColor.WHITE;
    		btn.screenCenter(X);
    		btn.x -= 100;
    		btn.cameras = cameras;
    		add(btn);

    		var btn:PsychUIButton = new PsychUIButton(0, btnY, _noTxt, close);
    		btn.screenCenter(X);
    		btn.x += 100;
    		btn.cameras = cameras;
    		add(btn);
    	}
}
