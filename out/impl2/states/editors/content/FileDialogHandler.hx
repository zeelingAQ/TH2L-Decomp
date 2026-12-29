package states.editors.content;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileDialogHandler {
    // ---- 字段（成员表实证，11 个）----
    public var save:Dynamic;
    public var open:Dynamic;
    public var openDirectory:Dynamic;
    public var onSaveComplete:Dynamic;
    public var onLoadComplete:Dynamic;
    public var onLoadDirectoryComplete:Dynamic;
    public var onCancelFn:Dynamic;
    public var onErrorFn:Dynamic;
    public var _startUp:Dynamic;
    public var removeEvents:Dynamic;
    public var destroy:Dynamic;

    function _startUp(onComplete:Void->Void, onCancel:Void->Void, onError:Void->Void)
    	{
    		this.onComplete = onComplete;
    		this.onCancel = onCancel;
    		this.onError = onError;
    		this.completed = false;

    		this.data = null;
    		this.path = null;
    	}
    override function destroy()
    	{
    		removeEvents();
    		_fileRef = null;
    		_currentEvent = null;
    		onComplete = null;
    		onCancel = null;
    		onError = null;
    		data = null;
    		path = null;
    		completed = true;
    		super.destroy();
    	}
    public function new()
    	{
    		_fileRef = new FileReferenceCustom();
    		_fileRef.addEventListener(Event.CANCEL, onCancelFn);
    		_fileRef.addEventListener(IOErrorEvent.IO_ERROR, onErrorFn);

    		super();
    	}
    function onCancelFn(_)
    	{
    		removeEvents();
    		this.completed = true;
    		if(onCancel != null) onError();
    	}
    function onErrorFn(_)
    	{
    		removeEvents();
    		this.completed = true;
    		if(onError != null) onError();
    	}
    function onLoadComplete(_)
    	{
    		@:privateAccess
    		this.path = _fileRef.__path;
    		this.data = File.getContent(this.path);
    		this.completed = true;
    		trace('Loaded file from: $path');

    		removeEvents();
    		this.completed = true;
    		if(onComplete != null)
    			onComplete();
    	}
    function onLoadDirectoryComplete(_)
    	{
    		@:privateAccess
    		this.path = _fileRef.__path;
    		this.completed = true;
    		trace('Loaded directory: $path');

    		removeEvents();
    		this.completed = true;
    		if(onComplete != null)
    			onComplete();
    	}
    function onSaveComplete(_)
    	{
    		@:privateAccess
    		this.path = _fileRef._trackSavedPath;
    		this.completed = true;
    		trace('Saved file to: $path');

    		removeEvents();
    		this.completed = true;
    		if(onComplete != null) onComplete();
    	}
    public function open(?defaultName:String = null, ?title:String = null, ?filter:Array<FileFilter> = null, ?onComplete:Void->Void, ?onCancel:Void->Void, ?onError:Void->Void)
    	{
    		if(!completed)
    		{
    			throw new Exception('You must finish previous operation before starting a new one.');
    		}

    		this._dialogMode = OPEN;
    		_startUp(onComplete, onCancel, onError);
    		if(filter == null) filter = [new FileFilter('JSON', 'json')];
    		#if mac
    		filter = [];
    		#end

    		removeEvents();
    		_currentEvent = onLoadComplete;
    		_fileRef.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, _currentEvent);
    		_fileRef.browseEx(OPEN, defaultName, title, filter);
    	}
    public function openDirectory(?title:String = null, ?onComplete:Void->Void, ?onCancel:Void->Void, ?onError:Void->Void)
    	{
    		if(!completed)
    		{
    			throw new Exception('You must finish previous operation before starting a new one.');
    		}

    		this._dialogMode = OPEN_DIRECTORY;
    		_startUp(onComplete, onCancel, onError);

    		removeEvents();
    		_currentEvent = onLoadDirectoryComplete;
    		_fileRef.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, _currentEvent);
    		_fileRef.browseEx(OPEN_DIRECTORY, null, title);
    	}
    function removeEvents()
    	{
    		if(_currentEvent == null) return;

    		_fileRef.removeEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, _currentEvent);
    		_currentEvent = null;
    	}
    public function save(?fileName:String = '', ?dataToSave:String = '', ?onComplete:Void->Void, ?onCancel:Void->Void, ?onError:Void->Void)
    	{
    		if(!completed)
    		{
    			throw new Exception('You must finish previous operation before starting a new one.');
    		}

    		this._dialogMode = SAVE;
    		_startUp(onComplete, onCancel, onError);

    		removeEvents();
    		_currentEvent = onSaveComplete;
    		_fileRef.addEventListener(#if desktop Event.SELECT #else Event.COMPLETE #end, _currentEvent);
    		_fileRef.save(dataToSave, fileName);
    	}
}
