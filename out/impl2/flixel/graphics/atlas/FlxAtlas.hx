package flixel.graphics.atlas;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class FlxAtlas {
    // ---- 字段（成员表实证，49 个）----
    public var bitmapData:Dynamic;
    public var persist:Dynamic;
    public var width:Dynamic;
    public var height:Dynamic;
    public var minWidth:Dynamic;
    public var minHeight:Dynamic;
    public var maxWidth:Dynamic;
    public var maxHeight:Dynamic;
    public var powerOfTwo:Dynamic;
    public var initRoot:Dynamic;
    public var addNode:Dynamic;
    public var wrapRoot:Dynamic;
    public var tryInsert:Dynamic;
    public var needToDivideHorizontally:Dynamic;
    public var divideNode:Dynamic;
    public var insertFirstNodeInRoot:Dynamic;
    public var expand:Dynamic;
    public var expandRoot:Dynamic;
    public var expandBitmapData:Dynamic;
    public var getNextPowerOfTwo:Dynamic;
    public var addNodeWithSpacesAndBorders:Dynamic;
    public var getAtlasFrames:Dynamic;
    public var addNodeToAtlasFrames:Dynamic;
    public var hasNodeWithName:Dynamic;
    public var getNode:Dynamic;
    public var addNodes:Dynamic;
    public var addFromAtlasObjects:Dynamic;
    public var bitmapSorter:Dynamic;
    public var createQueue:Dynamic;
    public var addToQueue:Dynamic;
    public var generateFromQueue:Dynamic;
    public var onClear:Dynamic;
    public var destroy:Dynamic;
    public var clear:Dynamic;
    public var getLibGdxData:Dynamic;
    public var deleteSubtree:Dynamic;
    public var findNodeToInsert:Dynamic;
    public var set_bitmapData:Dynamic;
    public var get_graphic:Dynamic;
    public var set_persist:Dynamic;
    public var set_minWidth:Dynamic;
    public var set_minHeight:Dynamic;
    public var get_width:Dynamic;
    public var set_width:Dynamic;
    public var get_height:Dynamic;
    public var set_height:Dynamic;
    public var set_maxWidth:Dynamic;
    public var set_maxHeight:Dynamic;
    public var set_powerOfTwo:Dynamic;

    function addFromAtlasObjects(objects:Array<TempAtlasObj>):Void
    	{
    		objects.sort(bitmapSorter);
    		var numBitmaps:Int = objects.length;

    		for (i in 0...numBitmaps)
    			addNode(objects[i].bmd, objects[i].keyStr);

    		_tempStorage = null;
    	}
    public function addNode(Graphic:FlxGraphicAsset, ?Key:String):FlxNode
    	{
    		var key:String = FlxAssets.resolveKey(Graphic, Key);

    		if (key == null)
    		{
    			#if FLX_DEBUG
    			throw "addNode can't find the key for specified BitmapData. Please provide not null value as a Key argument.";
    			#end
    			return null;
    		}

    		if (hasNodeWithName(key))
    			return nodes.get(key);

    		var data:BitmapData = FlxAssets.resolveBitmapData(Graphic);

    		if (data == null)
    		{
    			#if FLX_DEBUG
    			throw "addNode can't find BitmapData with specified key: " + Graphic + ". Please provide valid value.";
    			#end
    			return null;
    		}

    		// check if we can add nodes right into root
    		if (root.left == null)
    			return insertFirstNodeInRoot(data, key);

    		if (root.right == null)
    			return expand(data, key);

    		// try to find enough empty space in atlas
    		var inserted:FlxNode = tryInsert(data, key);
    		if (inserted != null)
    			return inserted;

    		// if there is no empty space we need to wrap existing nodes and add new one on the right...
    		wrapRoot();
    		return expand(data, key);
    	}
    function addNodeToAtlasFrames(node:FlxNode):Void
    	{
    		if (_graphic == null || _graphic.atlasFrames == null || node == null)
    			return;

    		var atlasFrames:FlxAtlasFrames = _graphic.atlasFrames;

    		if (node.filled && !atlasFrames.exists(node.key))
    		{
    			var frame:FlxRect = FlxRect.get(node.x, node.y, node.width - border, node.height - border);
    			var sourceSize:FlxPoint = node.rotated ? FlxPoint.get(node.height - border,
    				node.width - border) : FlxPoint.get(node.width - border, node.height - border);
    			var offset = FlxPoint.get(0, 0);
    			var angle:FlxFrameAngle = node.rotated ? FlxFrameAngle.ANGLE_NEG_90 : FlxFrameAngle.ANGLE_0;
    			atlasFrames.addAtlasFrame(frame, sourceSize, offset, node.key, angle);
    		}
    	}
    public function addNodeWithSpacesAndBorders(Graphic:FlxGraphicAsset, ?Key:String, tileSize:FlxPoint, tileSpacing:FlxPoint, ?tileBorder:FlxPoint,
    			?region:FlxRect):FlxTileFrames
    	{
    		var key:String = FlxAssets.resolveKey(Graphic, Key);

    		if (key == null)
    		{
    			#if FLX_DEBUG
    			throw "addNodeWithSpacings can't find the key for specified BitmapData." + " Please provide not null value as a Key argument.";
    			#end
    			return null;
    		}

    		key = FlxG.bitmap.getKeyWithSpacesAndBorders(key, tileSize, tileSpacing, tileBorder, region);

    		if (hasNodeWithName(key))
    			return nodes.get(key).getTileFrames(tileSize, tileSpacing, tileBorder);

    		var data:BitmapData = FlxAssets.resolveBitmapData(Graphic);

    		if (data == null)
    		{
    			#if FLX_DEBUG
    			throw "addNodeWithSpacings can't find BitmapData with specified key: " + Graphic + ". Please provide valid value.";
    			#end
    			return null;
    		}

    		var nodeData = FlxBitmapDataUtil.addSpacesAndBorders(data, tileSize, tileSpacing, tileBorder, region);
    		var node:FlxNode = addNode(nodeData, key);

    		if (node == null)
    		{
    			#if FLX_DEBUG
    			throw "addNodeWithSpacings can't insert provided image: " + Graphic + ") in atlas. It's probably too big.";
    			#end
    			return null;
    		}

    		if (tileBorder != null)
    			tileSize.add(2 * tileBorder.x, 2 * tileBorder.y);

    		return node.getTileFrames(tileSize, tileSpacing, tileBorder);
    	}
    public function addNodes(bitmaps:Array<BitmapData>, keys:Array<String>):FlxAtlas
    	{
    		var numKeys:Int = keys.length;
    		var numBitmaps:Int = bitmaps.length;

    		if (numBitmaps != numKeys)
    		{
    			#if FLX_DEBUG
    			throw "The number of bitmaps (" + numBitmaps + ") should be equal to number of keys (" + numKeys + ")";
    			#end
    			return null;
    		}

    		_tempStorage = new Array<TempAtlasObj>();
    		for (i in 0...numBitmaps)
    		{
    			_tempStorage.push({bmd: bitmaps[i], keyStr: keys[i]});
    		}

    		addFromAtlasObjects(_tempStorage);
    		return this;
    	}
    public function addToQueue(data:BitmapData, key:String):FlxAtlas
    	{
    		if (_tempStorage == null)
    			_tempStorage = new Array<TempAtlasObj>();

    		_tempStorage.push({bmd: data, keyStr: key});
    		return this;
    	}
    function bitmapSorter(obj1:TempAtlasObj, obj2:TempAtlasObj):Int
    	{
    		if (allowRotation)
    		{
    			var area1:Int = obj1.bmd.width * obj1.bmd.height;
    			var area2:Int = obj2.bmd.width * obj2.bmd.height;
    			return area2 - area1;
    		}

    		if (obj2.bmd.width == obj1.bmd.width)
    			return obj2.bmd.height - obj1.bmd.height;

    		return obj2.bmd.width - obj1.bmd.width;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.graphics.atlas.FlxAtlas.boot");
    }
    public function clear():Void
    	{
    		deleteSubtree(root);
    		initRoot();
    		FlxG.bitmap.removeByKey(name);
    		bitmapData = null;
    		nodes = new Map<String, FlxNode>();
    		_graphic = null;
    	}
    public function createQueue():FlxAtlas
    	{
    		_tempStorage = new Array<TempAtlasObj>();
    		return this;
    	}
    function deleteSubtree(node:FlxNode):Void
    	{
    		if (node != null)
    		{
    			if (node.left != null)
    				deleteSubtree(node.left);
    			if (node.right != null)
    				deleteSubtree(node.right);
    			node.destroy();
    		}
    	}
    public function destroy():Void
    	{
    		_tempStorage = null;
    		deleteSubtree(root);
    		root = null;
    		FlxG.bitmap.removeByKey(name);
    		bitmapData = null;
    		nodes = null;
    		_graphic = null;

    		FlxG.signals.preStateCreate.remove(onClear);
    	}
    function divideNode(nodeToDivide:FlxNode, insertWidth:Int, insertHeight:Int, divideHorizontally:Bool, ?firstGrandChildData:BitmapData,
    			?firstGrandChildKey:String, firstGrandChildRotated:Bool = false):FlxNode
    	{
    		if (nodeToDivide != null)
    		{
    			var firstChild:FlxNode = null;
    			var secondChild:FlxNode = null;
    			var firstGrandChild:FlxNode = null;
    			var secondGrandChild:FlxNode = null;
    			var firstGrandChildFilled:Bool = (firstGrandChildKey != null);

    			if (divideHorizontally) // divide horizontally
    			{
    				firstChild = new FlxNode(FlxRect.get(nodeToDivide.x, nodeToDivide.y, insertWidth, nodeToDivide.height), this);

    				if (nodeToDivide.width - insertWidth > 0)
    				{
    					secondChild = new FlxNode(FlxRect.get(nodeToDivide.x + insertWidth, nodeToDivide.y, nodeToDivide.width - insertWidth,
    						nodeToDivide.height), this);
    				}

    				firstGrandChild = new FlxNode(FlxRect.get(firstChild.x, firstChild.y, insertWidth, insertHeight), this, firstGrandChildFilled,
    					firstGrandChildKey, firstGrandChildRotated);

    				if (firstChild.height - insertHeight > 0)
    				{
    					secondGrandChild = new FlxNode(FlxRect.get(firstChild.x, firstChild.y + insertHeight, insertWidth, firstChild.height - insertHeight),
    						this);
    				}
    			}
    			else // divide vertically
    			{
    				firstChild = new FlxNode(FlxRect.get(nodeToDivide.x, nodeToDivide.y, nodeToDivide.width, insertHeight), this);

    				if (nodeToDivide.height - insertHeight > 0)
    				{
    					secondChild = new FlxNode(FlxRect.get(nodeToDivide.x, nodeToDivide.y + insertHeight, nodeToDivide.width,
    						nodeToDivide.height - insertHeight), this);
    				}

    				firstGrandChild = new FlxNode(FlxRect.get(firstChild.x, firstChild.y, insertWidth, insertHeight), this, firstGrandChildFilled,
    					firstGrandChildKey, firstGrandChildRotated);

    				if (firstChild.width - insertWidth > 0)
    				{
    					secondGrandChild = new FlxNode(FlxRect.get(firstChild.x + insertWidth, firstChild.y, firstChild.width - insertWidth, insertHeight), this);
    				}
    			}

    			firstChild.left = firstGrandChild;
    			firstChild.right = secondGrandChild;

    			nodeToDivide.left = firstChild;
    			nodeToDivide.right = secondChild;

    			// bake data in atlas
    			if (firstGrandChildKey != null && firstGrandChildData != null)
    			{
    				expandBitmapData();

    				if (firstGrandChildRotated)
    				{
    					matrix.identity();
    					matrix.rotate(Math.PI / 2);
    					matrix.translate(firstGrandChildData.height + firstGrandChild.x, firstGrandChild.y);
    					bitmapData.draw(firstGrandChildData, matrix);
    				}
    				else
    				{
    					point.setTo(firstGrandChild.x, firstGrandChild.y);
    					bitmapData.copyPixels(firstGrandChildData, firstGrandChildData.rect, point);
    				}

    				addNodeToAtlasFrames(firstGrandChild);
    				nodes.set(firstGrandChildKey, firstGrandChild);
    			}

    			return firstGrandChild;
    		}

    		return null;
    	}
    function expand(data:BitmapData, key:String):FlxNode
    	{
    		if (root.right == null)
    		{
    			var insertWidth:Int = data.width + border;
    			var insertHeight:Int = data.height + border;

    			// helpers for making decision on how to insert new node
    			var addRightWidth:Int = root.width + insertWidth;
    			var addRightHeight:Int = Std.int(Math.max(root.height, insertHeight));

    			var addBottomWidth:Int = Std.int(Math.max(root.width, insertWidth));
    			var addBottomHeight:Int = root.height + insertHeight;

    			var addRightWidthRotate:Int = addRightWidth;
    			var addRightHeightRotate:Int = addRightHeight;

    			var addBottomWidthRotate:Int = addBottomWidth;
    			var addBottomHeightRotate:Int = addBottomHeight;

    			if (allowRotation)
    			{
    				addRightWidthRotate = root.width + insertHeight;
    				addRightHeightRotate = Std.int(Math.max(root.height, insertWidth));

    				addBottomWidthRotate = Std.int(Math.max(root.width, insertHeight));
    				addBottomHeightRotate = root.height + insertWidth;
    			}

    			if (powerOfTwo)
    			{
    				addRightWidthRotate = addRightWidth = getNextPowerOfTwo(addRightWidth);
    				addRightHeightRotate = addRightHeight = getNextPowerOfTwo(addRightHeight);
    				addBottomWidthRotate = addBottomWidth = getNextPowerOfTwo(addBottomWidth);
    				addBottomHeightRotate = addBottomHeight = getNextPowerOfTwo(addBottomHeight);

    				if (allowRotation)
    				{
    					addRightWidthRotate = getNextPowerOfTwo(addRightWidthRotate);
    					addRightHeightRotate = getNextPowerOfTwo(addRightHeightRotate);
    					addBottomWidthRotate = getNextPowerOfTwo(addBottomWidthRotate);
    					addBottomHeightRotate = getNextPowerOfTwo(addBottomHeightRotate);
    				}
    			}

    			// checks for the max size
    			var canExpandRight:Bool = true;
    			var canExpandBottom:Bool = true;

    			var canExpandRightRotate:Bool = allowRotation;
    			var canExpandBottomRotate:Bool = allowRotation;

    			if ((maxWidth > 0 && addRightWidth > maxWidth) || (maxHeight > 0 && addRightHeight > maxHeight))
    				canExpandRight = false;

    			if ((maxWidth > 0 && addBottomWidth > maxWidth) || (maxHeight > 0 && addBottomHeight > maxHeight))
    				canExpandBottom = false;

    			if ((maxWidth > 0 && addRightWidthRotate > maxWidth) || (maxHeight > 0 && addRightHeightRotate > maxHeight))
    				canExpandRightRotate = false;

    			if ((maxWidth > 0 && addBottomWidthRotate > maxWidth) || (maxHeight > 0 && addBottomHeightRotate > maxHeight))
    				canExpandBottomRotate = false;

    			if (!canExpandRight && !canExpandBottom && !canExpandRightRotate && !canExpandBottomRotate)
    			{
    				#if FLX_DEBUG
    				throw "Can't insert node " + key + " with the size of (" + data.width + "; " + data.height + ") in atlas " + name
    					+ " with the max size of (" + maxWidth + "; " + maxHeight + ") and powerOfTwo: " + powerOfTwo;
    				#end
    				return null; // can't expand in any direction
    			}

    			// calculate area of result atlas for various cases
    			// the case with less area will be chosen
    			var addRightArea:Int = addRightWidth * addRightHeight;
    			var addBottomArea:Int = addBottomWidth * addBottomHeight;

    			var addRightAreaRotate:Int = addRightWidthRotate * addRightHeightRotate;
    			var addBottomAreaRotate:Int = addBottomWidthRotate * addBottomHeightRotate;

    			var rotateRight:Bool = false;
    			var rotateBottom:Bool = false;
    			var rotateNode:Bool = false;

    			if ((canExpandRight && canExpandRightRotate && addRightArea > addRightAreaRotate) || (!canExpandRight && canExpandRightRotate))
    			{
    				addRightArea = addBottomAreaRotate;
    				addRightWidth = addRightWidthRotate;
    				addRightHeight = addRightHeightRotate;
    				canExpandRight = true;
    				rotateRight = true;
    			}

    			if ((canExpandBottom && canExpandBottomRotate && addBottomArea > addBottomAreaRotate)
    				|| (!canExpandBottom && canExpandBottomRotate))
    			{
    				addBottomArea = addBottomAreaRotate;
    				addBottomWidth = addBottomWidthRotate;
    				addBottomHeight = addBottomHeightRotate;
    				canExpandBottom = true;
    				rotateBottom = true;
    			}

    			if (!canExpandRight && canExpandBottom)
    			{
    				addRightArea = addBottomArea + 1; // can't expand to the right
    				rotateNode = rotateRight;
    			}
    			else if (canExpandRight && !canExpandBottom)
    			{
    				addBottomArea = addRightArea + 1; // can't expand to the bottom
    				rotateNode = rotateBottom;
    			}

    			var dataNode:FlxNode = null;
    			var temp:FlxNode = root;
    			var insertNodeWidth:Int = insertWidth;
    			var insertNodeHeight:Int = insertHeight;

    			// decide how to insert new node
    			if (addBottomArea >= addRightArea) // add node to the right
    			{
    				if (rotateRight)
    				{
    					insertNodeWidth = insertHeight;
    					insertNodeHeight = insertWidth;
    				}

    				expandRoot(temp.width + insertNodeWidth, Math.max(temp.height, insertNodeHeight), true);
    				dataNode = divideNode(root.right, insertNodeWidth, insertNodeHeight, true, data, key, rotateRight);
    				expandRoot(addRightWidth, addRightHeight, false, true);
    			}
    			else // add node at the bottom
    			{
    				if (rotateBottom)
    				{
    					insertNodeWidth = insertHeight;
    					insertNodeHeight = insertWidth;
    				}

    				expandRoot(Math.max(temp.width, insertNodeWidth), temp.height + insertNodeHeight, false);
    				dataNode = divideNode(root.right, insertNodeWidth, insertNodeHeight, true, data, key, rotateBottom);
    				expandRoot(addBottomWidth, addBottomHeight, false, true);
    			}

    			return dataNode;
    		}

    		return null;
    	}
    function expandBitmapData():Void
    	{
    		if (bitmapData != null && bitmapData.width == root.width && bitmapData.height == root.height)
    		{
    			return;
    		}

    		var newBitmapData:BitmapData = new BitmapData(root.width, root.height, true, FlxColor.TRANSPARENT);
    		if (bitmapData != null)
    		{
    			point.setTo(0, 0);
    			newBitmapData.copyPixels(bitmapData, bitmapData.rect, point);
    		}

    		bitmapData = FlxDestroyUtil.dispose(bitmapData);
    		bitmapData = newBitmapData;
    	}
    function expandRoot(newWidth:Float, newHeight:Float, divideHorizontally:Bool, decideHowToDivide:Bool = false):Void
    	{
    		if (newWidth > root.width || newHeight > root.height)
    		{
    			var temp:FlxNode = root;
    			root = new FlxNode(FlxRect.get(0, 0, newWidth, newHeight), this);

    			divideHorizontally = decideHowToDivide ? needToDivideHorizontally(root, temp.width, temp.height) : divideHorizontally;

    			divideNode(root, temp.width, temp.height, divideHorizontally);
    			root.left.left = temp;
    		}
    	}
    function findNodeToInsert(insertWidth:Int, insertHeight:Int):FlxNode
    	{
    		// Node stack
    		var stack:Array<FlxNode> = new Array<FlxNode>();
    		// Current node
    		var current:FlxNode = root;

    		var emptyNodes:Array<FlxNode> = new Array<FlxNode>();

    		var canPlaceRight:Bool = false;
    		var canPlaceLeft:Bool = false;

    		var looping:Bool = true;

    		var result:FlxNode = null;
    		var minArea:Int = maxWidth * maxHeight + 1;
    		var nodeArea:Int;

    		// Main loop
    		while (looping)
    		{
    			// Look into current node
    			if (current.isEmpty && current.canPlace(insertWidth, insertHeight))
    			{
    				nodeArea = current.width * current.height;

    				if (nodeArea < minArea)
    				{
    					minArea = nodeArea;
    					result = current;
    				}
    			}
    			// Move to next node
    			canPlaceRight = (current.right != null && current.right.canPlace(insertWidth, insertHeight));
    			canPlaceLeft = (current.left != null && current.left.canPlace(insertWidth, insertHeight));
    			if (canPlaceRight && canPlaceLeft)
    			{
    				stack.push(current.right);
    				current = current.left;
    			}
    			else if (canPlaceLeft)
    			{
    				current = current.left;
    			}
    			else if (canPlaceRight)
    			{
    				current = current.right;
    			}
    			else
    			{
    				if (stack.length > 0)
    				{
    					// Trying to get next node from the stack
    					current = stack.pop();
    				}
    				else
    				{
    					// Stack is empty. End of loop
    					looping = false;
    				}
    			}
    		}

    		return result;
    	}
    public function generateFromQueue():FlxAtlas
    	{
    		if (_tempStorage != null)
    			addFromAtlasObjects(_tempStorage);

    		return this;
    	}
    public function getAtlasFrames():FlxAtlasFrames
    	{
    		var graph:FlxGraphic = this.graphic;

    		var atlasFrames:FlxAtlasFrames = graph.atlasFrames;
    		if (graph.atlasFrames == null)
    		{
    			atlasFrames = new FlxAtlasFrames(graph);
    		}

    		for (node in nodes)
    			addNodeToAtlasFrames(node);

    		return atlasFrames;
    	}
    public function getLibGdxData():String
    	{
    		var data:String = "\n";
    		data += name + "\n";
    		data += "format: RGBA8888\n";
    		data += "filter: Linear,Linear\n";
    		data += "repeat: none\n";

    		for (node in nodes)
    		{
    			data += node.key + "\n";
    			data += "  rotate: " + node.rotated + "\n";
    			data += "  xy: " + node.x + ", " + node.y + "\n";

    			if (allowRotation)
    			{
    				data += "size: " + node.height + ", " + node.width + "\n";
    				data += "orig: " + node.height + ", " + node.width + "\n";
    			}
    			else
    			{
    				data += "size: " + node.width + ", " + node.height + "\n";
    				data += "orig: " + node.width + ", " + node.height + "\n";
    			}

    			data += "  offset: 0, 0\n";
    			data += "  index: -1\n";
    		}

    		return data;
    	}
    function getNextPowerOfTwo(number:Float):Int
    	{
    		var n:Int = Std.int(number);
    		if (n > 0 && (n & (n - 1)) == 0) // see: http://goo.gl/D9kPj
    			return n;

    		var result:Int = 1;
    		while (result < n)
    			result <<= 1;
    		return result;
    	}
    public function getNode(key:String):FlxNode
    	{
    		return nodes.get(key);
    	}
    function get_graphic():FlxGraphic
    	{
    		if (_graphic != null)
    			return _graphic;

    		_graphic = FlxG.bitmap.add(bitmapData, false, name);
    		_graphic.persist = persist;

    		return _graphic;
    	}
    function get_height():Int
    	{
    		if (root != null)
    			return root.height;
    		return 0;
    	}
    function get_width():Int
    	{
    		if (root != null)
    			return root.width;

    		return 0;
    	}
    public function hasNodeWithName(nodeName:String):Bool
    	{
    		return nodes.exists(nodeName);
    	}
    function initRoot():Void
    	{
    		var rootWidth:Int = minWidth;
    		var rootHeight:Int = minHeight;

    		if (powerOfTwo)
    		{
    			rootWidth = getNextPowerOfTwo(rootWidth);
    			rootHeight = getNextPowerOfTwo(rootHeight);
    		}

    		root = new FlxNode(FlxRect.get(0, 0, rootWidth, rootHeight), this);
    	}
    function insertFirstNodeInRoot(data:BitmapData, key:String):FlxNode
    	{
    		if (root.left == null)
    		{
    			var insertWidth:Int = data.width + border;
    			var insertHeight:Int = data.height + border;

    			var rootWidth:Int = insertWidth;
    			var rootHeight:Int = insertHeight;

    			if (powerOfTwo)
    			{
    				rootWidth = getNextPowerOfTwo(rootWidth);
    				rootHeight = getNextPowerOfTwo(rootHeight);
    			}

    			rootWidth = (minWidth > rootWidth) ? minWidth : rootWidth;
    			rootHeight = (minHeight > rootHeight) ? minHeight : rootHeight;

    			if (powerOfTwo)
    			{
    				rootWidth = getNextPowerOfTwo(rootWidth);
    				rootHeight = getNextPowerOfTwo(rootHeight);
    			}

    			if ((maxWidth > 0 && rootWidth > maxWidth) || (maxHeight > 0 && rootHeight > maxHeight))
    			{
    				#if FLX_DEBUG
    				throw "Can't insert node " + key + " with the size of (" + data.width + "; " + data.height + ") in atlas " + name
    					+ " with the max size of (" + maxWidth + "; " + maxHeight + ") and powerOfTwo: " + powerOfTwo;
    				#end
    				return null;
    			}

    			root.width = rootWidth;
    			root.height = rootHeight;

    			var horizontally:Bool = needToDivideHorizontally(root, insertWidth, insertHeight);
    			return divideNode(root, insertWidth, insertHeight, horizontally, data, key);
    		}

    		return null;
    	}
    function needToDivideHorizontally(nodeToDivide:FlxNode, insertWidth:Int, insertHeight:Int):Bool
    	{
    		var dw:Int = nodeToDivide.width - insertWidth;
    		var dh:Int = nodeToDivide.height - insertHeight;

    		return dw > dh; // divide horizontally if true, vertically if false
    	}
    public function new(name:String, powerOfTwo:Bool = false, border:Int = 1, rotate:Bool = false, ?minSize:FlxPoint, ?maxSize:FlxPoint)
    	{
    		nodes = new Map<String, FlxNode>();
    		this.name = name;
    		this.powerOfTwo = powerOfTwo;
    		this.border = border;

    		minSize = (minSize != null) ? minSize : defaultMinSize;
    		maxSize = (maxSize != null) ? maxSize : defaultMaxSize;

    		this.minWidth = Std.int(minSize.x);
    		this.minHeight = Std.int(minSize.y);
    		this.maxWidth = (maxSize.x > minSize.x) ? Std.int(maxSize.x) : minWidth;
    		this.maxHeight = (maxSize.y > minSize.y) ? Std.int(maxSize.y) : minHeight;
    		this.allowRotation = rotate;

    		initRoot();

    		FlxG.signals.preStateCreate.add(onClear);
    	}
    function onClear(_):Void
    	{
    		if (!persist && _graphic != null && _graphic.useCount <= 0)
    			destroy();
    	}
    function set_bitmapData(value:BitmapData):BitmapData
    	{
    		// update graphic bitmapData
    		if (value != null && _graphic != null)
    			_graphic.bitmap = value;

    		return bitmapData = value;
    	}
    function set_height(value:Int):Int
    	{
    		if (value > get_height())
    		{
    			if (powerOfTwo)
    				value = getNextPowerOfTwo(value);

    			if (value <= maxHeight)
    			{
    				if (root != null && root.height < value)
    				{
    					expandRoot(root.width, value, needToDivideHorizontally(root, root.width, root.height));
    				}
    			}
    		}

    		return value;
    	}
    function set_maxHeight(value:Int):Int
    	{
    		if (value >= minHeight && (root == null || value >= height))
    			maxHeight = value;

    		return maxHeight;
    	}
    function set_maxWidth(value:Int):Int
    	{
    		if (value >= minWidth && (root == null || value >= width))
    			maxWidth = value;

    		return maxWidth;
    	}
    function set_minHeight(value:Int):Int
    	{
    		if (value <= maxHeight)
    		{
    			minHeight = value;
    			if (value > height)
    				height = value;
    		}

    		return minHeight;
    	}
    function set_minWidth(value:Int):Int
    	{
    		if (value <= maxWidth)
    		{
    			minWidth = value;
    			if (value > width)
    				width = value;
    		}

    		return minWidth;
    	}
    function set_persist(value:Bool):Bool
    	{
    		if (_graphic != null)
    			_graphic.persist = value;

    		return persist = value;
    	}
    function set_powerOfTwo(value:Bool):Bool
    	{
    		if (value != powerOfTwo && value && root != null)
    		{
    			var nextWidth:Int = getNextPowerOfTwo(root.width);
    			var nextHeight:Int = getNextPowerOfTwo(root.height);

    			if (nextWidth != root.width || nextHeight != root.height) // need to resize atlas
    			{
    				if ((maxWidth > 0 && nextWidth > maxWidth) || (maxHeight > 0 && nextHeight > maxHeight))
    				{
    					#if FLX_DEBUG
    					throw "Can't set powerOfTwo property to true," + " since it requires to increase atlas size which is bigger that max size";
    					#end
    					return false;
    				}

    				var temp:FlxNode = root;
    				root = new FlxNode(FlxRect.get(0, 0, nextWidth, nextHeight), this);

    				if (temp.left != null) // this means that atlas isn't empty and we need to resize it's BitmapData
    				{
    					divideNode(root, temp.width, temp.height, needToDivideHorizontally(root, temp.width, temp.height));
    					root.left.left = temp;
    				}
    			}
    		}

    		return powerOfTwo = value;
    	}
    function set_width(value:Int):Int
    	{
    		if (value > get_width())
    		{
    			if (powerOfTwo)
    				value = getNextPowerOfTwo(value);

    			if (value <= maxWidth)
    			{
    				if (root != null && root.width < value)
    				{
    					expandRoot(value, root.height, needToDivideHorizontally(root, root.width, root.height));
    				}
    			}
    		}

    		return value;
    	}
    function tryInsert(data:BitmapData, key:String):FlxNode
    	{
    		var insertWidth:Int = data.width + border;
    		var insertHeight:Int = data.height + border;

    		var rotateNode:Bool = false;
    		var nodeToInsert:FlxNode = findNodeToInsert(insertWidth, insertHeight);

    		if (allowRotation)
    		{
    			var nodeToInsertWithRotation = findNodeToInsert(insertHeight, insertWidth);

    			if (nodeToInsertWithRotation != null)
    			{
    				var nodeWithRotationArea:Int = nodeToInsertWithRotation.width * nodeToInsertWithRotation.height;

    				if (nodeToInsert == null || (nodeToInsert != null && nodeToInsert.width * nodeToInsert.height > nodeWithRotationArea))
    				{
    					nodeToInsert = nodeToInsertWithRotation;
    					rotateNode = true;
    					var temp:Int = insertWidth;
    					insertWidth = insertHeight;
    					insertHeight = temp;
    				}
    			}
    		}

    		if (nodeToInsert != null)
    		{
    			var horizontally:Bool = needToDivideHorizontally(nodeToInsert, insertWidth, insertHeight);
    			return divideNode(nodeToInsert, insertWidth, insertHeight, horizontally, data, key, rotateNode);
    		}

    		return null;
    	}
    function wrapRoot():Void
    	{
    		var temp:FlxNode = root;
    		root = new FlxNode(FlxRect.get(0, 0, temp.width, temp.height), this);
    		root.left = temp;
    	}
}
