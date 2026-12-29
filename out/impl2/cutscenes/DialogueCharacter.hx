package cutscenes;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class DialogueCharacter {
    // ---- 字段（成员表实证，4 个）----
    public var reloadCharacterJson:Dynamic;
    public var reloadAnimations:Dynamic;
    public var playAnim:Dynamic;
    public var animationIsLoop:Dynamic;

    public function animationIsLoop():Bool {
    		if(animation.curAnim == null) return false;
    		return !animation.curAnim.name.endsWith(IDLE_POSTFIX);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO cutscenes.DialogueCharacter.boot");
    }
    public function new(x:Float = 0, y:Float = 0, character:String = null)
    	{
    		super(x, y);

    		if(character == null) character = DEFAULT_CHARACTER;
    		this.curCharacter = character;

    		reloadCharacterJson(character);
    		frames = Paths.getSparrowAtlas('dialogue/' + jsonFile.image);
    		reloadAnimations();

    		antialiasing = ClientPrefs.data.antialiasing;
    		if(jsonFile.no_antialiasing == true) antialiasing = false;
    	}
    public function playAnim(animName:String = null, playIdle:Bool = false) {
    		var leAnim:String = animName;
    		if(animName == null || !dialogueAnimations.exists(animName)) { //Anim is null, get a random animation
    			var arrayAnims:Array<String> = [];
    			for (anim in dialogueAnimations) {
    				arrayAnims.push(anim.anim);
    			}
    			if(arrayAnims.length > 0) {
    				leAnim = arrayAnims[FlxG.random.int(0, arrayAnims.length-1)];
    			}
    		}

    		if(dialogueAnimations.exists(leAnim) &&
    		(dialogueAnimations.get(leAnim).loop_name == null ||
    		dialogueAnimations.get(leAnim).loop_name.length < 1 ||
    		dialogueAnimations.get(leAnim).loop_name == dialogueAnimations.get(leAnim).idle_name)) {
    			playIdle = true;
    		}
    		animation.play(playIdle ? leAnim + IDLE_POSTFIX : leAnim, false);

    		if(dialogueAnimations.exists(leAnim)) {
    			var anim:DialogueAnimArray = dialogueAnimations.get(leAnim);
    			if(playIdle) {
    				offset.set(anim.idle_offsets[0], anim.idle_offsets[1]);
    				//trace('Setting idle offsets: ' + anim.idle_offsets);
    			} else {
    				offset.set(anim.loop_offsets[0], anim.loop_offsets[1]);
    				//trace('Setting loop offsets: ' + anim.loop_offsets);
    			}
    		} else {
    			offset.set(0, 0);
    			trace('Offsets not found! Dialogue character is badly formatted, anim: ' + leAnim + ', ' + (playIdle ? 'idle anim' : 'loop anim'));
    		}
    	}
    public function reloadAnimations() {
    		dialogueAnimations.clear();
    		if(jsonFile.animations != null && jsonFile.animations.length > 0) {
    			for (anim in jsonFile.animations) {
    				animation.addByPrefix(anim.anim, anim.loop_name, 24, isGhost);
    				animation.addByPrefix(anim.anim + IDLE_POSTFIX, anim.idle_name, 24, true);
    				dialogueAnimations.set(anim.anim, anim);
    			}
    		}
    	}
    public function reloadCharacterJson(character:String) {
    		var characterPath:String = 'images/dialogue/' + character + '.json';
    		var rawJson = null;

    		#if MODS_ALLOWED
    		var path:String = Paths.modFolders(characterPath);
    		if (!FileSystem.exists(path)) {
    			path = Paths.getSharedPath(characterPath);
    		}

    		if(!FileSystem.exists(path)) {
    			path = Paths.getSharedPath('images/dialogue/' + DEFAULT_CHARACTER + '.json');
    		}
    		rawJson = File.getContent(path);

    		#else
    		var path:String = Paths.getSharedPath(characterPath);
    		rawJson = Assets.getText(path);
    		#end

    		jsonFile = cast Json.parse(rawJson);
    	}
}
