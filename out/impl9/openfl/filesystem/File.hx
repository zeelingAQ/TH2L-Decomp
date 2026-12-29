package openfl.filesystem;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class File {
    // ---- 字段（成员表实证，4 个）----
    public var name:Dynamic;
    public var type:Dynamic;
    public var size:Dynamic;
    public var parent:Dynamic;

    public function canonicalize():Void
    	{
    		var segs:Array<String> = __path.split(separator);

    		var cPath:String = __driveLetters[__driveLetters.indexOf(segs[0].toUpperCase() + separator)];
    		var start:Int = 1;
    		if (cPath == null)
    		{
    			// fall back to unix paths
    			var firstSeg = segs[1];
    			if (firstSeg == "." || firstSeg == "..")
    			{
    				cPath = separator;
    			}
    			else
    			{
    				cPath = separator + firstSeg + separator;
    			}
    			start = 2;
    		}

    		var i = segs.length - 1;
    		var dotDotStack = 0;
    		while (i >= start)
    		{
    			var seg = segs[i];
    			if (seg == ".")
    			{
    				segs.splice(i, 1);
    			}
    			else
    			{
    				var isDotDot = seg == "..";
    				if (dotDotStack > 0 && !isDotDot)
    				{
    					segs.splice(i, 1);
    					dotDotStack--;
    				}
    				else if (isDotDot)
    				{
    					segs.splice(i, 1);
    					dotDotStack++;
    				}
    			}
    			i--;
    		}

    		for (i in start...segs.length)
    		{
    			cPath += __canonicalize(cPath, segs[i]) + separator;
    		}

    		__path = Path.removeTrailingSlashes(cPath);
    	}
    public function __createIoErrorEvent():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__createIoErrorEvent");
    }
    public function __dispatchCancel():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__dispatchCancel");
    }
    public function __dispatchSelect():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__dispatchSelect");
    }
    public function __dispatchSelectMultiple():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__dispatchSelectMultiple");
    }
    public function __formatPath():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__formatPath");
    }
    public function __getFilterTypes():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__getFilterTypes");
    }
    public function __getTempPath():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__getTempPath");
    }
    public function __replaceWindowsEnvVars():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__replaceWindowsEnvVars");
    }
    public function __updateFileStats():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__updateFileStats");
    }
    public function __winGetHiddenAttr():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.__winGetHiddenAttr");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.boot");
    }
    override public function browse(typeFilter:Array<FileFilter> = null):Bool
    	{
    		browseForOpen("Open", typeFilter);
    		return false;
    	}
    public function browseForDirectory(title:String):Void
    	{
    		if (__fileDialog != null)
    		{
    			throw new IllegalOperationError("File Dialog is already open.");
    		}
    		#if (lime && !macro)
    		__fileDialog = new FileDialog();
    		__fileDialog.onSelect.add(__dispatchSelect, true);
    		__fileDialog.onCancel.add(__dispatchCancel);
    		__fileDialog.browse(OPEN_DIRECTORY, null, __path, title);
    		#end
    	}
    public function browseForOpen(title:String, typeFilter:Array<FileFilter> = null)
    	{
    		if (__fileDialog != null)
    		{
    			throw new IllegalOperationError("File Dialog is already open.");
    		}
    		#if (lime && !macro)
    		__fileDialog = new FileDialog();
    		__fileDialog.onSelect.add(__dispatchSelect, true);
    		__fileDialog.onCancel.add(__dispatchCancel);
    		__fileDialog.browse(OPEN, __getFilterTypes(typeFilter), __path, title);
    		#end
    	}
    public function browseForOpenMultiple(title:String, typeFilter:Array<FileFilter> = null):Void
    	{
    		if (__fileDialog != null)
    		{
    			throw new IllegalOperationError("File Dialog is already open.");
    		}
    		#if (lime && !macro)
    		__fileDialog = new FileDialog();
    		__fileDialog.onSelectMultiple.add(__dispatchSelectMultiple, true);
    		__fileDialog.onCancel.add(__dispatchCancel);
    		__fileDialog.browse(OPEN_MULTIPLE, __getFilterTypes(typeFilter), __path, title);
    		#end
    	}
    public function browseForSave(title:String):Void
    	{
    		if (__fileDialog != null)
    		{
    			throw new IllegalOperationError("File Dialog is already open.");
    		}
    		#if (lime && !macro)
    		__fileDialog = new FileDialog();
    		__fileDialog.onSelect.add(__dispatchSelect, true);
    		__fileDialog.browse(SAVE, null, __path, title);
    		#end
    	}
    override public function cancel():Void
    	{
    		__fileWorker.cancel();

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
    public function canonicalize():Void
    	{
    		var segs:Array<String> = __path.split(separator);

    		var cPath:String = __driveLetters[__driveLetters.indexOf(segs[0].toUpperCase() + separator)];
    		var start:Int = 1;
    		if (cPath == null)
    		{
    			// fall back to unix paths
    			var firstSeg = segs[1];
    			if (firstSeg == "." || firstSeg == "..")
    			{
    				cPath = separator;
    			}
    			else
    			{
    				cPath = separator + firstSeg + separator;
    			}
    			start = 2;
    		}

    		var i = segs.length - 1;
    		var dotDotStack = 0;
    		while (i >= start)
    		{
    			var seg = segs[i];
    			if (seg == ".")
    			{
    				segs.splice(i, 1);
    			}
    			else
    			{
    				var isDotDot = seg == "..";
    				if (dotDotStack > 0 && !isDotDot)
    				{
    					segs.splice(i, 1);
    					dotDotStack--;
    				}
    				else if (isDotDot)
    				{
    					segs.splice(i, 1);
    					dotDotStack++;
    				}
    			}
    			i--;
    		}

    		for (i in start...segs.length)
    		{
    			cPath += __canonicalize(cPath, segs[i]) + separator;
    		}

    		__path = Path.removeTrailingSlashes(cPath);
    	}
    public function clone():File
    	{
    		var fileClass:Class<File> = File;

    		var fileClone:Dynamic = Type.createEmptyInstance(fileClass);

    		var fields:Array<String> = Type.getInstanceFields(fileClass);
    		for (field in fields)
    		{
    			try
    			{
    				Reflect.setProperty(fileClone, field, Reflect.getProperty(this, field));
    			}
    			catch (e:Dynamic) {}
    		}
    		return fileClone;
    	}
    public function copyTo(newLocation:FileReference, overwrite:Bool = false):Void
    	{
    		if (!overwrite && FileSystem.exists(newLocation.__path))
    		{
    			throw new Error("Overwrite is false.");
    		}
    		var newPath:String = newLocation.__path;
    		/*
    			* What if we had an additional argument, duplicate for copy and move that would
    			* work like this below:
    			*
    			if (!overwrite && FileSystem.exists(newPath))
    			{
    				var ext:String = Path.extension(newPath);

    				if (ext.length > 0)
    				{
    					ext = '.$ext';
    				}

    				var newPathWithoutExt:String = Path.withoutExtension(newPath);
    				var i:Int = 2;

    				while (FileSystem.exists(newPath))
    				{
    					newPath = newPathWithoutExt + '($i)$ext';
    					i++;
    				}
    		}*/

    		try
    		{
    			if (isDirectory)
    			{
    				FileSystem.createDirectory(newPath);
    				var files:Array<File> = getDirectoryListing();
    				for (file in files)
    				{
    					var newFile = new File(Path.join([newPath, file.name]));
    					file.copyTo(newFile, overwrite);
    				}
    			}
    			else
    			{
    				var newDirectory:String = Path.directory(newPath);
    				if (!FileSystem.exists(newDirectory))
    				{
    					FileSystem.createDirectory(newDirectory);
    				}
    				HaxeFile.copy(__path, newPath);
    			}
    		}
    		catch (e:Dynamic)
    		{
    			throw new Error("File or directory does not exist.", 3003);
    		}
    		// TODO: Error handing
    	}
    public function copyToAsync(newLocation:FileReference, overwrite:Bool = false):Void
    	{
    		__fileWorker = new BackgroundWorker();
    		__fileWorker.onError.add(function(e:Dynamic):Void
    		{
    			__fileWorker = null;
    			throw e;
    		});
    		__fileWorker.onComplete.add(function(event:Event):Void
    		{
    			__fileWorker = null;
    			dispatchEvent(event);
    		});
    		__fileWorker.doWork.add(function(m:Dynamic)
    		{
    			try
    			{
    				copyTo(newLocation, overwrite);
    			}
    			catch (e:Dynamic)
    			{
    				var ioErrorEvent = __createIoErrorEvent(e);
    				if (ioErrorEvent != null)
    				{
    					__fileWorker.sendComplete(ioErrorEvent);
    				}
    				else
    				{
    					__fileWorker.sendError(e);
    				}
    				return;
    			}
    			// don't dispatch events directly from doWork because the listeners
    			// will be called in the wrong thread
    			__fileWorker.sendComplete(new Event(Event.COMPLETE));
    		});

    		__fileWorker.run();
    	}
    public function createDirectory():Void
    	{
    		FileSystem.createDirectory(__path);
    	}
    public static function createTempDirectory():File
    	{
    		return new File(__getTempPath(true));
    	}
    public static function createTempFile():File
    	{
    		return new File(__getTempPath(false));
    	}
    public function deleteDirectory(deleteDirectoryContents:Bool = false):Void
    	{
    		if (deleteDirectoryContents)
    		{
    			var files:Array<File> = getDirectoryListing();

    			for (file in files)
    			{
    				if (file.isDirectory)
    				{
    					file.deleteDirectory(deleteDirectoryContents);
    				}
    				else
    				{
    					file.deleteFile();
    				}
    			}
    		}

    		try
    		{
    			FileSystem.deleteDirectory(__path);
    		}
    		catch (e:Dynamic)
    		{
    			throw new Error("Folder is not empty.", 3010);
    		}
    	}
    public function deleteDirectoryAsync(deleteDirectoryContents:Bool = false):Void
    	{
    		__fileWorker = new BackgroundWorker();
    		__fileWorker.onError.add(function(e:Dynamic):Void
    		{
    			__fileWorker = null;
    			throw e;
    		});
    		__fileWorker.onComplete.add(function(event:Event):Void
    		{
    			__fileWorker = null;
    			dispatchEvent(event);
    		});
    		__fileWorker.doWork.add(function(m:Dynamic)
    		{
    			try
    			{
    				deleteDirectory(deleteDirectoryContents);
    			}
    			catch (e:Dynamic)
    			{
    				var ioErrorEvent = __createIoErrorEvent(e);
    				if (ioErrorEvent != null)
    				{
    					__fileWorker.sendComplete(ioErrorEvent);
    				}
    				else
    				{
    					__fileWorker.sendError(e);
    				}
    				return;
    			}
    			// don't dispatch events directly from doWork because the listeners
    			// will be called in the wrong thread
    			__fileWorker.sendComplete(new Event(Event.COMPLETE));
    		});

    		__fileWorker.run();
    	}
    public function deleteFile():Void
    	{
    		FileSystem.deleteFile(__path);
    	}
    public function deleteFileAsync():Void
    	{
    		__fileWorker = new BackgroundWorker();
    		__fileWorker.onError.add(function(e:Dynamic):Void
    		{
    			__fileWorker = null;
    			throw e;
    		});
    		__fileWorker.onComplete.add(function(event:Event):Void
    		{
    			__fileWorker = null;
    			dispatchEvent(event);
    		});
    		__fileWorker.doWork.add(function(m:Dynamic)
    		{
    			try
    			{
    				deleteFile();
    			}
    			catch (e:Dynamic)
    			{
    				var ioErrorEvent = __createIoErrorEvent(e);
    				if (ioErrorEvent != null)
    				{
    					__fileWorker.sendComplete(ioErrorEvent);
    				}
    				else
    				{
    					__fileWorker.sendError(e);
    				}
    				return;
    			}
    			// don't dispatch events directly from doWork because the listeners
    			// will be called in the wrong thread
    			__fileWorker.sendComplete(new Event(Event.COMPLETE));
    		});

    		__fileWorker.run();
    	}
    public function getDirectoryListing():Array<File>
    	{
    		if (!isDirectory)
    		{
    			throw new Error("Not a directory.", 3007);
    		}

    		var fileNames:Array<String> = FileSystem.readDirectory(__path);
    		var files:Array<File> = [];

    		#if windows
    		for (fileName in fileNames)
    		{
    			files.push(new File(__path + separator + fileName));
    		}
    		#else
    		if (__path == separator)
    		{
    			for (fileName in fileNames)
    			{
    				// avoid double // when listing unix root
    				files.push(new File(separator + fileName));
    			}
    		}
    		else
    		{
    			for (fileName in fileNames)
    			{
    				files.push(new File(__path + separator + fileName));
    			}
    		}
    		#end

    		return files;
    	}
    public function getDirectoryListingAsync():Void
    	{
    		if (!isDirectory)
    		{
    			throw new Error("Not a directory.", 3007);
    		}

    		__fileWorker = new BackgroundWorker();
    		__fileWorker.onError.add(function(e:Dynamic):Void
    		{
    			__fileWorker = null;
    			throw e;
    		});
    		__fileWorker.onComplete.add(function(event:FileListEvent):Void
    		{
    			__fileWorker = null;
    			dispatchEvent(event);
    		});
    		__fileWorker.doWork.add(function(m:Dynamic)
    		{
    			var fileNames:Array<String> = null;
    			try
    			{
    				fileNames = FileSystem.readDirectory(__path);
    			}
    			catch (e:Dynamic)
    			{
    				var ioErrorEvent = __createIoErrorEvent(e);
    				if (ioErrorEvent != null)
    				{
    					__fileWorker.sendComplete(ioErrorEvent);
    				}
    				else
    				{
    					__fileWorker.sendError(e);
    				}
    				return;
    			}
    			var files:Array<File> = [];

    			#if windows
    			for (fileName in fileNames)
    			{
    				files.push(new File(__path + separator + fileName));
    			}
    			#else
    			if (__path == separator)
    			{
    				for (fileName in fileNames)
    				{
    					// avoid double // when listing unix root
    					files.push(new File(separator + fileName));
    				}
    			}
    			else
    			{
    				for (fileName in fileNames)
    				{
    					files.push(new File(__path + separator + fileName));
    				}
    			}
    			#end
    			// don't dispatch events directly from doWork because the listeners
    			// will be called in the wrong thread
    			__fileWorker.sendComplete(new FileListEvent(FileListEvent.DIRECTORY_LISTING, files));
    		});

    		__fileWorker.run();
    	}
    public function getRelativePath(ref:FileReference, useDotDot:Bool = false):String
    	{
    		// TODO: better string path and dot-dot parsing?

    		function breakPath(path:String):Array<String>
    		{
    			var dirs:Array<String> = [];
    			var lastBreak:Int = 0;

    			for (i in 0...path.length)
    			{
    				var char:String = path.charAt(i);

    				if (path.charAt(i) == "\\" || char == "/")
    				{
    					dirs.push(path.substring(lastBreak, i));
    					lastBreak = i + 1;
    				}
    			}

    			if (path.length != lastBreak)
    			{
    				dirs.push(path.substring(lastBreak, path.length));
    			}
    			return dirs;
    		}

    		var thisPath:Array<String> = breakPath(__path);
    		var refPath:Array<String> = breakPath(ref.__path);

    		var relatives:Array<String> = [];

    		if (thisPath.length >= refPath.length)
    		{
    			for (j in 0...thisPath.length)
    			{
    				if (useDotDot)
    				{
    					var thisSeg:String = thisPath[j];
    					var refSeg:String = refPath[j];

    					if (thisSeg == refSeg)
    					{
    						continue;
    					}
    					if (j == 0)
    					{
    						break;
    					}

    					relatives.unshift("..");

    					if (refSeg != null)
    					{
    						relatives.push(refSeg);
    					}
    				}
    			}
    		}
    		else
    		{
    			for (j in 0...refPath.length)
    			{
    				var thisSeg:String = thisPath[j];
    				var refSeg:String = refPath[j];

    				if (thisSeg == refSeg)
    				{
    					if (thisPath.length == 1)
    					{
    						if (useDotDot)
    						{
    							relatives.push("..");
    						}
    						else
    						{
    							break;
    						}
    					}
    					continue;
    				}

    				if (j == 0)
    				{
    					break;
    				}

    				relatives.push(refSeg);
    			}
    		}

    		var relativePath:String = "";

    		for (k in 0...relatives.length)
    		{
    			relativePath += relatives[k] + (k != relatives.length - 1 || refPath.length == 1 ? separator : "");
    		}

    		return relativePath == "" && ref.__path != __path ? null : relativePath;
    	}
    public static function getRootDirectories():Array<File>
    	{
    		var rootDirs:Array<File> = [];
    		for (letter in __driveLetters)
    		{
    			if (FileSystem.exists(letter))
    			{
    				rootDirs.push(new File(letter));
    			}
    		}
    		return rootDirs;
    	}
    public function get_applicationDirectory():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_applicationDirectory");
    }
    public function get_applicationStorageDirectory():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_applicationStorageDirectory");
    }
    public function get_creationDate():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_creationDate");
    }
    public function get_desktopDirectory():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_desktopDirectory");
    }
    public function get_documentsDirectory():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_documentsDirectory");
    }
    public function get_exists():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_exists");
    }
    public function get_isDirectory():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_isDirectory");
    }
    public function get_isHidden():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_isHidden");
    }
    public function get_lineEnding():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_lineEnding");
    }
    public function get_modificationDate():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_modificationDate");
    }
    public function get_name():Dynamic {
        return name;
    }
    public function get_nativePath():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_nativePath");
    }
    public function get_parent():Dynamic {
        return parent;
    }
    public function get_separator():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_separator");
    }
    public function get_size():Dynamic {
        return size;
    }
    public function get_type():Dynamic {
        return type;
    }
    public function get_userDirectory():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.get_userDirectory");
    }
    public function moveTo(newLocation:FileReference, overwrite:Bool = false):Void
    	{
    		if (!overwrite && FileSystem.exists(newLocation.__path))
    		{
    			throw new Error("Overwrite is set to false");
    		}
    		copyTo(newLocation, overwrite);
    		if (isDirectory)
    		{
    			deleteDirectory(true);
    		}
    		else
    		{
    			deleteFile();
    		}
    	}
    public function moveToAsync(newLocation:FileReference, overwrite:Bool = false):Void
    	{
    		__fileWorker = new BackgroundWorker();
    		__fileWorker.onError.add(function(e:Dynamic):Void
    		{
    			__fileWorker = null;
    			throw e;
    		});
    		__fileWorker.onComplete.add(function(event:Event):Void
    		{
    			__fileWorker = null;
    			dispatchEvent(event);
    		});
    		__fileWorker.doWork.add(function(m:Dynamic)
    		{
    			try
    			{
    				moveTo(newLocation, overwrite);
    			}
    			catch (e:Dynamic)
    			{
    				var ioErrorEvent = __createIoErrorEvent(e);
    				if (ioErrorEvent != null)
    				{
    					__fileWorker.sendComplete(ioErrorEvent);
    				}
    				else
    				{
    					__fileWorker.sendError(e);
    				}
    				return;
    			}
    			// don't dispatch events directly from doWork because the listeners
    			// will be called in the wrong thread
    			__fileWorker.sendComplete(new Event(Event.COMPLETE));
    		});

    		__fileWorker.run();
    	}
    public function new(path:String = null)
    	{
    		super();

    		if (path == null)
    		{
    			return;
    		}

    		nativePath = path;

    		if (name.length == 0)
    		{
    			var dirs:Array<String> = Path.directory(__path).split(separator);
    			name = dirs[dirs.length - 1];
    		}
    	}
    public function openWithDefaultApplication():Void
    	{
    		System.openFile(__path);
    	}
    public function resolvePath(path:String):File
    	{
    		var directoryPath:String = Path.removeTrailingSlashes(__path);
    		return new File('$directoryPath$separator$path');
    	}
    public function set_nativePath():Dynamic {
        throw new haxe.Exception("TODO openfl.filesystem.File.set_nativePath");
    }
}
