�function onUpdate()

	for i = 0, 5 do
		if luaSpriteExists('dmgind_'..i) then
			if not getDataFromSave('TH2L', 'reducedmove') then
				setProperty('dmgind_'..i..'.x', getProperty('dmgind_'..i..'.x') + getRandomFloat(-1,1))
				setProperty('dmgind_'..i..'.y', getProperty('dmgind_'..i..'.y') + getRandomFloat(-1,1))
				setProperty('dmgind_'..i..'.angle', getProperty('dmgind_'..i..'.angle') + getRandomFloat(-1,1))
			end

			if getProperty('dmgind_'..i..'.alpha') == 0 then
				removeLuaSprite('dmgind_'..i)
			end
		end
	end

	for i = 1, #names do
		if luaSpriteExists('dmgind_'..names[i]) then
			if not getDataFromSave('TH2L', 'reducedmove') then
				setProperty('dmgind_'..names[i]..'.x', getProperty('dmgind_'..names[i]..'.x') + getRandomFloat(-1,1))
				setProperty('dmgind_'..names[i]..'.y', getProperty('dmgind_'..names[i]..'.y') + getRandomFloat(-1,1))
				setProperty('dmgind_'..names[i]..'.angle', getProperty('dmgind_'..names[i]..'.angle') + getRandomFloat(-1,1))
			end

			if getProperty('dmgind_'..names[i]..'.alpha') == 0 then
				removeLuaSprite('dmgind_'..names[i])
			end
		end
	end

end

	for i = 0, 6 do
		if tag == 'dmgind_'..i then
			if getVar('fighterCritic') == 2.5 or getVar('fighter2Critic') == 2.5 then
				callMethod('dmgind_'..i..'.setColorTransform', {1, 0.2, 0.2, 0.2, 60, 0, 0, 0})
			else
				callMethod('dmgind_'..i..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
			end
		end
	end

	for i = 1, #names do
		if tag == 'dmgind_'..names[i] then
			callMethod('dmgind_'..names[i]..'.setColorTransform', {1, 1, 1, 1, 0, 0, 0, 0})
		end
	end