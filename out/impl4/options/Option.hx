package options;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Option {

    public function __default_getValue():Dynamic {
        throw new haxe.Exception("TODO options.Option.__default_getValue");
    }
    public function __default_setValue():Dynamic {
        throw new haxe.Exception("TODO options.Option.__default_setValue");
    }
    public function change()
    	{
    		//nothing lol
    		if(onChange != null)
    			onChange();
    	}
    private function get_text()
    		return _text;

    	private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_translationKey-${getValue()}', _text);
    			return _text;
    		}
    		return null;
    	}
    public function new(name:String, description:String = '', variable:String, type:OptionType = BOOL, ?options:Array<String> = null, ?translation:String = null)
    	{
    		_name = name;
    		_translationKey = translation != null ? translation : _name;
    		this.name = Language.getPhrase('setting_$_translationKey', name);
    		this.description = Language.getPhrase('description_$_translationKey', description);
    		this.variable = variable;
    		this.type = type;
    		this.options = options;

    		if(this.type != KEYBIND) this.defaultValue = Reflect.getProperty(ClientPrefs.defaultData, variable);
    		switch(type)
    		{
    			case BOOL:
    				if(defaultValue == null) defaultValue = false;
    			case INT, FLOAT:
    				if(defaultValue == null) defaultValue = 0;
    			case PERCENT:
    				if(defaultValue == null) defaultValue = 1;
    				displayFormat = '%v%';
    				changeValue = 0.01;
    				minValue = 0;
    				maxValue = 1;
    				scrollSpeed = 0.5;
    				decimals = 2;
    			case STRING:
    				if(options.length > 0)
    					defaultValue = options[0];
    				if(defaultValue == null)
    					defaultValue = '';

    			case KEYBIND:
    				defaultValue = '';
    				defaultKeys = {gamepad: 'NONE', keyboard: 'NONE'};
    				keys = {gamepad: 'NONE', keyboard: 'NONE'};
    		}

    		try
    		{
    			if(getValue() == null)
    				setValue(defaultValue);

    			switch(type)
    			{
    				case STRING:
    					var num:Int = options.indexOf(getValue());
    					if(num > -1) curOption = num;

    				default:
    			}
    		}
    		catch(e) {}
    	}
    private function set_text(newValue:String = '')
    	{
    		if(child != null)
    		{
    			_text = newValue;
    			child.text = Language.getPhrase('setting_$_translationKey-${getValue()}', _text);
    			return _text;
    		}
    		return null;
    	}
}
