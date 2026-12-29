package flixel.effects.postprocess;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class PostProcess {
    // ---- 字段（成员表实证，1 个）----
    public var to:Dynamic;

    public function capture()
    	{
    		GL.bindFramebuffer(GL.FRAMEBUFFER, framebuffer);
    		GL.clear(GL.DEPTH_BUFFER_BIT | GL.COLOR_BUFFER_BIT);
    	}
    public function enable():Dynamic {
        throw new haxe.Exception("TODO flixel.effects.postprocess.PostProcess.enable");
    }
    public function new() {
        throw new haxe.Exception("TODO flixel.effects.postprocess.PostProcess.new");
    }
    public function rebuild()
    	{
    		GL.bindFramebuffer(GL.FRAMEBUFFER, framebuffer);

    		if (texture != null)
    			GL.deleteTexture(texture);
    		if (renderbuffer != null)
    			GL.deleteRenderbuffer(renderbuffer);

    		this.screenWidth = FlxG.stage.stageWidth;
    		this.screenHeight = FlxG.stage.stageHeight;
    		createTexture(screenWidth, screenHeight);
    		createRenderbuffer(screenWidth, screenHeight);

    		GL.bindFramebuffer(GL.FRAMEBUFFER, null);
    	}
    override public function render(rect:Rectangle)
    	{
    		GL.bindFramebuffer(GL.FRAMEBUFFER, renderTo);
    		GL.viewport(0, 0, screenWidth, screenHeight);

    		postProcessShader.bind();

    		GL.enableVertexAttribArray(vertexSlot);
    		GL.enableVertexAttribArray(texCoordSlot);

    		GL.activeTexture(GL.TEXTURE0);
    		GL.bindTexture(GL.TEXTURE_2D, texture);
    		GL.enable(GL.TEXTURE_2D);

    		GL.bindBuffer(GL.ARRAY_BUFFER, buffer);
    		GL.vertexAttribPointer(vertexSlot, 2, GL.FLOAT, false, 16, 0);
    		GL.vertexAttribPointer(texCoordSlot, 2, GL.FLOAT, false, 16, 8);

    		GL.uniform1i(imageUniform, 0);
    		GL.uniform1f(timeUniform, time);
    		GL.uniform2f(resolutionUniform, screenWidth, screenHeight);

    		for (u in uniforms)
    		{
    			GL.uniform1f(u.id, u.value);
    		}

    		GL.drawArrays(GL.TRIANGLES, 0, 6);

    		GL.bindBuffer(GL.ARRAY_BUFFER, null);
    		GL.disable(GL.TEXTURE_2D);
    		GL.bindTexture(GL.TEXTURE_2D, null);

    		GL.disableVertexAttribArray(vertexSlot);
    		GL.disableVertexAttribArray(texCoordSlot);

    		GL.useProgram(null);

    		GL.bindFramebuffer(GL.FRAMEBUFFER, null);

    		// check gl error
    		if (GL.getError() == GL.INVALID_FRAMEBUFFER_OPERATION)
    		{
    			trace("INVALID_FRAMEBUFFER_OPERATION!!");
    		}
    	}
    public function setUniform(uniform:String, value:Float):Void
    	{
    		if (uniforms.exists(uniform))
    		{
    			var uniform = uniforms.get(uniform);
    			uniform.value = value;
    		}
    		else
    		{
    			var id:Int = postProcessShader.uniform(uniform);
    			if (id != -1)
    			{
    				uniforms.set(uniform, new Uniform(id, value));
    			}
    			else
    			{
    				throw 'Uniform with name "$uniform" could not be found.';
    			}
    		}
    	}
    public function set_to(v:Dynamic):Dynamic {
        return to = v;
    }
    public function update(elapsed:Float)
    	{
    		time += elapsed;
    	}
}
