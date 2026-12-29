package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUIBox {
    // ---- 字段（成员表实证，19 个）----
    public var selectedTab:Dynamic;
    public var selectedIndex:Dynamic;
    public var selectedName:Dynamic;
    public var canMinimize:Dynamic;
    public var isMinimized:Dynamic;
    public var update:Dynamic;
    public var set_cameras:Dynamic;
    public var set_camera:Dynamic;
    public var draw:Dynamic;
    public var destroy:Dynamic;
    public var addTab:Dynamic;
    public var updateTabs:Dynamic;
    public var resize:Dynamic;
    public var set_selectedTab:Dynamic;
    public var set_selectedName:Dynamic;
    public var set_selectedIndex:Dynamic;
    public var getTab:Dynamic;
    public var set_canMinimize:Dynamic;
    public var set_isMinimized:Dynamic;

    public function addTab(name:String)
    	{
    		var createdTab:PsychUITab = new PsychUITab(name);
    		tabs.push(createdTab);
    		add(createdTab);
    		updateTabs();

    		if(selectedTab == null)
    			selectedTab = createdTab;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO backend.ui.PsychUIBox.boot");
    }
    override function destroy()
    	{
    		tabs = null;
    		selectedTab = null;
    		super.destroy();
    	}
    override function draw()
    	{
    		super.draw();

    		if(selectedTab != null && !isMinimized)
    			selectedTab.drawMenu(this);
    	}
    public function getTab(name:String)
    	{
    		for (tab in tabs)
    			if(tab.name == name)
    				return tab;

    		return null;
    	}
    public function new(x:Float, y:Float, width:Int, height:Int, tabs:Array<String> = null)
    	{
    		super(x, y);

    		bg = new FlxSprite().makeGraphic(1, 1, FlxColor.WHITE);
    		bg.color = FlxColor.BLACK;
    		bg.alpha = 0.6;
    		add(bg);

    		if(tabs != null)
    		{
    			for (tab in tabs)
    			{
    				var createdTab:PsychUITab = new PsychUITab(tab);
    				this.tabs.push(createdTab);
    				add(createdTab);
    			}
    		}

    		resize(width, height);
    		selectedIndex = 0;
    		forceCheckNext = true;
    	}
    public function resize(width:Int, height:Int)
    	{
    		_originalHeight = height;
    		bg.setGraphicSize(width, height);
    		bg.updateHitbox();
    		updateTabs();
    	}
    override function set_camera(v:FlxCamera)
    	{
    		for (tab in tabs) tab.camera = v;
    		return super.set_camera(v);
    	}
    override function set_cameras(v:Array<FlxCamera>)
    	{
    		for (tab in tabs) tab.cameras = v;
    		return super.set_cameras(v);
    	}
    function set_canMinimize(v:Bool)
    	{
    		isMinimized = false;
    		return (canMinimize = v);
    	}
    function set_isMinimized(v:Bool)
    	{
    		if(!v)
    		{
    			bg.scale.y = _originalHeight;
    			bg.updateHitbox();
    		}
    		else
    		{
    			bg.scale.y = tabHeight + 20;
    			bg.updateHitbox();
    			selectedTab = null;
    		}
    		return (isMinimized = v);
    	}
    private function set_selectedIndex(v:Int)
    	{
    		v = Std.int(Math.max(Math.min(v, tabs.length-1), -1));
    		if(v > -1) selectedTab = tabs[v];
    		else selectedTab = null;
    		return v;
    	}
    private function set_selectedName(v:String)
    	{
    		if(v == null || v.trim().length < 1) selectedTab = null;

    		for (tab in tabs)
    		{
    			if(tab.name == v)
    			{
    				selectedTab = tab;
    				return v;
    			}
    		}
    		return null;
    	}
    private function set_selectedTab(v:PsychUITab)
    	{
    		if(v != null)
    		{
    			@:bypassAccessor selectedName = v.name;
    			@:bypassAccessor selectedIndex = tabs.indexOf(v);
    		}
    		else
    		{
    			@:bypassAccessor selectedName = null;
    			@:bypassAccessor selectedIndex = -1;
    		}
    		return (selectedTab = v);
    	}
    override function update(elapsed:Float)
    	{
    		super.update(elapsed);

    		_lastClick += elapsed;
    		if(!FlxG.mouse.released && _draggingBox && canMove)
    		{
    			var newPoint:FlxPoint = FlxG.mouse.getPositionInCameraView(camera);
    			setPosition(_draggingPos.x - (_draggingPoint.x - newPoint.x), _draggingPos.y - (_draggingPoint.y - newPoint.y));
    		}
    		else
    		{
    			var wasDragging:Bool = _draggingBox;
    			_draggingPos = null;
    			_draggingPoint = null;
    			_draggingBox = false;
    			if(FlxG.mouse.released)
    			{
    				if(_pressedBox) forceCheckNext = true;
    				_pressedBox = false;
    			}
    			if(wasDragging && broadcastBoxEvents) PsychUIEventHandler.event(DROP_EVENT, this);
    		}

    		for (tab in tabs)
    		{
    			tab.scrollFactor.set(scrollFactor.x, scrollFactor.y);
    			tab.text.scrollFactor.set(scrollFactor.x, scrollFactor.y);
    		}

    		var _ignoreTabUpdate:Bool = false;
    		if(forceCheckNext || FlxG.mouse.justMoved || FlxG.mouse.justPressed || FlxG.mouse.justReleased)
    		{
    			forceCheckNext = false;
    			for (tab in tabs)
    			{
    				if(FlxG.mouse.overlaps(tab, camera))
    				{
    					tab.color = hoverStyle.bgColor;
    					tab.alpha = hoverStyle.bgAlpha;
    					tab.text.color = hoverStyle.textColor;

    					if(FlxG.mouse.justPressed)
    						_pressedBox = true;

    					if(!_draggingBox && canMove && _pressedBox && FlxG.mouse.pressed && (Math.abs(FlxG.mouse.deltaScreenX) > 1 || Math.abs(FlxG.mouse.deltaScreenY) > 1))
    					{
    						_draggingPos = FlxPoint.weak(x, y);
    						_draggingPoint = FlxG.mouse.getPositionInCameraView(camera);
    						_draggingBox = true;
    						if(broadcastBoxEvents) PsychUIEventHandler.event(DRAG_EVENT, this);
    					}

    					if(FlxG.mouse.justReleased && canMinimize && _lastClick < 0.15 && selectedTab == tab && _lastTab == selectedTab)
    					{
    						_ignoreTabUpdate = true;
    						isMinimized = !isMinimized;
    						_lastClick = 0;
    						//trace('do minimize: $isMinimized');
    					}

    					if(FlxG.mouse.justPressed)
    					{
    						if(selectedTab != tab)
    						{
    							isMinimized = false;
    							_ignoreTabUpdate = true;
    						}
    						_lastTab = selectedTab;
    						selectedTab = tab;
    						_lastClick = 0;
    						if(broadcastBoxEvents) PsychUIEventHandler.event(CLICK_EVENT, this);
    					}
    					else if(selectedTab != tab) continue;
    				}

    				var style:UIStyleData = (selectedTab == tab) ? selectedStyle : unselectedStyle;
    				tab.color = style.bgColor;
    				tab.alpha = style.bgAlpha;
    				tab.text.color = style.textColor;
    			}
    		}

    		if(_ignoreTabUpdate)
    		{
    			if(broadcastBoxEvents)
    				PsychUIEventHandler.event(MINIMIZE_EVENT, this);
    		}
    		else if(selectedTab != null && !isMinimized)
    			selectedTab.updateMenu(this, elapsed);

    		if(minimizeOnFocusLost && FlxG.mouse.justPressed && !isMinimized && !FlxG.mouse.overlaps(bg, camera))
    		{
    			isMinimized = true;
    			if(broadcastBoxEvents)
    				PsychUIEventHandler.event(MINIMIZE_EVENT, this);
    		}
    	}
    public function updateTabs()
    	{
    		var wid:Int = Std.int(bg.width / tabs.length);
    		for (num => tab in tabs)
    		{
    			tab.x = x + wid * num;
    			tab.resize(wid, tabHeight);
    			tab.cameras = cameras;
    		}
    	}
}
