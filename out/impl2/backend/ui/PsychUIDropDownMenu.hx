package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUIDropDownMenu {
    // ---- 字段（成员表实证，11 个）----
    public var list:Dynamic;
    public var selectedIndex:Dynamic;
    public var selectedLabel:Dynamic;
    public var set_selectedIndex:Dynamic;
    public var set_selectedLabel:Dynamic;
    public var update:Dynamic;
    public var showDropDownClickFix:Dynamic;
    public var showDropDown:Dynamic;
    public var clickedOn:Dynamic;
    public var addOption:Dynamic;
    public var set_list:Dynamic;

    function addOption(option:String)
    	{
    		@:bypassAccessor list.push(option);
    		var curID:Int = list.length - 1;
    		var item:PsychUIDropDownItem = cast recycle(PsychUIDropDownItem, () -> new PsychUIDropDownItem(1, 1, this._itemWidth), true);
    		item.cameras = cameras;
    		item.label = option;
    		item.visible = item.active = false;
    		item.onClick = function() clickedOn(curID, option);
    		item.forceNextUpdate = true;
    		_items.push(item);
    		insert(1, item);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUIDropDownMenu.boot");
    }
    function clickedOn(num:Int, label:String)
    	{
    		selectedIndex = num;
    		showDropDown(false);
    		if(onSelect != null) onSelect(num, label);
    		if(broadcastDropDownEvent) PsychUIEventHandler.event(CLICK_EVENT, this);
    	}
    public function new(x:Float, y:Float, list:Array<String>, callback:Int->String->Void, ?width:Float = 100)
    	{
    		super(x, y);
    		if(list == null) list = [];

    		_itemWidth = width - 2;
    		setGraphicSize(width, 20);
    		updateHitbox();
    		textObj.y += 2;

    		button = new FlxSprite(behindText.width + 1, 0).loadGraphic(Paths.image('psych-ui/dropdown_button', 'embed'), true, 20, 20);
    		button.animation.add('normal', [0], false);
    		button.animation.add('pressed', [1], false);
    		button.animation.play('normal', true);
    		add(button);

    		onSelect = callback;

    		onChange = function(old:String, cur:String)
    		{
    			if(old != cur)
    			{
    				_curFilter = this.list.filter(function(str:String) return str.startsWith(cur));
    				showDropDown(true, 0, _curFilter);
    			}
    		}
    		unfocus = function()
    		{
    			showDropDownClickFix();
    			showDropDown(false);
    		}

    		for (option in list)
    			addOption(option);

    		selectedIndex = 0;
    		showDropDown(false);
    	}
    function set_list(v:Array<String>)
    	{
    		var selected:String = selectedLabel;
    		showDropDown(false);

    		for (item in _items)
    			item.kill();

    		_items = [];
    		list = [];
    		for (option in v)
    			addOption(option);

    		if(selectedLabel != null) selectedLabel = selected;
    		return v;
    	}
    function set_selectedIndex(v:Int)
    	{
    		selectedIndex = v;
    		if(selectedIndex < 0 || selectedIndex >= list.length) selectedIndex = -1;

    		@:bypassAccessor selectedLabel = list[selectedIndex];
    		text = (selectedLabel != null) ? selectedLabel : '';
    		return selectedIndex;
    	}
    function set_selectedLabel(v:String)
    	{
    		var id:Int = list.indexOf(v);
    		if(id >= 0)
    		{
    			@:bypassAccessor selectedIndex = id;
    			selectedLabel = v;
    			text = selectedLabel;
    		}
    		else
    		{
    			@:bypassAccessor selectedIndex = -1;
    			selectedLabel = null;
    			text = '';
    		}
    		return selectedLabel;
    	}
    public function showDropDown(vis:Bool = true, scroll:Int = 0, onlyAllowed:Array<String> = null)
    	{
    		if(!vis)
    		{
    			text = selectedLabel;
    			_curFilter = null;
    		}

    		curScroll = Std.int(Math.max(0, Math.min(onlyAllowed != null ? (onlyAllowed.length - 1) : (list.length - 1), scroll)));
    		if(vis)
    		{
    			var n:Int = 0;
    			for (item in _items)
    			{
    				if(onlyAllowed != null)
    				{
    					if(onlyAllowed.contains(item.label))
    					{
    						item.active = item.visible = (n >= curScroll);
    						n++;
    					}
    					else item.active = item.visible = false;
    				}
    				else
    				{
    					item.active = item.visible = (n >= curScroll);
    					n++;
    				}
    			}

    			var txtY:Float = behindText.y + behindText.height + 1;
    			for (num => item in _items)
    			{
    				if(!item.visible) continue;
    				item.x = behindText.x;
    				item.y = txtY;
    				txtY += item.height;
    				item.forceNextUpdate = true;
    			}
    			bg.scale.y = txtY - behindText.y + 2;
    			bg.updateHitbox();
    		}
    		else
    		{
    			for (item in _items)
    				item.active = item.visible = false;

    			bg.scale.y = 20;
    			bg.updateHitbox();
    		}
    	}
    private function showDropDownClickFix()
    	{
    		if(FlxG.mouse.justPressed)
    		{
    			for (item in _items) //extra update to fix a little bug where it wouldnt click on any option if another input text was behind the drop down
    				if(item != null && item.active && item.visible)
    					item.update(0);
    		}
    	}
    override function update(elapsed:Float)
    	{
    		var lastFocus = PsychUIInputText.focusOn;
    		super.update(elapsed);
    		if(FlxG.mouse.justPressed)
    		{
    			if(FlxG.mouse.overlaps(button, camera))
    			{
    				button.animation.play('pressed', true);
    				if(lastFocus != this)
    					PsychUIInputText.focusOn = this;
    				else if(PsychUIInputText.focusOn == this)
    					PsychUIInputText.focusOn = null;
    			}
    		}
    		else if(FlxG.mouse.released && button.animation.curAnim != null && button.animation.curAnim.name != 'normal') button.animation.play('normal', true);

    		if(lastFocus != PsychUIInputText.focusOn)
    		{
    			showDropDown(PsychUIInputText.focusOn == this);
    		}
    		else if(PsychUIInputText.focusOn == this)
    		{
    			var wheel:Int = FlxG.mouse.wheel;
    			if(FlxG.keys.justPressed.UP) wheel++;
    			if(FlxG.keys.justPressed.DOWN) wheel--;
    			if(wheel != 0) showDropDown(true, curScroll - wheel, _curFilter);
    		}
    	}
}
