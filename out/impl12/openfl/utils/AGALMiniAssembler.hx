package openfl.utils;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class AGALMiniAssembler {

    public function assemble(mode:String, source:String, version:Int = 1, ignoreLimits:Bool = false):ByteArray
    	{
    		var start = Lib.getTimer();

    		agalcode = new ByteArray();
    		error = "";

    		var isFrag = false;

    		if (mode == FRAGMENT)
    		{
    			isFrag = true;
    		}
    		else if (mode != VERTEX)
    		{
    			error = 'ERROR: mode needs to be "' + FRAGMENT + '" or "' + VERTEX + '" but is "' + mode + '".';
    		}

    		agalcode.endian = Endian.LITTLE_ENDIAN;
    		agalcode.writeByte(0xa0); // tag version
    		agalcode.writeUnsignedInt(version); // AGAL version, big endian, bit pattern will be 0x01000000
    		agalcode.writeByte(0xa1); // tag program id
    		agalcode.writeByte(isFrag ? 1 : 0); // vertex or fragment

    		initregmap(version, ignoreLimits);

    		var lines = StringTools.replace(source, "\r", "\n").split("\n");
    		var nops = 0;
    		var lng = lines.length;

    		var reg1 = ~/<.*>/g;
    		var reg2 = ~/([\w\.\-\+]+)/gi;
    		var reg3 = ~/^\w{3}/ig;
    		var reg4 = ~/vc\[([vofi][acostdip]?[d]?)(\d*)?(\.[xyzw](\+\d{1,3})?)?\](\.[xyzw]{1,4})?|([vofi][acostdip]?[d]?)(\d*)?(\.[xyzw]{1,4})?/gi;
    		var reg5 = ~/\[.*\]/ig;
    		var reg6 = ~/^\b[A-Za-z]{1,3}/ig;
    		var reg7 = ~/\d+/;
    		var reg8 = ~/(\.[xyzw]{1,4})/;
    		var reg9 = ~/[A-Za-z]{1,3}/ig;
    		var reg10 = ~/(\.[xyzw]{1,1})/;
    		var reg11 = ~/\+\d{1,3}/ig;

    		var i = 0;

    		while (i < lng && error == "")
    		{
    			var line = StringTools.trim(lines[i]);

    			// remove comments
    			var startcomment = line.indexOf("//");
    			if (startcomment != -1)
    			{
    				line = line.substr(0, startcomment);
    			}

    			// grab options
    			var optsi = reg1.match(line) ? reg1.matchedPos().pos : -1;
    			var opts:Array<String> = null;

    			if (optsi != -1)
    			{
    				opts = match(line.substr(optsi), reg2);
    				line = line.substr(0, optsi);
    			}

    			// find opcode
    			var opCode:String = null;
    			var opFound:OpCode = null;

    			if (reg3.match(line))
    			{
    				opCode = reg3.matched(0);
    				opFound = OPMAP[opCode];
    			}

    			if (opFound == null)
    			{
    				if (line.length >= 3)
    				{
    					Log.warn("warning: bad line " + i + ": " + lines[i]);
    				}

    				i++;
    				continue;
    			}

    			// if debug is enabled, output the opcodes
    			if (debugEnabled)
    			{
    				Log.info(opFound);
    			}

    			if (opFound == null)
    			{
    				if (line.length >= 3)
    				{
    					Log.warn("warning: bad line " + i + ": " + lines[i]);
    				}

    				i++;
    				continue;
    			}

    			line = line.substr(line.indexOf(opFound.name) + opFound.name.length);

    			if ((opFound.flags & OP_VERSION2 != 0) && version < 2)
    			{
    				error = "error: opcode requires version 2.";
    				break;
    			}

    			if ((opFound.flags & OP_VERT_ONLY != 0) && isFrag)
    			{
    				error = "error: opcode is only allowed in vertex programs.";
    				break;
    			}

    			if ((opFound.flags & OP_FRAG_ONLY != 0) && !isFrag)
    			{
    				error = "error: opcode is only allowed in fragment programs.";
    				break;
    			}

    			if (verbose)
    			{
    				Log.info("emit opcode=" + opFound);
    			}

    			agalcode.writeUnsignedInt(opFound.emitCode);
    			nops++;

    			if (nops > MAX_OPCODES)
    			{
    				error = "error: too many opcodes. maximum is " + MAX_OPCODES + ".";
    				break;
    			}

    			// get operands, use regexp
    			var regs = match(line, reg4);

    			if (regs.length != opFound.numRegister)
    			{
    				error = "error: wrong number of operands. found " + regs.length + " but expected " + opFound.numRegister + ".";
    				break;
    			}

    			var badreg:Bool = false;
    			var pad = 64 + 64 + 32;
    			var regLength = regs.length;

    			for (j in 0...regLength)
    			{
    				var isRelative = false;
    				var relreg = match(regs[j], reg5);

    				if (relreg.length > 0)
    				{
    					regs[j] = StringTools.replace(regs[j], relreg[0], "0");

    					if (verbose)
    					{
    						Log.info("IS REL");
    					}

    					isRelative = true;
    				}

    				var res = match(regs[j], reg6);
    				if (res.length == 0)
    				{
    					error = "error: could not parse operand " + j + " (" + regs[j] + ").";
    					badreg = true;
    					break;
    				}

    				var regFound:Register = REGMAP[res[0]];

    				// if debug is enabled, output the registers
    				if (debugEnabled)
    				{
    					Log.info(regFound);
    				}

    				if (regFound == null)
    				{
    					error = "error: could not find register name for operand " + j + " (" + regs[j] + ").";
    					badreg = true;
    					break;
    				}

    				if (isFrag)
    				{
    					if (regFound.flags & REG_FRAG == 0)
    					{
    						error = "error: register operand " + j + " (" + regs[j] + ") only allowed in vertex programs.";
    						badreg = true;
    						break;
    					}

    					if (isRelative)
    					{
    						error = "error: register operand " + j + " (" + regs[j] + ") relative adressing not allowed in fragment programs.";
    						badreg = true;
    						break;
    					}
    				}
    				else
    				{
    					if (regFound.flags & REG_VERT == 0)
    					{
    						error = "error: register operand " + j + " (" + regs[j] + ") only allowed in fragment programs.";
    						badreg = true;
    						break;
    					}
    				}

    				regs[j] = regs[j].substr(regs[j].indexOf(regFound.name) + regFound.name.length);
    				// Log.info ("REGNUM: " + regs[j]);
    				var idxmatch = isRelative ? match(relreg[0], reg7) : match(regs[j], reg7);
    				var regidx:UInt = 0;

    				if (idxmatch.length > 0)
    				{
    					regidx = Std.parseInt(idxmatch[0]);
    				}

    				if (regFound.range < regidx)
    				{
    					error = "error: register operand " + j + " (" + regs[j] + ") index exceeds limit of " + (regFound.range + 1) + ".";
    					badreg = true;
    					break;
    				}

    				var regmask = 0;
    				var maskmatch = match(regs[j], reg8);
    				var isDest = (j == 0 && (opFound.flags & OP_NO_DEST == 0));
    				var isSampler = (j == 2 && (opFound.flags & OP_SPECIAL_TEX != 0));
    				var reltype = 0;
    				var relsel:UInt = 0;
    				var reloffset = 0;

    				if (isDest && isRelative)
    				{
    					error = "error: relative can not be destination";
    					badreg = true;
    					break;
    				}

    				if (maskmatch.length > 0)
    				{
    					regmask = 0;
    					var cv:UInt = 0;
    					var maskLength = maskmatch[0].length;
    					var k = 1;

    					while (k < maskLength)
    					{
    						cv = maskmatch[0].charCodeAt(k) - "x".code;

    						if (cv > 2)
    						{
    							cv = 3;
    						}

    						if (isDest)
    						{
    							regmask |= 1 << cv;
    						}
    						else
    						{
    							regmask |= cv << ((k - 1) << 1);
    						}

    						k++;
    					}

    					if (!isDest)
    					{
    						while (k <= 4)
    						{
    							regmask |= cv << ((k - 1) << 1); // repeat last
    							k++;
    						}
    					}
    				}
    				else
    				{
    					regmask = isDest ? 0xf : 0xe4; // id swizzle or mask
    				}

    				if (isRelative)
    				{
    					var relname = match(relreg[0], reg9);
    					var regFoundRel:Register = REGMAP[relname[0]];

    					if (regFoundRel == null)
    					{
    						error = "error: bad index register";
    						badreg = true;
    						break;
    					}

    					reltype = regFoundRel.emitCode;
    					var selmatch = match(relreg[0], reg10);

    					if (selmatch.length == 0)
    					{
    						error = "error: bad index register select";
    						badreg = true;
    						break;
    					}

    					relsel = selmatch[0].charCodeAt(1) - "x".code;

    					if (relsel > 2)
    					{
    						relsel = 3;
    					}

    					var relofs = match(relreg[0], reg11);

    					if (relofs.length > 0)
    					{
    						reloffset = Std.parseInt(relofs[0]);
    					}

    					if (reloffset < 0 || reloffset > 255)
    					{
    						error = "error: index offset " + reloffset + " out of bounds. [0..255]";
    						badreg = true;
    						break;
    					}

    					if (verbose)
    					{
    						Log.info("RELATIVE: type=" + reltype + "==" + relname[0] + " sel=" + relsel + "==" + selmatch[0] + " idx=" + regidx + " offset="
    							+ reloffset);
    					}
    				}

    				if (verbose)
    				{
    					Log.info("  emit argcode=" + regFound + "[" + regidx + "][" + regmask + "]");
    				}

    				if (isDest)
    				{
    					agalcode.writeShort(regidx);
    					agalcode.writeByte(regmask);
    					agalcode.writeByte(regFound.emitCode);
    					pad -= 32;
    				}
    				else
    				{
    					if (isSampler)
    					{
    						if (verbose)
    						{
    							Log.info("  emit sampler");
    						}

    						var samplerbits = 5; // type 5
    						var optsLength = opts == null ? 0 : opts.length;
    						var bias = 0.0;

    						for (k in 0...optsLength)
    						{
    							if (verbose)
    							{
    								Log.info("    opt: " + opts[k]);
    							}

    							var optfound:Sampler = SAMPLEMAP[opts[k]];

    							if (optfound == null)
    							{
    								// todo check that it's a number...
    								// Log.info ("Warning, unknown sampler option: " + opts[k]);
    								bias = Std.parseFloat(opts[k]);

    								if (verbose)
    								{
    									Log.info("    bias: " + bias);
    								}
    							}
    							else
    							{
    								if (optfound.flag != SAMPLER_SPECIAL_SHIFT)
    								{
    									samplerbits &= ~(0xf << optfound.flag);
    								}

    								samplerbits |= optfound.mask << optfound.flag;
    							}
    						}

    						agalcode.writeShort(regidx);
    						agalcode.writeByte(Std.int(bias * 8.0));
    						agalcode.writeByte(0);
    						agalcode.writeUnsignedInt(samplerbits);

    						if (verbose)
    						{
    							Log.info("    bits: " + (samplerbits - 5));
    						}

    						pad -= 64;
    					}
    					else
    					{
    						if (j == 0)
    						{
    							agalcode.writeUnsignedInt(0);
    							pad -= 32;
    						}

    						agalcode.writeShort(regidx);
    						agalcode.writeByte(reloffset);
    						agalcode.writeByte(regmask);
    						agalcode.writeByte(regFound.emitCode);
    						agalcode.writeByte(reltype);
    						agalcode.writeShort(isRelative ? (relsel | (1 << 15)) : 0);

    						pad -= 64;
    					}
    				}
    			}

    			// pad unused regs
    			var j = 0;
    			while (j < pad)
    			{
    				agalcode.writeByte(0);
    				j += 8;
    			}

    			if (badreg)
    			{
    				break;
    			}

    			i++;
    		}

    		if (error != "")
    		{
    			error += "\n  at line " + i + " " + lines[i];
    			agalcode.length = 0;
    			Log.info(error);
    		}

    		// Log.info the bytecode bytes if debugging is enabled
    		if (debugEnabled)
    		{
    			var dbgLine:String = "generated bytecode:";
    			var agalLength = agalcode.length;

    			for (index in 0...agalLength)
    			{
    				if (index % 16 == 0)
    				{
    					dbgLine += "\n";
    				}

    				if (index % 4 == 0)
    				{
    					dbgLine += " ";
    				}

    				var byteStr = StringTools.hex(agalcode[index], 2);

    				if (byteStr.length < 2)
    				{
    					byteStr = "0" + byteStr;
    				}

    				dbgLine += byteStr;
    			}

    			Log.info(dbgLine);
    		}

    		if (verbose)
    		{
    			Log.info("AGALMiniAssembler.assemble time: " + ((Lib.getTimer() - start) / 1000) + "s");
    		}

    		return agalcode;
    	}
    public function assemble2(context3D:Context3D, version:Int, vertexSource:String, fragmentSource:String):Program3D
    	{
    		var agalVertex = assemble(VERTEX, vertexSource, version);
    		var agalFragment = assemble(FRAGMENT, fragmentSource, version);
    		var program = context3D.createProgram();
    		program.upload(agalVertex, agalFragment);
    		return program;
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AGALMiniAssembler.boot");
    }
    public function init():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AGALMiniAssembler.init");
    }
    public function initregmap():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AGALMiniAssembler.initregmap");
    }
    public function match():Dynamic {
        throw new haxe.Exception("TODO openfl.utils.AGALMiniAssembler.match");
    }
    public function new(debugging:Bool = false)
    	{
    		debugEnabled = debugging;

    		if (!initialized)
    		{
    			init();
    		}
    	}
}
