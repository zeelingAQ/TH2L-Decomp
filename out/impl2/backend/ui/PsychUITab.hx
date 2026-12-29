package backend.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PsychUITab {
    // ---- 字段（成员表实证，11 个）----
    public var name:Dynamic;
    public var destroy:Dynamic;
    public var name:Dynamic;
    public var draw:Dynamic;
    public var destroy:Dynamic;
    public var updateMenu:Dynamic;
    public var drawMenu:Dynamic;
    public var resize:Dynamic;
    public var set_name:Dynamic;
    public var set_cameras:Dynamic;
    public var set_camera:Dynamic;

    override function destroy()
    	{
    		text = FlxDestroyUtil.destroy(text);
    		menu = FlxDestroyUtil.destroy(menu);
    		super.destroy();
    	}
    override function draw()
    	{
    		super.draw();

    		if(visible && text != null && text.exists && text.visible)
    		{
    			text.x = x;
    			text.y = y + height/2 - text.height/2;
    			text.draw();
    		}
    	}
    public function drawMenu(parent:PsychUIBox)
    	{
    		if(menu != null && menu.exists && menu.visible)
    		{
    			menu.x = parent.x;
    			menu.y = parent.y + parent.tabHeight;
    			menu.draw();
    		}
    	}
    public function new(name:String)
    	{
    		super();
    		makeGraphic(1, 1, FlxColor.WHITE);
    		color = FlxColor.BLACK;
    		alpha = 0.6;

    		@:bypassAccessor this.name = name;
    		text = new FlxText(0, 0, 100, name);
    		text.alignment = CENTER;
    	}
    public function resize(width:Int, height:Int)
    	{
    		setGraphicSize(width, height);
    		updateHitbox();
    		text.fieldWidth = width;
    	}
    override function set_camera(v:FlxCamera)
    	{
    		text.camera = v;
    		menu.camera = v;
    		return super.set_camera(v);
    	}
    override function set_cameras(v:Array<FlxCamera>)
    	{
    		text.cameras = v;
    		menu.cameras = v;
    		return super.set_cameras(v);
    	}
    function set_name(v:String)
    	{
    		text.text = v;
    		return (name = v);
    	}
    public function updateMenu(parent:PsychUIBox, elapsed:Float)
    	{
    		if(menu != null && menu.exists && menu.active)
    		{
    			menu.scrollFactor.set(parent.scrollFactor.x, parent.scrollFactor.y);
    			menu.update(elapsed);
    		}
    	}
}
