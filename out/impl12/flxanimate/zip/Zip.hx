package flxanimate.zip;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Zip {

    public function new(i)
    	{
    		this.i = i;
    		reader = new Reader(i);
    	}
    public function read():List<Entry>
    	{
    	   return reader.read();
    	}
    public function readEntryHeader():Entry
    	{
    	   return reader.readEntryHeader();
    	}
    function readExtraFields(length)
    	{
    	   @:privateAccess
    	   return reader.readExtraFields(length);
    	}
    public static function readZip(i:haxe.io.Bytes)
    	{
    		var r = new Reader(new BytesInput(i));
    		return r.read();
    	}
    function readZipDate()
    	{
    	   @:privateAccess
    	   return reader.readZipDate();
    	}
    public static function unzip(f:List<Entry>):List<Entry>
    	{
    		for (list in f)
    		{
    			if (list.compressed)
    			{
    				#if !lime
    				var s = haxe.io.Bytes.alloc(list.fileSize);
    				var c = new haxe.zip.Uncompress(-15);
    				var r = c.execute(list.data, 0, s, 0);
    				c.close();
    				if (!r.done || r.read != list.data.length || r.write != list.fileSize)
    					throw "Invalid compressed data for " + list.fileName;
    				list.data = s;
    				#else
    					list.data = Deflate.decompress(list.data);
    				#end
    				list.compressed = false;
    				list.dataSize = list.fileSize;
    			}
    		}
    		return f;
    	}
}
