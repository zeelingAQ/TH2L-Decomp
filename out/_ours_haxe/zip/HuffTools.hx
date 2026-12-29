package haxe.zip;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class HuffTools {

    public function make(lengths:Vector<Int>, pos, nlengths, maxbits) {
    		if (nlengths == 1) {
    			return NeedBit(Found(0), Found(0));
    		}
    		if (maxbits > 32)
    			throw "Invalid huffman";
    		var counts = new Vector(maxbits, 0);
    		var tmp = new Vector(maxbits, 0);
    		for (i in 0...nlengths) {
    			var p = lengths[i + pos];
    			if (p >= maxbits)
    				throw "Invalid huffman";
    			counts[p]++;
    		}
    		var code = 0;
    		for (i in 1...maxbits - 1) {
    			code = (code + counts[i]) << 1;
    			tmp[i] = code;
    		}
    		var bits = new haxe.ds.IntMap();
    		for (i in 0...nlengths) {
    			var l = lengths[i + pos];
    			if (l != 0) {
    				var n = tmp[l - 1];
    				tmp[l - 1] = n + 1;
    				bits.set((n << 5) | l, i);
    			}
    		}
    		return treeCompress(NeedBit(treeMake(bits, maxbits, 0, 1), treeMake(bits, maxbits, 1, 1)));
    	}
    public function new():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.HuffTools.new");
    }
    public function treeCompress():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.HuffTools.treeCompress");
    }
    public function treeDepth():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.HuffTools.treeDepth");
    }
    public function treeMake():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.HuffTools.treeMake");
    }
    public function treeWalk():Dynamic {
        throw new haxe.Exception("TODO haxe.zip.HuffTools.treeWalk");
    }
}
