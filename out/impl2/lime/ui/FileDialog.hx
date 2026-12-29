package lime.ui;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FileDialog {
    // ---- 字段（成员表实证，3 个）----
    public var browse:Dynamic;
    public var open:Dynamic;
    public var save:Dynamic;

    public function browse(type:FileDialogType = null, filter:String = null, defaultPath:String = null, title:String = null):Bool
    	{
    		if (type == null) type = FileDialogType.OPEN;

    		#if desktop
    		var worker = new BackgroundWorker();

    		worker.doWork.add(function(_)
    		{
    			switch (type)
    			{
    				case OPEN:
    					#if linux
    					if (title == null) title = "Open File";
    					#end

    					var path = null;
    					#if hl
    					var bytes = NativeCFFI.lime_file_dialog_open_file(title, filter, defaultPath);
    					if (bytes != null)
    					{
    						path = @:privateAccess String.fromUTF8(cast bytes);
    					}
    					#else
    					path = NativeCFFI.lime_file_dialog_open_file(title, filter, defaultPath);
    					#end

    					worker.sendComplete(path);

    				case OPEN_MULTIPLE:
    					#if linux
    					if (title == null) title = "Open Files";
    					#end

    					var paths = null;
    					#if hl
    					var bytes:NativeArray<HLBytes> = cast NativeCFFI.lime_file_dialog_open_files(title, filter, defaultPath);
    					if (bytes != null)
    					{
    						paths = [];
    						for (i in 0...bytes.length)
    						{
    							paths[i] = @:privateAccess String.fromUTF8(bytes[i]);
    						}
    					}
    					#else
    					paths = NativeCFFI.lime_file_dialog_open_files(title, filter, defaultPath);
    					#end

    					worker.sendComplete(paths);

    				case OPEN_DIRECTORY:
    					#if linux
    					if (title == null) title = "Open Directory";
    					#end

    					var path = null;
    					#if hl
    					var bytes = NativeCFFI.lime_file_dialog_open_directory(title, filter, defaultPath);
    					if (bytes != null)
    					{
    						path = @:privateAccess String.fromUTF8(cast bytes);
    					}
    					#else
    					path = NativeCFFI.lime_file_dialog_open_directory(title, filter, defaultPath);
    					#end

    					worker.sendComplete(path);

    				case SAVE:
    					#if linux
    					if (title == null) title = "Save File";
    					#end

    					var path = null;
    					#if hl
    					var bytes = NativeCFFI.lime_file_dialog_save_file(title, filter, defaultPath);
    					if (bytes != null)
    					{
    						path = @:privateAccess String.fromUTF8(cast bytes);
    					}
    					#else
    					path = NativeCFFI.lime_file_dialog_save_file(title, filter, defaultPath);
    					#end

    					worker.sendComplete(path);
    			}
    		});

    		worker.onComplete.add(function(result)
    		{
    			switch (type)
    			{
    				case OPEN, OPEN_DIRECTORY, SAVE:
    					var path:String = cast result;

    					if (path != null)
    					{
    						// Makes sure the filename ends with extension
    						if (type == SAVE && filter != null && path.indexOf(".") == -1)
    						{
    							path += "." + filter;
    						}

    						onSelect.dispatch(path);
    					}
    					else
    					{
    						onCancel.dispatch();
    					}

    				case OPEN_MULTIPLE:
    					var paths:Array<String> = cast result;

    					if (paths != null && paths.length > 0)
    					{
    						onSelectMultiple.dispatch(paths);
    					}
    					else
    					{
    						onCancel.dispatch();
    					}
    			}
    		});

    		worker.run();

    		return true;
    		#else
    		onCancel.dispatch();
    		return false;
    		#end
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.ui.FileDialog.new");
    }
    public function open(filter:String = null, defaultPath:String = null, title:String = null):Bool
    	{
    		#if desktop
    		var worker = new BackgroundWorker();

    		worker.doWork.add(function(_)
    		{
    			#if linux
    			if (title == null) title = "Open File";
    			#end

    			var path = null;
    			#if hl
    			var bytes = NativeCFFI.lime_file_dialog_open_file(title, filter, defaultPath);
    			if (bytes != null) path = @:privateAccess String.fromUTF8(cast bytes);
    			#else
    			path = NativeCFFI.lime_file_dialog_open_file(title, filter, defaultPath);
    			#end

    			worker.sendComplete(path);
    		});

    		worker.onComplete.add(function(path:String)
    		{
    			if (path != null)
    			{
    				try
    				{
    					var data = File.getBytes(path);
    					onOpen.dispatch(data);
    					return;
    				}
    				catch (e:Dynamic) {}
    			}

    			onCancel.dispatch();
    		});

    		worker.run();

    		return true;
    		#else
    		onCancel.dispatch();
    		return false;
    		#end
    	}
    public function save(data:Resource, filter:String = null, defaultPath:String = null, title:String = null, type:String = "application/octet-stream"):Bool
    	{
    		if (data == null)
    		{
    			onCancel.dispatch();
    			return false;
    		}

    		#if desktop
    		var worker = new BackgroundWorker();

    		worker.doWork.add(function(_)
    		{
    			#if linux
    			if (title == null) title = "Save File";
    			#end

    			var path = null;
    			#if hl
    			var bytes = NativeCFFI.lime_file_dialog_save_file(title, filter, defaultPath);
    			path = @:privateAccess String.fromUTF8(cast bytes);
    			#else
    			path = NativeCFFI.lime_file_dialog_save_file(title, filter, defaultPath);
    			#end

    			worker.sendComplete(path);
    		});

    		worker.onComplete.add(function(path:String)
    		{
    			if (path != null)
    			{
    				try
    				{
    					File.saveBytes(path, data);
    					onSave.dispatch(path);
    					return;
    				}
    				catch (e:Dynamic) {}
    			}

    			onCancel.dispatch();
    		});

    		worker.run();

    		return true;
    		#elseif (js && html5)
    		// TODO: Cleaner API for mimeType detection

    		var defaultExtension = "";

    		if (Image.__isPNG(data))
    		{
    			type = "image/png";
    			defaultExtension = ".png";
    		}
    		else if (Image.__isJPG(data))
    		{
    			type = "image/jpeg";
    			defaultExtension = ".jpg";
    		}
    		else if (Image.__isGIF(data))
    		{
    			type = "image/gif";
    			defaultExtension = ".gif";
    		}
    		else if (Image.__isWebP(data))
    		{
    			type = "image/webp";
    			defaultExtension = ".webp";
    		}

    		var path = defaultPath != null ? Path.withoutDirectory(defaultPath) : "download" + defaultExtension;
    		var buffer = (data : Bytes).getData();
    		buffer = buffer.slice(0, (data : Bytes).length);

    		#if commonjs
    		untyped #if haxe4 js.Syntax.code #else __js__ #end ("require ('file-saver')")(new Blob([buffer], {type: type}), path, true);
    		#else
    		untyped window.saveAs(new Blob([buffer], {type: type}), path, true);
    		#end
    		onSave.dispatch(path);
    		return true;
    		#else
    		onCancel.dispatch();
    		return false;
    		#end
    	}
}
