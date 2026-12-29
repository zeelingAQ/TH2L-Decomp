package openfl.net;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileReference {
    // ---- 字段（成员表实证，6 个）----
    public var creationDate:Dynamic;
    public var modificationDate:Dynamic;
    public var name:Dynamic;
    public var size:Dynamic;
    public var type:Dynamic;
    public var extension:Dynamic;

    public function browse(typeFilter:Array<FileFilter> = null):Bool
    	{
    		__data = null;
    		__path = null;

    		#if desktop
    		var filter:String = null;

    		if (typeFilter != null)
    		{
    			var filters:Array<String> = [];

    			for (type in typeFilter)
    			{
    				filters.push(StringTools.replace(StringTools.replace(type.extension, "*.", ""), ";", ","));
    			}

    			filter = filters.join(";");
    		}

    		#if (lime && !macro)
    		var openFileDialog = new FileDialog();
    		openFileDialog.onCancel.add(openFileDialog_onCancel);
    		openFileDialog.onSelect.add(openFileDialog_onSelect);
    		openFileDialog.browse(OPEN, filter);
    		return true;
    		#end
    		#elseif (js && html5)
    		var filter:String = null;
    		if (typeFilter != null)
    		{
    			var filters:Array<String> = [];
    			for (type in typeFilter)
    			{
    				filters.push(StringTools.replace(StringTools.replace(type.extension, "*.", "."), ";", ","));
    			}
    			filter = filters.join(",");
    		}
    		if (filter != null)
    		{
    			__inputControl.setAttribute("accept", filter);
    		}
    		else
    		{
    			__inputControl.removeAttribute("accept");
    		}
    		__inputControl.onchange = function()
    		{
    			if (__inputControl.files.length == 0)
    			{
    				#if openfl_pool_events
    				var cancelEvent = Event.__pool.get();
    				cancelEvent.type = Event.CANCEL;
    				#else
    				var cancelEvent = new Event(Event.CANCEL);
    				#end

    				dispatchEvent(cancelEvent);

    				#if openfl_pool_events
    				Event.__pool.release(cancelEvent);
    				#end
    				return;
    			}
    			var file = __inputControl.files[0];
    			modificationDate = Date.fromTime(file.lastModified);
    			creationDate = modificationDate;
    			size = file.size;
    			type = "." + Path.extension(file.name);
    			name = Path.withoutDirectory(file.name);
    			__path = file.name;

    			#if openfl_pool_events
    			var selectEvent = Event.__pool.get();
    			selectEvent.type = Event.SELECT;
    			#else
    			var selectEvent = new Event(Event.SELECT);
    			#end

    			dispatchEvent(selectEvent);

    			#if openfl_pool_events
    			Event.__pool.release(selectEvent);
    			#end
    		}
    		__inputControl.click();
    		return true;
    		#end

    		return false;
    	}
    public function cancel():Void
    	{
    		if (__urlLoader != null)
    		{
    			__urlLoader.close();
    		}
    	}
    public function download(request:URLRequest, defaultFileName:String = null):Void
    	{
    		__data = null;
    		__path = null;

    		__urlLoader = new URLLoader();
    		__urlLoader.dataFormat = BINARY;
    		__urlLoader.addEventListener(Event.OPEN, urlLoader_onOpen);
    		__urlLoader.addEventListener(Event.COMPLETE, urlLoader_download_onComplete);
    		__urlLoader.addEventListener(IOErrorEvent.IO_ERROR, urlLoader_onIOError);
    		__urlLoader.addEventListener(ProgressEvent.PROGRESS, urlLoader_onProgress);
    		__urlLoader.load(request);

    		#if (lime && !macro)
    		var saveFileDialog = new FileDialog();
    		saveFileDialog.onCancel.add(saveFileDialog_onCancel);
    		saveFileDialog.onSelect.add(saveFileDialog_onSelect);
    		saveFileDialog.browse(SAVE, defaultFileName != null ? Path.extension(defaultFileName) : null, defaultFileName);
    		#end

    		#if (js && html5)
    		__pendingDownload = true;
    		__pendingDefaultFileName = defaultFileName;
    		#end
    	}
    public function get_creationDate():Dynamic {
        return creationDate;
    }
    public function get_extension():Dynamic {
        return extension;
    }
    public function get_modificationDate():Dynamic {
        return modificationDate;
    }
    public function get_name():Dynamic {
        return name;
    }
    public function get_size():Dynamic {
        return size;
    }
    public function get_type():Dynamic {
        return type;
    }
    public function load():Void
    	{
    		#if sys
    		if (__path != null)
    		{
    			data = Bytes.fromFile(__path);
    			openFileDialog_onComplete();
    		}
    		#elseif (js && html5 && lime)
    		var file = __inputControl.files[0];
    		var reader = new FileReader();
    		reader.onload = function(evt)
    		{
    			data = ByteArray.fromArrayBuffer(cast evt.target.result);
    			openFileDialog_onComplete();
    		}
    		reader.onerror = function(evt)
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    		}
    		reader.readAsArrayBuffer(file);
    		#end
    	}
    public function new(value:String)
    	{
    		this.value = value;
    		this.documentation = "`\"" + value + "\"` (auto generated).";
    	}
    @:noCompletion private function openFileDialog_onCancel():Void
    	{
    		#if openfl_pool_events
    		var cancelEvent = Event.__pool.get();
    		cancelEvent.type = Event.CANCEL;
    		#else
    		var cancelEvent = new Event(Event.CANCEL);
    		#end

    		dispatchEvent(cancelEvent);

    		#if openfl_pool_events
    		Event.__pool.release(cancelEvent);
    		#end
    	}
    @:noCompletion private function openFileDialog_onComplete():Void
    	{
    		#if openfl_pool_events
    		var completeEvent = Event.__pool.get();
    		completeEvent.type = Event.COMPLETE;
    		#else
    		var completeEvent = new Event(Event.COMPLETE);
    		#end

    		dispatchEvent(completeEvent);

    		#if openfl_pool_events
    		Event.__pool.release(completeEvent);
    		#end
    	}
    @:noCompletion private function openFileDialog_onSelect(path:String):Void
    	{
    		#if sys
    		var fileInfo = FileSystem.stat(path);
    		creationDate = fileInfo.ctime;
    		modificationDate = fileInfo.mtime;
    		size = fileInfo.size;
    		type = "." + Path.extension(path);
    		#end

    		name = Path.withoutDirectory(path);
    		__path = path;

    		#if openfl_pool_events
    		var selectEvent = Event.__pool.get();
    		selectEvent.type = Event.SELECT;
    		#else
    		var selectEvent = new Event(Event.SELECT);
    		#end

    		dispatchEvent(selectEvent);

    		#if openfl_pool_events
    		Event.__pool.release(selectEvent);
    		#end
    	}
    public function save(data:Dynamic, defaultFileName:String = null):Void
    	{
    		__data = null;
    		__path = null;

    		if (data == null) return;

    		#if desktop
    		if ((data is ByteArrayData))
    		{
    			__data = data;
    		}
    		else
    		{
    			__data = new ByteArray();
    			__data.writeUTFBytes(Std.string(data));
    		}

    		#if (lime && !macro)
    		var saveFileDialog = new FileDialog();
    		saveFileDialog.onCancel.add(saveFileDialog_onCancel);
    		saveFileDialog.onSelect.add(saveFileDialog_onSelect);
    		saveFileDialog.browse(SAVE, defaultFileName != null ? Path.extension(defaultFileName) : null, defaultFileName);
    		#end
    		#elseif (js && html5)
    		if ((data is ByteArrayData))
    		{
    			__data = data;
    		}
    		else
    		{
    			__data = new ByteArray();
    			__data.writeUTFBytes(Std.string(data));
    		}

    		#if (lime && !macro)
    		var saveFileDialog = new FileDialog();
    		saveFileDialog.onCancel.add(saveFileDialog_onCancel);
    		saveFileDialog.onSave.add(saveFileDialog_onSave);
    		saveFileDialog.save(__data, defaultFileName != null ? Path.extension(defaultFileName) : null, defaultFileName);
    		#end
    		#end
    	}
    @:noCompletion private function saveFileDialog_onCancel():Void
    	{
    		#if openfl_pool_events
    		var cancelEvent = Event.__pool.get();
    		cancelEvent.type = Event.CANCEL;
    		#else
    		var cancelEvent = new Event(Event.CANCEL);
    		#end

    		dispatchEvent(cancelEvent);

    		#if openfl_pool_events
    		Event.__pool.release(cancelEvent);
    		#end
    	}
    @:noCompletion private function saveFileDialog_onSave(path:String):Void
    	{
    		Timer.delay(function()
    		{
    			#if openfl_pool_events
    			var completeEvent = Event.__pool.get();
    			completeEvent.type = Event.COMPLETE;
    			#else
    			var completeEvent = new Event(Event.COMPLETE);
    			#end

    			dispatchEvent(completeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(completeEvent);
    			#end
    		}, 1);
    	}
    @:noCompletion private function saveFileDialog_onSelect(path:String):Void
    	{
    		#if (desktop && sys)
    		name = Path.withoutDirectory(path);

    		if (__data != null)
    		{
    			File.saveBytes(path, __data);

    			__data = null;
    			__path = null;
    		}
    		else
    		{
    			__path = path;
    		}
    		#end

    		#if openfl_pool_events
    		var selectEvent = Event.__pool.get();
    		selectEvent.type = Event.SELECT;
    		#else
    		var selectEvent = new Event(Event.SELECT);
    		#end

    		dispatchEvent(selectEvent);

    		#if openfl_pool_events
    		Event.__pool.release(selectEvent);
    		#end
    	}
    public function upload(request:URLRequest, uploadDataFieldName:String = "Filedata", testUpload:Bool = false):Void
    	{
    		#if sys
    		if (__path == null || !FileSystem.exists(__path))
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    			return;
    		}
    		var fileBytes:ByteArray = null;
    		try
    		{
    			fileBytes = sys.io.File.getBytes(__path);
    		}
    		catch (e:Dynamic)
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    			return;
    		}
    		__uploadFileBytes(request, uploadDataFieldName, fileBytes);
    		#elseif (js && html5 && lime)
    		var file = __inputControl.files[0];
    		var reader = new FileReader();
    		reader.onload = function(evt)
    		{
    			var fileBytes = ByteArray.fromArrayBuffer(cast evt.target.result);
    			__uploadFileBytes(request, uploadDataFieldName, fileBytes);
    		}
    		reader.onerror = function(evt)
    		{
    			dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR));
    		}
    		#else
    		openfl.utils._internal.Lib.notImplemented();
    		#end
    	}
    @:noCompletion private function urlLoader_download_onComplete(event:Event):Void
    	{
    		if ((__urlLoader.data is ByteArrayData))
    		{
    			__data = __urlLoader.data;
    		}
    		else
    		{
    			__data = new ByteArray();
    			__data.writeUTFBytes(Std.string(__urlLoader.data));
    		}

    		#if (desktop && sys)
    		if (__path != null)
    		{
    			File.saveBytes(__path, __data);

    			__path = null;
    			__data = null;
    		}
    		#end

    		#if (js && html5)
    		#if (lime && !macro)
    		if (__pendingDownload)
    		{
    			// Maybe just use an achor element and save the data as a blob with js instead of invoking lime?
    			var saveFileDialog = new FileDialog();
    			saveFileDialog.save(__data, __pendingDefaultFileName != null ? Path.extension(__pendingDefaultFileName) : null, __pendingDefaultFileName);
    			__pendingDownload = false;
    			__pendingDefaultFileName = null;
    		}
    		#end
    		#end

    		dispatchEvent(event);
    	}
    @:noCompletion private function urlLoader_onIOError(event:IOErrorEvent):Void
    	{
    		#if (js && html5)
    		if (__pendingDownload)
    		{
    			__pendingDownload = false;
    			__pendingDefaultFileName = null;
    		}
    		#end

    		dispatchEvent(event);
    	}
    @:noCompletion private function urlLoader_onOpen(event:Event):Void
    	{
    		dispatchEvent(event);
    	}
    @:noCompletion private function urlLoader_onProgress(event:ProgressEvent):Void
    	{
    		dispatchEvent(event);
    	}
    @:noCompletion private function urlLoader_upload_onComplete(event:Event):Void
    	{
    		var urlLoader:URLLoader = cast event.currentTarget;
    		dispatchEvent(new DataEvent(DataEvent.UPLOAD_COMPLETE_DATA, false, false, urlLoader.data));
    	}
    @:noCompletion private function urlLoader_upload_onHttpResponseStatus(event:HTTPStatusEvent):Void
    	{
    		dispatchEvent(event);
    	}
    @:noCompletion private function urlLoader_upload_onHttpStatus(event:HTTPStatusEvent):Void
    	{
    		if (event.status == 200)
    		{
    			// httpStatus is not dispatched if upload is successful
    			// instead complete is dispatched
    			#if openfl_pool_events
    			var completeEvent = Event.__pool.get();
    			completeEvent.type = Event.COMPLETE;
    			#else
    			var completeEvent = new Event(Event.COMPLETE);
    			#end

    			dispatchEvent(completeEvent);

    			#if openfl_pool_events
    			Event.__pool.release(completeEvent);
    			#end
    		}
    		else if (event.status != 0)
    		{
    			// dispatched only for errors
    			dispatchEvent(event);
    		}
    	}
}
