package flixel.system.debug.completion;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class CompletionList {
    // ---- 字段（成员表实证，17 个）----
    public var filter:Dynamic;
    public var show:Dynamic;
    public var setY:Dynamic;
    public var close:Dynamic;
    public var createPopupEntries:Dynamic;
    public var createScrollBar:Dynamic;
    public var onKeyDown:Dynamic;
    public var updateIndices:Dynamic;
    public var bound:Dynamic;
    public var updateEntries:Dynamic;
    public var updateLabels:Dynamic;
    public var updateSelectedItem:Dynamic;
    public var setItems:Dynamic;
    public var filterItems:Dynamic;
    public var sortItems:Dynamic;
    public var startsWithExt:Dynamic;
    public var set_filter:Dynamic;

    function bound(index:Int)
    	{
    		return Std.int(FlxMath.bound(index, 0, items.length - 1));
    	}
    public function close()
    	{
    		visible = false;
    		filter = null;

    		if (closed != null)
    			closed();
    	}
    function createPopupEntries(amount:Int)
    	{
    		for (i in 0...amount)
    		{
    			var entry = new CompletionListEntry();
    			entries.push(entry);
    			addChild(entry);
    			entry.y = CompletionListEntry.HEIGHT * i;
    		}
    	}
    function createScrollBar()
    	{
    		scrollBar = new CompletionListScrollBar(CompletionListEntry.WIDTH, 0, 5, actualHeight);
    		addChild(scrollBar);
    	}
    function filterItems(filter:String):Array<String>
    	{
    		if (filter == null)
    			filter = "";

    		return sortItems(filter, originalItems.filter(function(item)
    		{
    			return item.toLowerCase().contains(filter.toLowerCase());
    		}));
    	}
    public function new(capacity:Int)
    	{
    		super();

    		visible = false;
    		upperVisibleIndex = capacity - 1;
    		actualHeight = capacity * CompletionListEntry.HEIGHT;

    		createPopupEntries(capacity);
    		createScrollBar();
    		updateSelectedItem();
    	}
    public function onKeyDown(e:KeyboardEvent)
    	{
    		if (!visible)
    			return;

    		switch (e.keyCode)
    		{
    			case Keyboard.DOWN:
    				updateIndices(1);

    			case Keyboard.UP:
    				updateIndices(-1);

    			case Keyboard.ENTER | Keyboard.TAB:
    				if (completed != null)
    					completed(items[selectedIndex]);
    				close();
    				return;

    			case Keyboard.ESCAPE:
    				close();
    				return;
    		}

    		updateEntries();
    	}
    function setItems(items:Array<String>)
    	{
    		if (items == null)
    			return;
    		if (items.length == 0)
    			close();

    		this.items = items;

    		selectedIndex = 0;
    		lowerVisibleIndex = 0;
    		upperVisibleIndex = entries.length - 1;
    		updateEntries();
    	}
    public function setY(y:Float)
    	{
    		this.y = y - actualHeight;
    	}
    function set_filter(filter:String):String
    	{
    		if (filter == this.filter)
    			return filter;

    		setItems(filterItems(filter));
    		return this.filter = filter;
    	}
    public function show(x:Float, items:Array<String>)
    	{
    		visible = true;
    		this.x = x;
    		this.originalItems = items;
    		filter = "";

    		updateEntries();
    	}
    function sortItems(filter:String, items:Array<String>):Array<String>
    	{
    		if (filter == "")
    			return items;

    		items.sort(function(a, b)
    		{
    			var valueA = startsWithExt(a, filter);
    			var valueB = startsWithExt(b, filter);
    			if (valueA > valueB)
    				return -valueA;
    			if (valueB > valueA)
    				return valueB;

    			if (valueA == valueB)
    				return Std.int(a.length - b.length);
    			return 0;
    		});
    		return items;
    	}
    function startsWithExt(s:String, start:String):Int
    	{
    		if (s.startsWith(start))
    			return 2;
    		if (~/^[_]+/.replace(s, "").startsWith(start))
    			return 1;
    		return 0;
    	}
    function updateEntries()
    	{
    		updateLabels();
    		updateSelectedItem();
    		scrollBar.updateHandle(lowerVisibleIndex, items.length, entries.length);
    	}
    function updateIndices(modifier:Int)
    	{
    		selectedIndex = bound(selectedIndex + modifier);
    		if (FlxMath.inBounds(selectedIndex, lowerVisibleIndex, upperVisibleIndex))
    			return;

    		// scroll visible area
    		lowerVisibleIndex = bound(lowerVisibleIndex + modifier);
    		upperVisibleIndex = bound(upperVisibleIndex + modifier);
    		var range = upperVisibleIndex - lowerVisibleIndex;

    		if (range == items.length)
    			return;

    		// hit lower or upper end
    		if (lowerVisibleIndex == 0)
    			upperVisibleIndex = entries.length - 1;
    		else if (upperVisibleIndex == items.length - 1)
    			lowerVisibleIndex = items.length - entries.length;
    	}
    function updateLabels()
    	{
    		for (i in 0...entries.length)
    		{
    			var selectedItem = items[lowerVisibleIndex + i];
    			if (selectedItem == null)
    				selectedItem = "";
    			entries[i].setItem(selectedItem);
    		}
    	}
    function updateSelectedItem()
    	{
    		for (entry in entries)
    			entry.selected = false;
    		entries[selectedIndex - lowerVisibleIndex].selected = true;

    		if (selectionChanged != null)
    			selectionChanged(items[selectedIndex]);
    	}
}
