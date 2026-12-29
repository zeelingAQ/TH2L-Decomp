package flixel.system.debug.interaction.tools;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class Transform {

    function activate():Void
    	{
    		if (_brain.selectedItems.length == 0)
    			return;

    		for (member in _brain.selectedItems)
    		{
    			if (member != null && member.scrollFactor != null && member.isOnScreen())
    			{
    				// Allow only a single element to be worked on. Working with multiple
    				// elements at once requires some further thoughts and love.
    				final target:FlxSprite = cast member;
    				state = SELECTED(target);

    				for (marker in markers)
    					marker.reposition(target);

    				break;
    			}
    		}

    		_brain.shouldDrawItemsSelection = false;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO flixel.system.debug.interaction.tools.Transform.boot");
    }
    function deactivate():Void
    	{
    		state = IDLE;
    		_brain.shouldDrawItemsSelection = true;
    	}
    function draw():Void
    	{
    		if (!isActive())
    			return;

    		final target = switch state
    		{
    			case IDLE:
    				return;
    			case SELECTED(target):
    				target;
    			case TRANSFORM(target, _, _, _):
    				target;
    		}

    		final gfx = _brain.getDebugGraphics();
    		if (gfx == null)
    			return;

    		drawSelection(gfx, target.getDefaultCamera());
    		Marker.draw(target.x + target.origin.x, target.y + target.origin.y, false, gfx);

    		// Draw the debug info to the main camera buffer.
    		if (FlxG.renderBlit)
    			FlxG.camera.buffer.draw(FlxSpriteUtil.flashGfxSprite);
    	}
    function drawMarkers(gfx:Graphics):Void
    	{
    		gfx.lineStyle(0.9, FlxColor.MAGENTA, 1.0, false, LineScaleMode.NORMAL, CapsStyle.SQUARE);
    		gfx.beginFill(FlxColor.MAGENTA);
    		for (i in 0..._markers.length)
    			if (i == MARKER_ROTATE)
    				// Rotation marker
    				gfx.drawCircle(_markers[i].x, _markers[i].y, MARKER_SIZE * 0.9);
    			else
    				// Scale marker
    				gfx.drawRect(_markers[i].x - MARKER_SIZE / 2, _markers[i].y - MARKER_SIZE / 2, MARKER_SIZE, MARKER_SIZE);
    		gfx.endFill();
    	}
    function drawTargetAreaOutline(gfx:Graphics):Void
    	{
    		gfx.lineStyle(0.9, FlxColor.MAGENTA, 1.0, false, LineScaleMode.NORMAL, CapsStyle.SQUARE);

    		gfx.moveTo(_markers[0].x, _markers[0].y);
    		for (i in 0..._markers.length)
    			gfx.lineTo(_markers[i].x, _markers[i].y);

    		gfx.lineTo(_markers[0].x, _markers[0].y);
    	}
    function formatFloat(number:Float):String
    	{
    		var value = FlxMath.roundDecimal(cast number, FlxG.debugger.precision);
    		return Std.string(value);
    	}
    function getCursorNameByMarker(marker:Int):String
    	{
    		return switch (marker)
    		{
    			case MARKER_ROTATE: CURSOR_ROTATE;
    			case MARKER_SCALE_X: CURSOR_SCALE_X;
    			case MARKER_SCALE_XY: CURSOR_SCALE_XY;
    			case MARKER_SCALE_Y: CURSOR_SCALE_Y;
    			case _: "";
    		}
    	}
    function handleInteractionsWithMarkersUI():Void
    	{
    		if (_actionHappening)
    			// If any action is already happening, e.g. resizing, then any UI interaction
    			// with a marker other than the active one is not allowed.
    			return;

    		var cursorName = "";

    		for (i in 0..._markers.length)
    		{
    			if (_mouseCursor.distanceTo(_markers[i]) <= MARKER_INTERACTION_DISTANCE)
    			{
    				cursorName = getCursorNameByMarker(i);
    				if (_brain.pointerJustPressed)
    				{
    					startAction(i);
    					break;
    				}
    			}
    		}

    		if (cursorName != "")
    			setCursorInUse(cursorName);
    		else
    			useDefaultCursor();
    	}
    function init(brain:Interaction):Tool
    	{
    		markers.resize(0);
    		markers.push(new Marker(ROTATE, true, true));
    		markers.push(new Marker(SCALE_X, false, true));
    		markers.push(new Marker(SCALE_XY, false, false));
    		markers.push(new Marker(SCALE_Y, true, false));

    		this.init(brain);

    		_name = "Transform";
    		setButton(Icon.transform);
    		setCursor(Icon.transform);

    		brain.registerCustomCursor(ROTATE, Icon.rotate, -5, -5);
    		brain.registerCustomCursor(SCALE_X, Icon.scaleX, -5, -5);
    		brain.registerCustomCursor(SCALE_Y, Icon.scaleY, -5, -5);
    		brain.registerCustomCursor(SCALE_XY, Icon.scaleXY, -5, -5);

    		FlxG.signals.preStateSwitch.add(function()
    		{
    			tooltip.hide();
    			state = IDLE;
    		});

    		return this;
    	}
    public function new (type:TransformType, left:Bool, up:Bool)
    	{
    		this.type = type;
    		this.left = left;
    		this.up = up;
    	}
    function showTooltip(text:String):Void
    	{
    		if (!_tooltip.visible)
    			_tooltip.setVisible(true);

    		_tooltip.x = _target.x - FlxG.camera.scroll.x;
    		_tooltip.y = _target.y - FlxG.camera.scroll.y;
    		_tooltip.setText(text);
    	}
    function startAction(type:TransformType):Void
    	{
    		final target = switch state
    		{
    			case SELECTED(target): target;
    			case found: throw 'Unexpected state: $found';
    		}

    		final action = switch(type)
    		{
    			case ROTATE: SET_ANGLE(target.angle);
    			case SCALE_X: SET_SCALE_X(target.scale.x);
    			case SCALE_Y: SET_SCALE_Y(target.scale.y);
    			case SCALE_XY: SET_SCALE_XY(target.scale.x, target.scale.y);
    		}

    		state = TRANSFORM(target, action, _brain.flixelPointer.x, _brain.flixelPointer.y);

    		final camera = target.getDefaultCamera();
    		this.x = _brain.toDebugX(target.x + target.origin.x, camera);
    		this.y = _brain.toDebugY(target.y + target.origin.y, camera);
    		tooltip.show(x, y);
    	}
    function stopAction():Void
    	{
    		_actionHappening = false;
    		_actionMarker = -1;
    		_tooltip.setVisible(false);
    	}
    function update():Void
    	{
    		if (!isActive())
    			return;

    		switch state
    		{
    			case IDLE:
    			case SELECTED(target):
    				checkMarkers();
    			case TRANSFORM(target, type, mouseStartX, mouseStartY):
    				final mouseStart = FlxPoint.get(mouseStartX, mouseStartY)
    					.subtract(target.x + target.origin.x, target.y + target.origin.y);
    				final mouse = _brain.flixelPointer.copyTo()
    					.subtract(target.x + target.origin.x, target.y + target.origin.y);

    				inline function cos(degrees:Float) return Math.cos(FlxAngle.TO_RAD * degrees);
    				inline function sin(degrees:Float) return Math.sin(FlxAngle.TO_RAD * degrees);
    				inline function int(num:Float) return Std.int(num);
    				function dec(num:Float, dec = 2)
    				{
    					final prefix = (num > 0 ? "" : "-") + (num < 1.0 ? "0" : "");
    					final digits = Std.string(int((num < 0 ? -num : num) * Math.pow(10, dec)));
    					return prefix + digits.substr(0, -dec) + "." + digits.substr(-dec, dec);
    				}

    				switch type
    				{
    					case SET_ANGLE(startValue):
    						target.angle = mouse.degrees - mouseStart.degrees + startValue;

    						tooltip.setText('deg: ${dec(target.angle, 1)}\n rad: ${dec(target.angle * FlxAngle.TO_RAD, 2)}');

    					case SET_SCALE_X(startValue):
    						final oldProjX = mouseStart.length * cos(target.angle - mouseStart.degrees);
    						final projX = mouse.length * cos(target.angle - mouse.degrees);

    						target.scale.x = projX / oldProjX * startValue;

    						tooltip.setText('scale.x: ${dec(target.scale.x)}\n height: ${int(target.scale.x * target.frameWidth)}');

    					case SET_SCALE_Y(startValue):
    						final oldProjY = mouseStart.length * sin(target.angle - mouseStart.degrees);
    						final projY = mouse.length * sin(target.angle - mouse.degrees);
    						target.scale.y = projY / oldProjY * startValue;

    						tooltip.setText('scale.y: ${dec(target.scale.y)}\n height: ${int(target.scale.y * target.frameHeight)}');

    					case SET_SCALE_XY(startValueX, startValueY):
    						final oldLen = mouseStart.length;
    						final oldDeg = mouseStart.degrees;
    						final oldProjX = oldLen * cos(target.angle - oldDeg);
    						final oldProjY = oldLen * sin(target.angle - oldDeg);
    						final len = mouse.length;
    						final deg = mouse.degrees;
    						final projX = len * cos(target.angle - deg);
    						final projY = len * sin(target.angle - deg);

    						target.scale.x = projX / oldProjX * startValueX;
    						target.scale.y = projY / oldProjY * startValueY;
    						final info = 'scale - { x: ${dec(target.scale.x)} | y: ${dec(target.scale.y, 2)} }\n'
    							+ 'size   - { x: ${int(target.scale.x * target.frameWidth)} | y: ${int(target.scale.y * target.frameHeight)} }';
    						tooltip.setText(info);
    				}
    				mouseStart.put();
    				mouse.put();

    				for (marker in markers)
    					marker.reposition(target);

    				if (_brain.pointerJustReleased)
    				{
    					state = SELECTED(target);
    					tooltip.hide();
    				}
    		}
    	}
    function updateAction():Void
    	{
    		if (!_actionHappening || _actionMarker < 0)
    			return;

    		if (_actionMarker == MARKER_ROTATE)
    			updateRotateAction();
    		else
    			updateScaleAction();
    	}
    function updateMarkersPosition():Void
    	{
    		var topLeftX = _targetArea.x - OUTLINE_PADDING;
    		var topLeftY = _targetArea.y - OUTLINE_PADDING;
    		var width = _targetArea.width + OUTLINE_PADDING * 2;
    		var height = _targetArea.height + OUTLINE_PADDING * 2;

    		_markers[MARKER_ROTATE].set(topLeftX, topLeftY);
    		_markers[MARKER_SCALE_X].set(topLeftX + width, topLeftY);
    		_markers[MARKER_SCALE_XY].set(topLeftX + width, topLeftY + height);
    		_markers[MARKER_SCALE_Y].set(topLeftX, topLeftY + height);

    		if (_target.angle != 0)
    			updateMarkersRotation(width, height);
    	}
    function updateMarkersRotation(outlineWidth:Float, outlineHeight:Float):Void
    	{
    		var rotationAngleRad = _target.angle * FlxAngle.TO_RAD;
    		var originX = _markers[0].x + outlineWidth / 2;
    		var originY = _markers[0].y + outlineHeight / 2;
    		var cos = FlxMath.fastCos(rotationAngleRad);
    		var sin = FlxMath.fastSin(rotationAngleRad);

    		for (marker in _markers)
    		{
    			// From: https://stackoverflow.com/a/2259502/29827
    			var rotatedX = (marker.x - originX) * cos - (marker.y - originY) * sin;
    			var rotatedY = (marker.x - originX) * sin + (marker.y - originY) * cos;
    			marker.set(rotatedX + originX, rotatedY + originY);
    		}
    	}
    function updateRotateAction():Void
    	{
    		_target.angle = FlxAngle.angleBetweenPoint(_target, _brain.flixelPointer, true) - _actionTargetStartAngle;
    		showTooltip("deg: " + formatFloat(_target.angle) + "\nrad: " + formatFloat(_target.angle * FlxAngle.TO_RAD));
    	}
    function updateScaleAction():Void
    	{
    		// Decide if the mouse cursor is moving away from or towards the target,
    		// i.e. making the object bigger or smaller.
    		updateScaleActionDirection();

    		var deltaX = _actionScaleDirection.x * Math.abs(_mouseCursor.x - _actionStartPoint.x) / RESIZE_STEP;
    		var deltaY = _actionScaleDirection.y * Math.abs(_mouseCursor.y - _actionStartPoint.y) / RESIZE_STEP;

    		if (_actionMarker == MARKER_SCALE_X || _actionMarker == MARKER_SCALE_XY)
    			_target.scale.x = _actionTargetStartScale.x + deltaX;
    		if (_actionMarker == MARKER_SCALE_XY || _actionMarker == MARKER_SCALE_Y)
    			_target.scale.y = _actionTargetStartScale.y + deltaY;

    		_target.updateHitbox();
    		_target.centerOrigin();

    		showTooltip("w: " + formatFloat(_target.width) + "\nh: " + formatFloat(_target.height));
    	}
    function updateScaleActionDirection():Void
    	{
    		var deltaX = _mouseCursor.x - _actionStartPoint.x;
    		var deltaY = _mouseCursor.y - _actionStartPoint.y;

    		_actionScaleDirection.x = deltaX >= 0 ? 1 : -1;
    		_actionScaleDirection.y = deltaY >= 0 ? 1 : -1;
    	}
    function updateTargetArea():Void
    	{
    		if (_target == null)
    		{
    			_targetArea.setPosition(0, 0);
    			_targetArea.setSize(0, 0);
    		}
    		else
    		{
    			_targetArea.setPosition(_target.x - FlxG.camera.scroll.x, _target.y - FlxG.camera.scroll.y);
    			_targetArea.setSize(_target.width, _target.height);
    		}
    	}
}
