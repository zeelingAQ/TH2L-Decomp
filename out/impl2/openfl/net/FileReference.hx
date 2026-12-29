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

    public function browse():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.browse");
    }
    public function cancel():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.cancel");
    }
    public function download():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.download");
    }
    public function get_creationDate():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.get_creationDate");
    }
    public function get_extension():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.get_extension");
    }
    public function get_modificationDate():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.get_modificationDate");
    }
    public function get_name():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.get_name");
    }
    public function get_size():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.get_size");
    }
    public function get_type():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.get_type");
    }
    public function load():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.load");
    }
    public function new(value:String)
    	{
    		this.value = value;
    		this.documentation = "`\"" + value + "\"` (auto generated).";
    	}
    public function openFileDialog_onCancel():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.openFileDialog_onCancel");
    }
    public function openFileDialog_onComplete():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.openFileDialog_onComplete");
    }
    public function openFileDialog_onSelect():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.openFileDialog_onSelect");
    }
    public function save():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.save");
    }
    public function saveFileDialog_onCancel():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.saveFileDialog_onCancel");
    }
    public function saveFileDialog_onSave():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.saveFileDialog_onSave");
    }
    public function saveFileDialog_onSelect():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.saveFileDialog_onSelect");
    }
    public function upload():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.upload");
    }
    public function urlLoader_download_onComplete():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_download_onComplete");
    }
    public function urlLoader_onIOError():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_onIOError");
    }
    public function urlLoader_onOpen():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_onOpen");
    }
    public function urlLoader_onProgress():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_onProgress");
    }
    public function urlLoader_upload_onComplete():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_upload_onComplete");
    }
    public function urlLoader_upload_onHttpResponseStatus():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_upload_onHttpResponseStatus");
    }
    public function urlLoader_upload_onHttpStatus():Dynamic {
        throw new haxe.Exception("TODO openfl.net.FileReference.urlLoader_upload_onHttpStatus");
    }
}
