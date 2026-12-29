package lime.graphics.opengl;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class GL {
    // ---- 字段（成员表实证，1081 个）----
    public var activeTexture:Dynamic;
    public var attachShader:Dynamic;
    public var beginQuery:Dynamic;
    public var beginTransformFeedback:Dynamic;
    public var bindAttribLocation:Dynamic;
    public var bindBuffer:Dynamic;
    public var bindBufferBase:Dynamic;
    public var bindBufferRange:Dynamic;
    public var bindFramebuffer:Dynamic;
    public var bindRenderbuffer:Dynamic;
    public var bindSampler:Dynamic;
    public var bindTexture:Dynamic;
    public var bindTransformFeedback:Dynamic;
    public var bindVertexArray:Dynamic;
    public var blendColor:Dynamic;
    public var blendEquation:Dynamic;
    public var blendEquationSeparate:Dynamic;
    public var blendFunc:Dynamic;
    public var blendFuncSeparate:Dynamic;
    public var blitFramebuffer:Dynamic;
    public var bufferData:Dynamic;
    public var bufferSubData:Dynamic;
    public var checkFramebufferStatus:Dynamic;
    public var clear:Dynamic;
    public var clearBufferfi:Dynamic;
    public var clearBufferfv:Dynamic;
    public var clearBufferiv:Dynamic;
    public var clearBufferuiv:Dynamic;
    public var clearColor:Dynamic;
    public var clearDepthf:Dynamic;
    public var clearStencil:Dynamic;
    public var clientWaitSync:Dynamic;
    public var colorMask:Dynamic;
    public var compileShader:Dynamic;
    public var compressedTexImage2D:Dynamic;
    public var compressedTexImage3D:Dynamic;
    public var compressedTexSubImage2D:Dynamic;
    public var compressedTexSubImage3D:Dynamic;
    public var copyBufferSubData:Dynamic;
    public var copyTexImage2D:Dynamic;
    public var copyTexSubImage2D:Dynamic;
    public var copyTexSubImage3D:Dynamic;
    public var createBuffer:Dynamic;
    public var createFramebuffer:Dynamic;
    public var createProgram:Dynamic;
    public var createQuery:Dynamic;
    public var createRenderbuffer:Dynamic;
    public var createSampler:Dynamic;
    public var createShader:Dynamic;
    public var createTexture:Dynamic;
    public var createTransformFeedback:Dynamic;
    public var createVertexArray:Dynamic;
    public var cullFace:Dynamic;
    public var deleteBuffer:Dynamic;
    public var deleteFramebuffer:Dynamic;
    public var deleteProgram:Dynamic;
    public var deleteQuery:Dynamic;
    public var deleteRenderbuffer:Dynamic;
    public var deleteSampler:Dynamic;
    public var deleteShader:Dynamic;
    public var deleteSync:Dynamic;
    public var deleteTexture:Dynamic;
    public var deleteTransformFeedback:Dynamic;
    public var deleteVertexArray:Dynamic;
    public var depthFunc:Dynamic;
    public var depthMask:Dynamic;
    public var depthRangef:Dynamic;
    public var detachShader:Dynamic;
    public var disable:Dynamic;
    public var disableVertexAttribArray:Dynamic;
    public var drawArrays:Dynamic;
    public var drawArraysInstanced:Dynamic;
    public var drawBuffers:Dynamic;
    public var drawElements:Dynamic;
    public var drawElementsInstanced:Dynamic;
    public var drawRangeElements:Dynamic;
    public var enable:Dynamic;
    public var enableVertexAttribArray:Dynamic;
    public var endQuery:Dynamic;
    public var endTransformFeedback:Dynamic;
    public var fenceSync:Dynamic;
    public var finish:Dynamic;
    public var flush:Dynamic;
    public var framebufferRenderbuffer:Dynamic;
    public var framebufferTexture2D:Dynamic;
    public var framebufferTextureLayer:Dynamic;
    public var frontFace:Dynamic;
    public var generateMipmap:Dynamic;
    public var getActiveAttrib:Dynamic;
    public var getActiveUniform:Dynamic;
    public var getActiveUniformBlocki:Dynamic;
    public var getActiveUniformBlockiv:Dynamic;
    public var getActiveUniformBlockName:Dynamic;
    public var getActiveUniformsiv:Dynamic;
    public var getAttachedShaders:Dynamic;
    public var getAttribLocation:Dynamic;
    public var getBoolean:Dynamic;
    public var getBooleanv:Dynamic;
    public var getBufferParameteri:Dynamic;
    public var getBufferParameteri64v:Dynamic;
    public var getBufferParameteriv:Dynamic;
    public var getBufferPointerv:Dynamic;
    public var getError:Dynamic;
    public var getFloat:Dynamic;
    public var getFloatv:Dynamic;
    public var getExtension:Dynamic;
    public var getFragDataLocation:Dynamic;
    public var getFramebufferAttachmentParameteri:Dynamic;
    public var getFramebufferAttachmentParameteriv:Dynamic;
    public var getInteger:Dynamic;
    public var getInteger64:Dynamic;
    public var getInteger64i:Dynamic;
    public var getInteger64i_v:Dynamic;
    public var getInteger64v:Dynamic;
    public var getIntegeri_v:Dynamic;
    public var getIntegerv:Dynamic;
    public var getInternalformati:Dynamic;
    public var getInternalformativ:Dynamic;
    public var getProgramBinary:Dynamic;
    public var getProgrami:Dynamic;
    public var getProgramInfoLog:Dynamic;
    public var getProgramiv:Dynamic;
    public var getQueryi:Dynamic;
    public var getQueryiv:Dynamic;
    public var getQueryObjectui:Dynamic;
    public var getQueryObjectuiv:Dynamic;
    public var getRenderbufferParameteri:Dynamic;
    public var getRenderbufferParameteriv:Dynamic;
    public var getSamplerParameteri:Dynamic;
    public var getSamplerParameteriv:Dynamic;
    public var getSamplerParameterf:Dynamic;
    public var getSamplerParameterfv:Dynamic;
    public var getShaderInfoLog:Dynamic;
    public var getShaderi:Dynamic;
    public var getShaderiv:Dynamic;
    public var getShaderPrecisionFormat:Dynamic;
    public var getShaderSource:Dynamic;
    public var getString:Dynamic;
    public var getStringi:Dynamic;
    public var getSyncParameteri:Dynamic;
    public var getSyncParameteriv:Dynamic;
    public var getTexParameterf:Dynamic;
    public var getTexParameterfv:Dynamic;
    public var getTexParameteri:Dynamic;
    public var getTexParameteriv:Dynamic;
    public var getTransformFeedbackVarying:Dynamic;
    public var getUniformf:Dynamic;
    public var getUniformfv:Dynamic;
    public var getUniformi:Dynamic;
    public var getUniformiv:Dynamic;
    public var getUniformui:Dynamic;
    public var getUniformuiv:Dynamic;
    public var getUniformBlockIndex:Dynamic;
    public var getUniformIndices:Dynamic;
    public var getUniformLocation:Dynamic;
    public var getVertexAttribf:Dynamic;
    public var getVertexAttribfv:Dynamic;
    public var getVertexAttribi:Dynamic;
    public var getVertexAttribIi:Dynamic;
    public var getVertexAttribIiv:Dynamic;
    public var getVertexAttribIui:Dynamic;
    public var getVertexAttribIuiv:Dynamic;
    public var getVertexAttribiv:Dynamic;
    public var getVertexAttribPointerv:Dynamic;
    public var hint:Dynamic;
    public var invalidateFramebuffer:Dynamic;
    public var invalidateSubFramebuffer:Dynamic;
    public var isBuffer:Dynamic;
    public var isEnabled:Dynamic;
    public var isFramebuffer:Dynamic;
    public var isProgram:Dynamic;
    public var isQuery:Dynamic;
    public var isRenderbuffer:Dynamic;
    public var isSampler:Dynamic;
    public var isShader:Dynamic;
    public var isTexture:Dynamic;
    public var isTransformFeedback:Dynamic;
    public var isVertexArray:Dynamic;
    public var lineWidth:Dynamic;
    public var linkProgram:Dynamic;
    public var mapBufferRange:Dynamic;
    public var pauseTransformFeedback:Dynamic;
    public var pixelStorei:Dynamic;
    public var polygonOffset:Dynamic;
    public var programBinary:Dynamic;
    public var programParameteri:Dynamic;
    public var readBuffer:Dynamic;
    public var readPixels:Dynamic;
    public var releaseShaderCompiler:Dynamic;
    public var renderbufferStorage:Dynamic;
    public var renderbufferStorageMultisample:Dynamic;
    public var resumeTransformFeedback:Dynamic;
    public var sampleCoverage:Dynamic;
    public var samplerParameterf:Dynamic;
    public var samplerParameteri:Dynamic;
    public var scissor:Dynamic;
    public var shaderBinary:Dynamic;
    public var shaderSource:Dynamic;
    public var stencilFunc:Dynamic;
    public var stencilFuncSeparate:Dynamic;
    public var stencilMask:Dynamic;
    public var stencilMaskSeparate:Dynamic;
    public var stencilOp:Dynamic;
    public var stencilOpSeparate:Dynamic;
    public var texImage2D:Dynamic;
    public var texImage3D:Dynamic;
    public var texStorage2D:Dynamic;
    public var texStorage3D:Dynamic;
    public var texParameterf:Dynamic;
    public var texParameteri:Dynamic;
    public var texSubImage2D:Dynamic;
    public var texSubImage3D:Dynamic;
    public var transformFeedbackVaryings:Dynamic;
    public var uniform1f:Dynamic;
    public var uniform1fv:Dynamic;
    public var uniform1i:Dynamic;
    public var uniform1iv:Dynamic;
    public var uniform1ui:Dynamic;
    public var uniform1uiv:Dynamic;
    public var uniform2f:Dynamic;
    public var uniform2fv:Dynamic;
    public var uniform2i:Dynamic;
    public var uniform2iv:Dynamic;
    public var uniform2ui:Dynamic;
    public var uniform2uiv:Dynamic;
    public var uniform3f:Dynamic;
    public var uniform3fv:Dynamic;
    public var uniform3i:Dynamic;
    public var uniform3iv:Dynamic;
    public var uniform3ui:Dynamic;
    public var uniform3uiv:Dynamic;
    public var uniform4f:Dynamic;
    public var uniform4fv:Dynamic;
    public var uniform4i:Dynamic;
    public var uniform4iv:Dynamic;
    public var uniform4ui:Dynamic;
    public var uniform4uiv:Dynamic;
    public var uniformBlockBinding:Dynamic;
    public var uniformMatrix2fv:Dynamic;
    public var uniformMatrix2x3fv:Dynamic;
    public var uniformMatrix2x4fv:Dynamic;
    public var uniformMatrix3fv:Dynamic;
    public var uniformMatrix3x2fv:Dynamic;
    public var uniformMatrix3x4fv:Dynamic;
    public var uniformMatrix4fv:Dynamic;
    public var uniformMatrix4x2fv:Dynamic;
    public var uniformMatrix4x3fv:Dynamic;
    public var unmapBuffer:Dynamic;
    public var useProgram:Dynamic;
    public var validateProgram:Dynamic;
    public var vertexAttrib1f:Dynamic;
    public var vertexAttrib1fv:Dynamic;
    public var vertexAttrib2f:Dynamic;
    public var vertexAttrib2fv:Dynamic;
    public var vertexAttrib3f:Dynamic;
    public var vertexAttrib3fv:Dynamic;
    public var vertexAttrib4f:Dynamic;
    public var vertexAttrib4fv:Dynamic;
    public var vertexAttribDivisor:Dynamic;
    public var vertexAttribI4i:Dynamic;
    public var vertexAttribI4iv:Dynamic;
    public var vertexAttribI4ui:Dynamic;
    public var vertexAttribI4uiv:Dynamic;
    public var vertexAttribIPointer:Dynamic;
    public var vertexAttribPointer:Dynamic;
    public var viewport:Dynamic;
    public var waitSync:Dynamic;
    public var activeTexture:Dynamic;
    public var attachShader:Dynamic;
    public var beginQuery:Dynamic;
    public var beginTransformFeedback:Dynamic;
    public var bindAttribLocation:Dynamic;
    public var bindBuffer:Dynamic;
    public var bindBufferBase:Dynamic;
    public var bindBufferRange:Dynamic;
    public var bindFramebuffer:Dynamic;
    public var bindRenderbuffer:Dynamic;
    public var bindSampler:Dynamic;
    public var bindTexture:Dynamic;
    public var bindTransformFeedback:Dynamic;
    public var bindVertexArray:Dynamic;
    public var blendColor:Dynamic;
    public var blendEquation:Dynamic;
    public var blendEquationSeparate:Dynamic;
    public var blendFunc:Dynamic;
    public var blendFuncSeparate:Dynamic;
    public var blitFramebuffer:Dynamic;
    public var bufferData:Dynamic;
    public var bufferSubData:Dynamic;
    public var checkFramebufferStatus:Dynamic;
    public var clear:Dynamic;
    public var clearBufferfi:Dynamic;
    public var clearBufferfv:Dynamic;
    public var clearBufferiv:Dynamic;
    public var clearBufferuiv:Dynamic;
    public var clearColor:Dynamic;
    public var clearStencil:Dynamic;
    public var clientWaitSync:Dynamic;
    public var colorMask:Dynamic;
    public var compileShader:Dynamic;
    public var compressedTexImage2D:Dynamic;
    public var compressedTexImage3D:Dynamic;
    public var compressedTexSubImage2D:Dynamic;
    public var compressedTexSubImage3D:Dynamic;
    public var copyBufferSubData:Dynamic;
    public var copyTexImage2D:Dynamic;
    public var copyTexSubImage2D:Dynamic;
    public var copyTexSubImage3D:Dynamic;
    public var createBuffer:Dynamic;
    public var createFramebuffer:Dynamic;
    public var createProgram:Dynamic;
    public var createQuery:Dynamic;
    public var createRenderbuffer:Dynamic;
    public var createSampler:Dynamic;
    public var createShader:Dynamic;
    public var createTexture:Dynamic;
    public var createTransformFeedback:Dynamic;
    public var createVertexArray:Dynamic;
    public var cullFace:Dynamic;
    public var deleteBuffer:Dynamic;
    public var deleteFramebuffer:Dynamic;
    public var deleteProgram:Dynamic;
    public var deleteQuery:Dynamic;
    public var deleteRenderbuffer:Dynamic;
    public var deleteSampler:Dynamic;
    public var deleteShader:Dynamic;
    public var deleteSync:Dynamic;
    public var deleteTexture:Dynamic;
    public var deleteTransformFeedback:Dynamic;
    public var deleteVertexArray:Dynamic;
    public var depthFunc:Dynamic;
    public var depthMask:Dynamic;
    public var detachShader:Dynamic;
    public var disable:Dynamic;
    public var disableVertexAttribArray:Dynamic;
    public var drawArrays:Dynamic;
    public var drawArraysInstanced:Dynamic;
    public var drawBuffers:Dynamic;
    public var drawElements:Dynamic;
    public var drawElementsInstanced:Dynamic;
    public var drawRangeElements:Dynamic;
    public var enable:Dynamic;
    public var enableVertexAttribArray:Dynamic;
    public var endQuery:Dynamic;
    public var endTransformFeedback:Dynamic;
    public var fenceSync:Dynamic;
    public var finish:Dynamic;
    public var flush:Dynamic;
    public var framebufferRenderbuffer:Dynamic;
    public var framebufferTexture2D:Dynamic;
    public var framebufferTextureLayer:Dynamic;
    public var frontFace:Dynamic;
    public var generateMipmap:Dynamic;
    public var getActiveAttrib:Dynamic;
    public var getActiveUniform:Dynamic;
    public var getActiveUniformBlockName:Dynamic;
    public var getActiveUniformBlockParameter:Dynamic;
    public var getActiveUniforms:Dynamic;
    public var getAttachedShaders:Dynamic;
    public var getAttribLocation:Dynamic;
    public var getBufferParameter:Dynamic;
    public var getBufferSubData:Dynamic;
    public var getContextAttributes:Dynamic;
    public var getError:Dynamic;
    public var getExtension:Dynamic;
    public var getFragDataLocation:Dynamic;
    public var getFramebufferAttachmentParameter:Dynamic;
    public var getIndexedParameter:Dynamic;
    public var getInternalformatParameter:Dynamic;
    public var getParameter:Dynamic;
    public var getProgramInfoLog:Dynamic;
    public var getProgramParameter:Dynamic;
    public var getQuery:Dynamic;
    public var getQueryParameter:Dynamic;
    public var getRenderbufferParameter:Dynamic;
    public var getSamplerParameter:Dynamic;
    public var getShaderInfoLog:Dynamic;
    public var getShaderParameter:Dynamic;
    public var getShaderPrecisionFormat:Dynamic;
    public var getShaderSource:Dynamic;
    public var getSupportedExtensions:Dynamic;
    public var getSyncParameter:Dynamic;
    public var getTexParameter:Dynamic;
    public var getTransformFeedbackVarying:Dynamic;
    public var getUniform:Dynamic;
    public var getUniformBlockIndex:Dynamic;
    public var getUniformIndices:Dynamic;
    public var getUniformLocation:Dynamic;
    public var getVertexAttrib:Dynamic;
    public var hint:Dynamic;
    public var invalidateFramebuffer:Dynamic;
    public var invalidateSubFramebuffer:Dynamic;
    public var isBuffer:Dynamic;
    public var isContextLost:Dynamic;
    public var isEnabled:Dynamic;
    public var isFramebuffer:Dynamic;
    public var isProgram:Dynamic;
    public var isQuery:Dynamic;
    public var isRenderbuffer:Dynamic;
    public var isSampler:Dynamic;
    public var isShader:Dynamic;
    public var isSync:Dynamic;
    public var isTexture:Dynamic;
    public var isTransformFeedback:Dynamic;
    public var isVertexArray:Dynamic;
    public var lineWidth:Dynamic;
    public var linkProgram:Dynamic;
    public var pauseTransformFeedback:Dynamic;
    public var pixelStorei:Dynamic;
    public var polygonOffset:Dynamic;
    public var readBuffer:Dynamic;
    public var readPixels:Dynamic;
    public var renderbufferStorage:Dynamic;
    public var renderbufferStorageMultisample:Dynamic;
    public var resumeTransformFeedback:Dynamic;
    public var sampleCoverage:Dynamic;
    public var samplerParameterf:Dynamic;
    public var samplerParameteri:Dynamic;
    public var scissor:Dynamic;
    public var shaderSource:Dynamic;
    public var stencilFunc:Dynamic;
    public var stencilFuncSeparate:Dynamic;
    public var stencilMask:Dynamic;
    public var stencilMaskSeparate:Dynamic;
    public var stencilOp:Dynamic;
    public var stencilOpSeparate:Dynamic;
    public var texImage2D:Dynamic;
    public var texImage3D:Dynamic;
    public var texStorage2D:Dynamic;
    public var texStorage3D:Dynamic;
    public var texParameterf:Dynamic;
    public var texParameteri:Dynamic;
    public var texSubImage2D:Dynamic;
    public var texSubImage3D:Dynamic;
    public var transformFeedbackVaryings:Dynamic;
    public var uniform1f:Dynamic;
    public var uniform1fv:Dynamic;
    public var uniform1i:Dynamic;
    public var uniform1iv:Dynamic;
    public var uniform1ui:Dynamic;
    public var uniform1uiv:Dynamic;
    public var uniform2f:Dynamic;
    public var uniform2fv:Dynamic;
    public var uniform2i:Dynamic;
    public var uniform2iv:Dynamic;
    public var uniform2ui:Dynamic;
    public var uniform2uiv:Dynamic;
    public var uniform3f:Dynamic;
    public var uniform3fv:Dynamic;
    public var uniform3i:Dynamic;
    public var uniform3iv:Dynamic;
    public var uniform3ui:Dynamic;
    public var uniform3uiv:Dynamic;
    public var uniform4f:Dynamic;
    public var uniform4fv:Dynamic;
    public var uniform4i:Dynamic;
    public var uniform4iv:Dynamic;
    public var uniform4ui:Dynamic;
    public var uniform4uiv:Dynamic;
    public var uniformBlockBinding:Dynamic;
    public var uniformMatrix2fv:Dynamic;
    public var uniformMatrix2x3fv:Dynamic;
    public var uniformMatrix2x4fv:Dynamic;
    public var uniformMatrix3fv:Dynamic;
    public var uniformMatrix3x2fv:Dynamic;
    public var uniformMatrix3x4fv:Dynamic;
    public var uniformMatrix4fv:Dynamic;
    public var uniformMatrix4x2fv:Dynamic;
    public var uniformMatrix4x3fv:Dynamic;
    public var useProgram:Dynamic;
    public var validateProgram:Dynamic;
    public var vertexAttrib1f:Dynamic;
    public var vertexAttrib1fv:Dynamic;
    public var vertexAttrib2f:Dynamic;
    public var vertexAttrib2fv:Dynamic;
    public var vertexAttrib3f:Dynamic;
    public var vertexAttrib3fv:Dynamic;
    public var vertexAttrib4f:Dynamic;
    public var vertexAttrib4fv:Dynamic;
    public var vertexAttribDivisor:Dynamic;
    public var vertexAttribI4i:Dynamic;
    public var vertexAttribI4iv:Dynamic;
    public var vertexAttribI4ui:Dynamic;
    public var vertexAttribI4uiv:Dynamic;
    public var vertexAttribIPointer:Dynamic;
    public var vertexAttribPointer:Dynamic;
    public var viewport:Dynamic;
    public var waitSync:Dynamic;
    public var bufferData:Dynamic;
    public var bufferSubData:Dynamic;
    public var compressedTexImage2D:Dynamic;
    public var compressedTexSubImage2D:Dynamic;
    public var readPixels:Dynamic;
    public var texImage2D:Dynamic;
    public var texSubImage2D:Dynamic;
    public var uniformMatrix2fv:Dynamic;
    public var uniformMatrix3fv:Dynamic;
    public var uniformMatrix4fv:Dynamic;
    public var clear:Dynamic;
    public var createProgram:Dynamic;
    public var createTexture:Dynamic;
    public var activeTexture:Dynamic;
    public var attachShader:Dynamic;
    public var beginQuery:Dynamic;
    public var beginTransformFeedback:Dynamic;
    public var bindAttribLocation:Dynamic;
    public var bindBuffer:Dynamic;
    public var bindBufferBase:Dynamic;
    public var bindBufferRange:Dynamic;
    public var bindFramebuffer:Dynamic;
    public var bindRenderbuffer:Dynamic;
    public var bindSampler:Dynamic;
    public var bindTexture:Dynamic;
    public var bindTransformFeedback:Dynamic;
    public var bindVertexArray:Dynamic;
    public var blitFramebuffer:Dynamic;
    public var blendColor:Dynamic;
    public var blendEquation:Dynamic;
    public var blendEquationSeparate:Dynamic;
    public var blendFunc:Dynamic;
    public var blendFuncSeparate:Dynamic;
    public var bufferData:Dynamic;
    public var bufferSubData:Dynamic;
    public var checkFramebufferStatus:Dynamic;
    public var clear:Dynamic;
    public var clearBufferfi:Dynamic;
    public var clearBufferfv:Dynamic;
    public var clearBufferiv:Dynamic;
    public var clearBufferuiv:Dynamic;
    public var clearColor:Dynamic;
    public var clearDepthf:Dynamic;
    public var clearStencil:Dynamic;
    public var clientWaitSync:Dynamic;
    public var colorMask:Dynamic;
    public var compileShader:Dynamic;
    public var compressedTexImage2D:Dynamic;
    public var compressedTexImage3D:Dynamic;
    public var compressedTexSubImage2D:Dynamic;
    public var compressedTexSubImage3D:Dynamic;
    public var copyBufferSubData:Dynamic;
    public var copyTexImage2D:Dynamic;
    public var copyTexSubImage2D:Dynamic;
    public var copyTexSubImage3D:Dynamic;
    public var createBuffer:Dynamic;
    public var createFramebuffer:Dynamic;
    public var createProgram:Dynamic;
    public var createQuery:Dynamic;
    public var createRenderbuffer:Dynamic;
    public var createSampler:Dynamic;
    public var createShader:Dynamic;
    public var createTexture:Dynamic;
    public var createTransformFeedback:Dynamic;
    public var createVertexArray:Dynamic;
    public var cullFace:Dynamic;
    public var deleteBuffer:Dynamic;
    public var deleteFramebuffer:Dynamic;
    public var deleteProgram:Dynamic;
    public var deleteQuery:Dynamic;
    public var deleteRenderbuffer:Dynamic;
    public var deleteSampler:Dynamic;
    public var deleteShader:Dynamic;
    public var deleteSync:Dynamic;
    public var deleteTexture:Dynamic;
    public var deleteTransformFeedback:Dynamic;
    public var deleteVertexArray:Dynamic;
    public var depthFunc:Dynamic;
    public var depthMask:Dynamic;
    public var depthRangef:Dynamic;
    public var detachShader:Dynamic;
    public var disable:Dynamic;
    public var disableVertexAttribArray:Dynamic;
    public var drawArrays:Dynamic;
    public var drawArraysInstanced:Dynamic;
    public var drawBuffers:Dynamic;
    public var drawElements:Dynamic;
    public var drawElementsInstanced:Dynamic;
    public var drawRangeElements:Dynamic;
    public var enable:Dynamic;
    public var enableVertexAttribArray:Dynamic;
    public var endQuery:Dynamic;
    public var endTransformFeedback:Dynamic;
    public var fenceSync:Dynamic;
    public var finish:Dynamic;
    public var flush:Dynamic;
    public var framebufferRenderbuffer:Dynamic;
    public var framebufferTexture2D:Dynamic;
    public var framebufferTextureLayer:Dynamic;
    public var frontFace:Dynamic;
    public var generateMipmap:Dynamic;
    public var getActiveAttrib:Dynamic;
    public var getActiveUniform:Dynamic;
    public var getActiveUniformBlocki:Dynamic;
    public var getActiveUniformBlockiv:Dynamic;
    public var getActiveUniformBlockName:Dynamic;
    public var getActiveUniformBlockParameter:Dynamic;
    public var getActiveUniforms:Dynamic;
    public var getActiveUniformsiv:Dynamic;
    public var getAttachedShaders:Dynamic;
    public var getAttribLocation:Dynamic;
    public var getBoolean:Dynamic;
    public var getBooleanv:Dynamic;
    public var getBufferParameter:Dynamic;
    public var getBufferParameteri:Dynamic;
    public var getBufferParameteri64v:Dynamic;
    public var getBufferParameteriv:Dynamic;
    public var getBufferPointerv:Dynamic;
    public var getBufferSubData:Dynamic;
    public var getContextAttributes:Dynamic;
    public var getError:Dynamic;
    public var getExtension:Dynamic;
    public var getFloat:Dynamic;
    public var getFloatv:Dynamic;
    public var getFragDataLocation:Dynamic;
    public var getFramebufferAttachmentParameter:Dynamic;
    public var getFramebufferAttachmentParameteri:Dynamic;
    public var getFramebufferAttachmentParameteriv:Dynamic;
    public var getIndexedParameter:Dynamic;
    public var getInteger:Dynamic;
    public var getInteger64:Dynamic;
    public var getInteger64i:Dynamic;
    public var getInteger64i_v:Dynamic;
    public var getInteger64v:Dynamic;
    public var getIntegeri_v:Dynamic;
    public var getIntegerv:Dynamic;
    public var getInternalformati:Dynamic;
    public var getInternalformativ:Dynamic;
    public var getInternalformatParameter:Dynamic;
    public var getParameter:Dynamic;
    public var getProgrami:Dynamic;
    public var getProgramiv:Dynamic;
    public var getProgramBinary:Dynamic;
    public var getProgramInfoLog:Dynamic;
    public var getProgramParameter:Dynamic;
    public var getQuery:Dynamic;
    public var getQueryi:Dynamic;
    public var getQueryiv:Dynamic;
    public var getQueryObjectui:Dynamic;
    public var getQueryObjectuiv:Dynamic;
    public var getQueryParameter:Dynamic;
    public var getRenderbufferParameter:Dynamic;
    public var getRenderbufferParameteri:Dynamic;
    public var getRenderbufferParameteriv:Dynamic;
    public var getSamplerParameter:Dynamic;
    public var getSamplerParameterf:Dynamic;
    public var getSamplerParameterfv:Dynamic;
    public var getSamplerParameteri:Dynamic;
    public var getSamplerParameteriv:Dynamic;
    public var getShaderi:Dynamic;
    public var getShaderiv:Dynamic;
    public var getShaderInfoLog:Dynamic;
    public var getShaderParameter:Dynamic;
    public var getShaderPrecisionFormat:Dynamic;
    public var getShaderSource:Dynamic;
    public var getString:Dynamic;
    public var getStringi:Dynamic;
    public var getSupportedExtensions:Dynamic;
    public var getSyncParameter:Dynamic;
    public var getSyncParameteri:Dynamic;
    public var getSyncParameteriv:Dynamic;
    public var getTexParameter:Dynamic;
    public var getTexParameterf:Dynamic;
    public var getTexParameterfv:Dynamic;
    public var getTexParameteri:Dynamic;
    public var getTexParameteriv:Dynamic;
    public var getTransformFeedbackVarying:Dynamic;
    public var getUniform:Dynamic;
    public var getUniformf:Dynamic;
    public var getUniformfv:Dynamic;
    public var getUniformi:Dynamic;
    public var getUniformiv:Dynamic;
    public var getUniformui:Dynamic;
    public var getUniformuiv:Dynamic;
    public var getUniformBlockIndex:Dynamic;
    public var getUniformIndices:Dynamic;
    public var getUniformLocation:Dynamic;
    public var getVertexAttrib:Dynamic;
    public var getVertexAttribf:Dynamic;
    public var getVertexAttribfv:Dynamic;
    public var getVertexAttribi:Dynamic;
    public var getVertexAttribIi:Dynamic;
    public var getVertexAttribIiv:Dynamic;
    public var getVertexAttribIui:Dynamic;
    public var getVertexAttribIuiv:Dynamic;
    public var getVertexAttribiv:Dynamic;
    public var getVertexAttribPointerv:Dynamic;
    public var hint:Dynamic;
    public var invalidateFramebuffer:Dynamic;
    public var invalidateSubFramebuffer:Dynamic;
    public var isBuffer:Dynamic;
    public var isContextLost:Dynamic;
    public var isEnabled:Dynamic;
    public var isFramebuffer:Dynamic;
    public var isProgram:Dynamic;
    public var isQuery:Dynamic;
    public var isRenderbuffer:Dynamic;
    public var isSampler:Dynamic;
    public var isShader:Dynamic;
    public var isSync:Dynamic;
    public var isTexture:Dynamic;
    public var isTransformFeedback:Dynamic;
    public var isVertexArray:Dynamic;
    public var lineWidth:Dynamic;
    public var linkProgram:Dynamic;
    public var mapBufferRange:Dynamic;
    public var pauseTransformFeedback:Dynamic;
    public var pixelStorei:Dynamic;
    public var polygonOffset:Dynamic;
    public var programBinary:Dynamic;
    public var programParameteri:Dynamic;
    public var readBuffer:Dynamic;
    public var readPixels:Dynamic;
    public var releaseShaderCompiler:Dynamic;
    public var renderbufferStorage:Dynamic;
    public var renderbufferStorageMultisample:Dynamic;
    public var resumeTransformFeedback:Dynamic;
    public var sampleCoverage:Dynamic;
    public var samplerParameterf:Dynamic;
    public var samplerParameteri:Dynamic;
    public var scissor:Dynamic;
    public var shaderBinary:Dynamic;
    public var shaderSource:Dynamic;
    public var stencilFunc:Dynamic;
    public var stencilFuncSeparate:Dynamic;
    public var stencilMask:Dynamic;
    public var stencilMaskSeparate:Dynamic;
    public var stencilOp:Dynamic;
    public var stencilOpSeparate:Dynamic;
    public var texImage2D:Dynamic;
    public var texImage3D:Dynamic;
    public var texStorage2D:Dynamic;
    public var texStorage3D:Dynamic;
    public var texParameterf:Dynamic;
    public var texParameteri:Dynamic;
    public var texSubImage2D:Dynamic;
    public var texSubImage3D:Dynamic;
    public var transformFeedbackVaryings:Dynamic;
    public var uniform1f:Dynamic;
    public var uniform1fv:Dynamic;
    public var uniform1i:Dynamic;
    public var uniform1iv:Dynamic;
    public var uniform1ui:Dynamic;
    public var uniform1uiv:Dynamic;
    public var uniform2f:Dynamic;
    public var uniform2fv:Dynamic;
    public var uniform2i:Dynamic;
    public var uniform2iv:Dynamic;
    public var uniform2ui:Dynamic;
    public var uniform2uiv:Dynamic;
    public var uniform3f:Dynamic;
    public var uniform3fv:Dynamic;
    public var uniform3i:Dynamic;
    public var uniform3iv:Dynamic;
    public var uniform3ui:Dynamic;
    public var uniform3uiv:Dynamic;
    public var uniform4f:Dynamic;
    public var uniform4fv:Dynamic;
    public var uniform4i:Dynamic;
    public var uniform4iv:Dynamic;
    public var uniform4ui:Dynamic;
    public var uniform4uiv:Dynamic;
    public var uniformBlockBinding:Dynamic;
    public var uniformMatrix2fv:Dynamic;
    public var uniformMatrix2x3fv:Dynamic;
    public var uniformMatrix2x4fv:Dynamic;
    public var uniformMatrix3fv:Dynamic;
    public var uniformMatrix3x2fv:Dynamic;
    public var uniformMatrix3x4fv:Dynamic;
    public var uniformMatrix4fv:Dynamic;
    public var uniformMatrix4x2fv:Dynamic;
    public var uniformMatrix4x3fv:Dynamic;
    public var unmapBuffer:Dynamic;
    public var useProgram:Dynamic;
    public var validateProgram:Dynamic;
    public var vertexAttrib1f:Dynamic;
    public var vertexAttrib1fv:Dynamic;
    public var vertexAttrib2f:Dynamic;
    public var vertexAttrib2fv:Dynamic;
    public var vertexAttrib3f:Dynamic;
    public var vertexAttrib3fv:Dynamic;
    public var vertexAttrib4f:Dynamic;
    public var vertexAttrib4fv:Dynamic;
    public var vertexAttribDivisor:Dynamic;
    public var vertexAttribI4i:Dynamic;
    public var vertexAttribI4iv:Dynamic;
    public var vertexAttribI4ui:Dynamic;
    public var vertexAttribI4uiv:Dynamic;
    public var vertexAttribIPointer:Dynamic;
    public var vertexAttribPointer:Dynamic;
    public var viewport:Dynamic;
    public var waitSync:Dynamic;
    public var __getObjectID:Dynamic;
    public var activeTexture:Dynamic;
    public var attachShader:Dynamic;
    public var beginQuery:Dynamic;
    public var beginTransformFeedback:Dynamic;
    public var bindAttribLocation:Dynamic;
    public var bindBuffer:Dynamic;
    public var bindBufferBase:Dynamic;
    public var bindBufferRange:Dynamic;
    public var bindFramebuffer:Dynamic;
    public var bindRenderbuffer:Dynamic;
    public var bindSampler:Dynamic;
    public var bindTexture:Dynamic;
    public var bindTransformFeedback:Dynamic;
    public var bindVertexArray:Dynamic;
    public var blendColor:Dynamic;
    public var blendEquation:Dynamic;
    public var blendEquationSeparate:Dynamic;
    public var blendFunc:Dynamic;
    public var blendFuncSeparate:Dynamic;
    public var blitFramebuffer:Dynamic;
    public var bufferData:Dynamic;
    public var bufferSubData:Dynamic;
    public var checkFramebufferStatus:Dynamic;
    public var clear:Dynamic;
    public var clearBufferfi:Dynamic;
    public var clearBufferfv:Dynamic;
    public var clearBufferiv:Dynamic;
    public var clearBufferuiv:Dynamic;
    public var clearColor:Dynamic;
    public var clearDepthf:Dynamic;
    public var clearStencil:Dynamic;
    public var clientWaitSync:Dynamic;
    public var colorMask:Dynamic;
    public var compileShader:Dynamic;
    public var compressedTexImage2D:Dynamic;
    public var compressedTexImage3D:Dynamic;
    public var compressedTexSubImage2D:Dynamic;
    public var compressedTexSubImage3D:Dynamic;
    public var copyBufferSubData:Dynamic;
    public var copyTexImage2D:Dynamic;
    public var copyTexSubImage2D:Dynamic;
    public var copyTexSubImage3D:Dynamic;
    public var createBuffer:Dynamic;
    public var createFramebuffer:Dynamic;
    public var createProgram:Dynamic;
    public var createQuery:Dynamic;
    public var createRenderbuffer:Dynamic;
    public var createSampler:Dynamic;
    public var createShader:Dynamic;
    public var createTexture:Dynamic;
    public var createTransformFeedback:Dynamic;
    public var createVertexArray:Dynamic;
    public var cullFace:Dynamic;
    public var deleteBuffer:Dynamic;
    public var deleteFramebuffer:Dynamic;
    public var deleteProgram:Dynamic;
    public var deleteQuery:Dynamic;
    public var deleteRenderbuffer:Dynamic;
    public var deleteSampler:Dynamic;
    public var deleteShader:Dynamic;
    public var deleteSync:Dynamic;
    public var deleteTexture:Dynamic;
    public var deleteTransformFeedback:Dynamic;
    public var deleteVertexArray:Dynamic;
    public var depthFunc:Dynamic;
    public var depthMask:Dynamic;
    public var depthRangef:Dynamic;
    public var detachShader:Dynamic;
    public var disable:Dynamic;
    public var disableVertexAttribArray:Dynamic;
    public var drawArrays:Dynamic;
    public var drawArraysInstanced:Dynamic;
    public var drawBuffers:Dynamic;
    public var drawElements:Dynamic;
    public var drawElementsInstanced:Dynamic;
    public var drawRangeElements:Dynamic;
    public var enable:Dynamic;
    public var enableVertexAttribArray:Dynamic;
    public var endQuery:Dynamic;
    public var endTransformFeedback:Dynamic;
    public var fenceSync:Dynamic;
    public var finish:Dynamic;
    public var flush:Dynamic;
    public var framebufferRenderbuffer:Dynamic;
    public var framebufferTexture2D:Dynamic;
    public var framebufferTextureLayer:Dynamic;
    public var frontFace:Dynamic;
    public var generateMipmap:Dynamic;
    public var getActiveAttrib:Dynamic;
    public var getActiveUniform:Dynamic;
    public var getActiveUniformBlocki:Dynamic;
    public var getActiveUniformBlockiv:Dynamic;
    public var getActiveUniformBlockName:Dynamic;
    public var getActiveUniformBlockParameter:Dynamic;
    public var getActiveUniforms:Dynamic;
    public var getActiveUniformsiv:Dynamic;
    public var getAttachedShaders:Dynamic;
    public var getAttribLocation:Dynamic;
    public var getBoolean:Dynamic;
    public var getBooleanv:Dynamic;
    public var getBufferParameter:Dynamic;
    public var getBufferParameteri:Dynamic;
    public var getBufferParameteri64v:Dynamic;
    public var getBufferParameteriv:Dynamic;
    public var getBufferPointerv:Dynamic;
    public var getBufferSubData:Dynamic;
    public var getContextAttributes:Dynamic;
    public var getError:Dynamic;
    public var getExtension:Dynamic;
    public var getFloat:Dynamic;
    public var getFloatv:Dynamic;
    public var getFragDataLocation:Dynamic;
    public var getFramebufferAttachmentParameter:Dynamic;
    public var getFramebufferAttachmentParameteri:Dynamic;
    public var getFramebufferAttachmentParameteriv:Dynamic;
    public var getIndexedParameter:Dynamic;
    public var getInteger:Dynamic;
    public var getInteger64:Dynamic;
    public var getInteger64i:Dynamic;
    public var getInteger64i_v:Dynamic;
    public var getInteger64v:Dynamic;
    public var getIntegeri_v:Dynamic;
    public var getIntegerv:Dynamic;
    public var getInternalformati:Dynamic;
    public var getInternalformativ:Dynamic;
    public var getInternalformatParameter:Dynamic;
    public var getParameter:Dynamic;
    public var getProgrami:Dynamic;
    public var getProgramiv:Dynamic;
    public var getProgramBinary:Dynamic;
    public var getProgramInfoLog:Dynamic;
    public var getProgramParameter:Dynamic;
    public var getQuery:Dynamic;
    public var getQueryi:Dynamic;
    public var getQueryiv:Dynamic;
    public var getQueryObjectui:Dynamic;
    public var getQueryObjectuiv:Dynamic;
    public var getQueryParameter:Dynamic;
    public var getRenderbufferParameter:Dynamic;
    public var getRenderbufferParameteri:Dynamic;
    public var getRenderbufferParameteriv:Dynamic;
    public var getSamplerParameter:Dynamic;
    public var getSamplerParameterf:Dynamic;
    public var getSamplerParameterfv:Dynamic;
    public var getSamplerParameteri:Dynamic;
    public var getSamplerParameteriv:Dynamic;
    public var getShaderi:Dynamic;
    public var getShaderiv:Dynamic;
    public var getShaderInfoLog:Dynamic;
    public var getShaderParameter:Dynamic;
    public var getShaderPrecisionFormat:Dynamic;
    public var getShaderSource:Dynamic;
    public var getString:Dynamic;
    public var getStringi:Dynamic;
    public var getSupportedExtensions:Dynamic;
    public var getSyncParameter:Dynamic;
    public var getSyncParameteri:Dynamic;
    public var getSyncParameteriv:Dynamic;
    public var getTexParameter:Dynamic;
    public var getTexParameterf:Dynamic;
    public var getTexParameterfv:Dynamic;
    public var getTexParameteri:Dynamic;
    public var getTexParameteriv:Dynamic;
    public var getTransformFeedbackVarying:Dynamic;
    public var getUniform:Dynamic;
    public var getUniformf:Dynamic;
    public var getUniformfv:Dynamic;
    public var getUniformi:Dynamic;
    public var getUniformiv:Dynamic;
    public var getUniformui:Dynamic;
    public var getUniformuiv:Dynamic;
    public var getUniformBlockIndex:Dynamic;
    public var getUniformIndices:Dynamic;
    public var getUniformLocation:Dynamic;
    public var getVertexAttrib:Dynamic;
    public var getVertexAttribf:Dynamic;
    public var getVertexAttribfv:Dynamic;
    public var getVertexAttribi:Dynamic;
    public var getVertexAttribIi:Dynamic;
    public var getVertexAttribIiv:Dynamic;
    public var getVertexAttribIui:Dynamic;
    public var getVertexAttribIuiv:Dynamic;
    public var getVertexAttribiv:Dynamic;
    public var getVertexAttribPointerv:Dynamic;
    public var hint:Dynamic;
    public var invalidateFramebuffer:Dynamic;
    public var invalidateSubFramebuffer:Dynamic;
    public var isBuffer:Dynamic;
    public var isContextLost:Dynamic;
    public var isEnabled:Dynamic;
    public var isFramebuffer:Dynamic;
    public var isProgram:Dynamic;
    public var isQuery:Dynamic;
    public var isRenderbuffer:Dynamic;
    public var isSampler:Dynamic;
    public var isShader:Dynamic;
    public var isSync:Dynamic;
    public var isTexture:Dynamic;
    public var isTransformFeedback:Dynamic;
    public var isVertexArray:Dynamic;
    public var lineWidth:Dynamic;
    public var linkProgram:Dynamic;
    public var mapBufferRange:Dynamic;
    public var pauseTransformFeedback:Dynamic;
    public var pixelStorei:Dynamic;
    public var polygonOffset:Dynamic;
    public var programBinary:Dynamic;
    public var programParameteri:Dynamic;
    public var readBuffer:Dynamic;
    public var readPixels:Dynamic;
    public var releaseShaderCompiler:Dynamic;
    public var renderbufferStorage:Dynamic;
    public var renderbufferStorageMultisample:Dynamic;
    public var resumeTransformFeedback:Dynamic;
    public var sampleCoverage:Dynamic;
    public var samplerParameterf:Dynamic;
    public var samplerParameteri:Dynamic;
    public var scissor:Dynamic;
    public var shaderBinary:Dynamic;
    public var shaderSource:Dynamic;
    public var stencilFunc:Dynamic;
    public var stencilFuncSeparate:Dynamic;
    public var stencilMask:Dynamic;
    public var stencilMaskSeparate:Dynamic;
    public var stencilOp:Dynamic;
    public var stencilOpSeparate:Dynamic;
    public var texImage2D:Dynamic;
    public var texImage3D:Dynamic;
    public var texStorage2D:Dynamic;
    public var texStorage3D:Dynamic;
    public var texParameterf:Dynamic;
    public var texParameteri:Dynamic;
    public var texSubImage2D:Dynamic;
    public var texSubImage3D:Dynamic;
    public var transformFeedbackVaryings:Dynamic;
    public var uniform1f:Dynamic;
    public var uniform1fv:Dynamic;
    public var uniform1i:Dynamic;
    public var uniform1iv:Dynamic;
    public var uniform1ui:Dynamic;
    public var uniform1uiv:Dynamic;
    public var uniform2f:Dynamic;
    public var uniform2fv:Dynamic;
    public var uniform2i:Dynamic;
    public var uniform2iv:Dynamic;
    public var uniform2ui:Dynamic;
    public var uniform2uiv:Dynamic;
    public var uniform3f:Dynamic;
    public var uniform3fv:Dynamic;
    public var uniform3i:Dynamic;
    public var uniform3iv:Dynamic;
    public var uniform3ui:Dynamic;
    public var uniform3uiv:Dynamic;
    public var uniform4f:Dynamic;
    public var uniform4fv:Dynamic;
    public var uniform4i:Dynamic;
    public var uniform4iv:Dynamic;
    public var uniform4ui:Dynamic;
    public var uniform4uiv:Dynamic;
    public var uniformBlockBinding:Dynamic;
    public var uniformMatrix2fv:Dynamic;
    public var uniformMatrix2x3fv:Dynamic;
    public var uniformMatrix2x4fv:Dynamic;
    public var uniformMatrix3fv:Dynamic;
    public var uniformMatrix3x2fv:Dynamic;
    public var uniformMatrix3x4fv:Dynamic;
    public var uniformMatrix4fv:Dynamic;
    public var uniformMatrix4x2fv:Dynamic;
    public var uniformMatrix4x3fv:Dynamic;
    public var unmapBuffer:Dynamic;
    public var useProgram:Dynamic;
    public var validateProgram:Dynamic;
    public var vertexAttrib1f:Dynamic;
    public var vertexAttrib1fv:Dynamic;
    public var vertexAttrib2f:Dynamic;
    public var vertexAttrib2fv:Dynamic;
    public var vertexAttrib3f:Dynamic;
    public var vertexAttrib3fv:Dynamic;
    public var vertexAttrib4f:Dynamic;
    public var vertexAttrib4fv:Dynamic;
    public var vertexAttribDivisor:Dynamic;
    public var vertexAttribI4i:Dynamic;
    public var vertexAttribI4iv:Dynamic;
    public var vertexAttribI4ui:Dynamic;
    public var vertexAttribI4uiv:Dynamic;
    public var vertexAttribIPointer:Dynamic;
    public var vertexAttribPointer:Dynamic;
    public var viewport:Dynamic;
    public var waitSync:Dynamic;
    public var __getObjectID:Dynamic;

    private static inline function __getObjectID(object:#if (!js || !html5 || doc_gen) GLObject #else Dynamic #end):Int
    	{
    		return (object == null) ? 0 : @:privateAccess object.id;
    	}
    public static inline function activeTexture(texture:Int):Void
    	{
    		context.activeTexture(texture);
    	}
    public static inline function attachShader(program:GLProgram, shader:GLShader):Void
    	{
    		context.attachShader(program, shader);
    	}
    public static inline function beginQuery(target:Int, query:GLQuery):Void
    	{
    		context.beginQuery(target, query);
    	}
    public static inline function beginTransformFeedback(primitiveNode:Int):Void
    	{
    		context.beginTransformFeedback(primitiveNode);
    	}
    public static inline function bindAttribLocation(program:GLProgram, index:Int, name:String):Void
    	{
    		context.bindAttribLocation(program, index, name);
    	}
    public static inline function bindBuffer(target:Int, buffer:GLBuffer):Void
    	{
    		context.bindBuffer(target, buffer);
    	}
    public static inline function bindBufferBase(target:Int, index:Int, buffer:GLBuffer):Void
    	{
    		context.bindBufferBase(target, index, buffer);
    	}
    public static inline function bindBufferRange(target:Int, index:Int, buffer:GLBuffer, offset:DataPointer, size:Int):Void
    	{
    		context.bindBufferRange(target, index, buffer, offset, size);
    	}
    public static inline function bindFramebuffer(target:Int, framebuffer:GLFramebuffer):Void
    	{
    		context.bindFramebuffer(target, framebuffer);
    	}
    public static inline function bindRenderbuffer(target:Int, renderbuffer:GLRenderbuffer):Void
    	{
    		context.bindRenderbuffer(target, renderbuffer);
    	}
    public static inline function bindSampler(unit:Int, sampler:GLSampler):Void
    	{
    		context.bindSampler(unit, sampler);
    	}
    public static inline function bindTexture(target:Int, texture:GLTexture):Void
    	{
    		context.bindTexture(target, texture);
    	}
    public static inline function bindTransformFeedback(target:Int, transformFeedback:GLTransformFeedback):Void
    	{
    		context.bindTransformFeedback(target, transformFeedback);
    	}
    public static inline function bindVertexArray(vertexArray:GLVertexArrayObject):Void
    	{
    		context.bindVertexArray(vertexArray);
    	}
    public static inline function blendColor(red:Float, green:Float, blue:Float, alpha:Float):Void
    	{
    		context.blendColor(red, green, blue, alpha);
    	}
    public static inline function blendEquation(mode:Int):Void
    	{
    		context.blendEquation(mode);
    	}
    public static inline function blendEquationSeparate(modeRGB:Int, modeAlpha:Int):Void
    	{
    		context.blendEquationSeparate(modeRGB, modeAlpha);
    	}
    public static inline function blendFunc(sfactor:Int, dfactor:Int):Void
    	{
    		context.blendFunc(sfactor, dfactor);
    	}
    public static inline function blendFuncSeparate(srcRGB:Int, dstRGB:Int, srcAlpha:Int, dstAlpha:Int):Void
    	{
    		context.blendFuncSeparate(srcRGB, dstRGB, srcAlpha, dstAlpha);
    	}
    public static inline function blitFramebuffer(srcX0:Int, srcY0:Int, srcX1:Int, srcY1:Int, dstX0:Int, dstY0:Int, dstX1:Int, dstY1:Int, mask:Int,
    			filter:Int):Void
    	{
    		context.blitFramebuffer(srcX0, srcY0, srcX1, srcY1, dstX0, dstY0, dstX1, dstY1, mask, filter);
    	}
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.boot");
    }
    public static inline function bufferData(target:Int, size:Int, srcData:DataPointer, usage:Int):Void
    	{
    		context.bufferData(target, size, srcData, usage);
    	}
    public static inline function bufferSubData(target:Int, dstByteOffset:Int, size:Int, srcData:DataPointer):Void
    	{
    		context.bufferSubData(target, dstByteOffset, size, srcData);
    	}
    public static inline function checkFramebufferStatus(target:Int):Int
    	{
    		return context.checkFramebufferStatus(target);
    	}
    public static inline function clear(mask:Int):Void
    	{
    		context.clear(mask);
    	}
    public static inline function clearBufferfi(buffer:Int, drawbuffer:Int, depth:Float, stencil:Int):Void
    	{
    		context.clearBufferfi(buffer, drawbuffer, depth, stencil);
    	}
    public static inline function clearBufferfv(buffer:Int, drawbuffer:Int, value:DataPointer):Void
    	{
    		context.clearBufferfv(buffer, drawbuffer, value);
    	}
    public static inline function clearBufferiv(buffer:Int, drawbuffer:Int, value:DataPointer):Void
    	{
    		context.clearBufferiv(buffer, drawbuffer, value);
    	}
    public static inline function clearBufferuiv(buffer:Int, drawbuffer:Int, value:DataPointer):Void
    	{
    		context.clearBufferuiv(buffer, drawbuffer, value);
    	}
    public static inline function clearColor(red:Float, green:Float, blue:Float, alpha:Float):Void
    	{
    		context.clearColor(red, green, blue, alpha);
    	}
    public static inline function clearDepthf(depth:Float):Void
    	{
    		context.clearDepthf(depth);
    	}
    public static inline function clearStencil(s:Int):Void
    	{
    		context.clearStencil(s);
    	}
    public static inline function clientWaitSync(sync:GLSync, flags:Int, timeout:#if (!js || !html5 || doc_gen) Int64 #else Dynamic #end):Int
    	{
    		return context.clientWaitSync(sync, flags, timeout);
    	}
    public static inline function colorMask(red:Bool, green:Bool, blue:Bool, alpha:Bool):Void
    	{
    		context.colorMask(red, green, blue, alpha);
    	}
    public static inline function compileShader(shader:GLShader):Void
    	{
    		context.compileShader(shader);
    	}
    public static inline function compressedTexImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, imageSize:Int,
    			data:DataPointer):Void
    	{
    		context.compressedTexImage2D(target, level, internalformat, width, height, border, imageSize, data);
    	}
    public static inline function compressedTexImage3D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, depth:Int, border:Int, imageSize:Int,
    			data:DataPointer):Void
    	{
    		context.compressedTexImage3D(target, level, internalformat, width, height, depth, border, imageSize, data);
    	}
    public static inline function compressedTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, imageSize:Int,
    			data:DataPointer):Void
    	{
    		context.compressedTexSubImage2D(target, level, xoffset, yoffset, width, height, format, imageSize, data);
    	}
    public static inline function compressedTexSubImage3D(target:Int, level:Int, xoffset:Int, yoffset:Int, zoffset:Int, width:Int, height:Int, depth:Int,
    			format:Int, imageSize:Int, data:DataPointer):Void
    	{
    		context.compressedTexSubImage3D(target, level, xoffset, yoffset, zoffset, width, height, depth, format, imageSize, data);
    	}
    public static inline function copyBufferSubData(readTarget:Int, writeTarget:Int, readOffset:DataPointer, writeOffset:DataPointer, size:Int):Void
    	{
    		context.copyBufferSubData(readTarget, writeTarget, readOffset, writeOffset, size);
    	}
    public static inline function copyTexImage2D(target:Int, level:Int, internalformat:Int, x:Int, y:Int, width:Int, height:Int, border:Int):Void
    	{
    		context.copyTexImage2D(target, level, internalformat, x, y, width, height, border);
    	}
    public static inline function copyTexSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, x:Int, y:Int, width:Int, height:Int):Void
    	{
    		context.copyTexSubImage2D(target, level, xoffset, yoffset, x, y, width, height);
    	}
    public static inline function copyTexSubImage3D(target:Int, level:Int, xoffset:Int, yoffset:Int, zoffset:Int, x:Int, y:Int, width:Int, height:Int):Void
    	{
    		context.copyTexSubImage3D(target, level, xoffset, yoffset, zoffset, x, y, width, height);
    	}
    public static inline function createBuffer():GLBuffer
    	{
    		return context.createBuffer();
    	}
    public static inline function createFramebuffer():GLFramebuffer
    	{
    		return context.createFramebuffer();
    	}
    public static inline function createProgram():GLProgram
    	{
    		return context.createProgram();
    	}
    public static inline function createQuery():GLQuery
    	{
    		return context.createQuery();
    	}
    public static inline function createRenderbuffer():GLRenderbuffer
    	{
    		return context.createRenderbuffer();
    	}
    public static inline function createSampler():GLSampler
    	{
    		return context.createSampler();
    	}
    public static inline function createShader(type:Int):GLShader
    	{
    		return context.createShader(type);
    	}
    public static inline function createTexture():GLTexture
    	{
    		return context.createTexture();
    	}
    public static inline function createTransformFeedback():GLTransformFeedback
    	{
    		return context.createTransformFeedback();
    	}
    public static inline function createVertexArray():GLVertexArrayObject
    	{
    		return context.createVertexArray();
    	}
    public static inline function cullFace(mode:Int):Void
    	{
    		context.cullFace(mode);
    	}
    public static inline function deleteBuffer(buffer:GLBuffer):Void
    	{
    		context.deleteBuffer(buffer);
    	}
    public static inline function deleteFramebuffer(framebuffer:GLFramebuffer):Void
    	{
    		context.deleteFramebuffer(framebuffer);
    	}
    public static inline function deleteProgram(program:GLProgram):Void
    	{
    		context.deleteProgram(program);
    	}
    public static inline function deleteQuery(query:GLQuery):Void
    	{
    		context.deleteQuery(query);
    	}
    public static inline function deleteRenderbuffer(renderbuffer:GLRenderbuffer):Void
    	{
    		context.deleteRenderbuffer(renderbuffer);
    	}
    public static inline function deleteSampler(sampler:GLSampler):Void
    	{
    		context.deleteSampler(sampler);
    	}
    public static inline function deleteShader(shader:GLShader):Void
    	{
    		context.deleteShader(shader);
    	}
    public static inline function deleteSync(sync:GLSync):Void
    	{
    		context.deleteSync(sync);
    	}
    public static inline function deleteTexture(texture:GLTexture):Void
    	{
    		context.deleteTexture(texture);
    	}
    public static inline function deleteTransformFeedback(transformFeedback:GLTransformFeedback):Void
    	{
    		context.deleteTransformFeedback(transformFeedback);
    	}
    public static inline function deleteVertexArray(vertexArray:GLVertexArrayObject):Void
    	{
    		context.deleteVertexArray(vertexArray);
    	}
    public static inline function depthFunc(func:Int):Void
    	{
    		context.depthFunc(func);
    	}
    public static inline function depthMask(flag:Bool):Void
    	{
    		context.depthMask(flag);
    	}
    public static inline function depthRangef(zNear:Float, zFar:Float):Void
    	{
    		context.depthRangef(zNear, zFar);
    	}
    public static inline function detachShader(program:GLProgram, shader:GLShader):Void
    	{
    		context.detachShader(program, shader);
    	}
    public static inline function disable(cap:Int):Void
    	{
    		context.disable(cap);
    	}
    public static inline function disableVertexAttribArray(index:Int):Void
    	{
    		context.disableVertexAttribArray(index);
    	}
    public static inline function drawArrays(mode:Int, first:Int, count:Int):Void
    	{
    		context.drawArrays(mode, first, count);
    	}
    public static inline function drawArraysInstanced(mode:Int, first:Int, count:Int, instanceCount:Int):Void
    	{
    		context.drawArraysInstanced(mode, first, count, instanceCount);
    	}
    public static inline function drawBuffers(buffers:Array<Int>):Void
    	{
    		context.drawBuffers(buffers);
    	}
    public static inline function drawElements(mode:Int, count:Int, type:Int, offset:Int):Void
    	{
    		context.drawElements(mode, count, type, offset);
    	}
    public static inline function drawElementsInstanced(mode:Int, count:Int, type:Int, offset:DataPointer, instanceCount:Int):Void
    	{
    		context.drawElementsInstanced(mode, count, type, offset, instanceCount);
    	}
    public static inline function drawRangeElements(mode:Int, start:Int, end:Int, count:Int, type:Int, offset:DataPointer):Void
    	{
    		context.drawRangeElements(mode, start, end, count, type, offset);
    	}
    public static inline function enable(cap:Int):Void
    	{
    		context.enable(cap);
    	}
    public static inline function enableVertexAttribArray(index:Int):Void
    	{
    		context.enableVertexAttribArray(index);
    	}
    public static inline function endQuery(target:Int):Void
    	{
    		context.endQuery(target);
    	}
    public static inline function endTransformFeedback():Void
    	{
    		context.endTransformFeedback();
    	}
    public static inline function fenceSync(condition:Int, flags:Int):GLSync
    	{
    		return context.fenceSync(condition, flags);
    	}
    public static inline function finish():Void
    	{
    		context.finish();
    	}
    public static inline function flush():Void
    	{
    		context.flush();
    	}
    public static inline function framebufferRenderbuffer(target:Int, attachment:Int, renderbuffertarget:Int, renderbuffer:GLRenderbuffer):Void
    	{
    		context.framebufferRenderbuffer(target, attachment, renderbuffertarget, renderbuffer);
    	}
    public static inline function framebufferTexture2D(target:Int, attachment:Int, textarget:Int, texture:GLTexture, level:Int):Void
    	{
    		context.framebufferTexture2D(target, attachment, textarget, texture, level);
    	}
    public static inline function framebufferTextureLayer(target:Int, attachment:Int, texture:GLTexture, level:Int, layer:Int):Void
    	{
    		context.framebufferTextureLayer(target, attachment, texture, level, layer);
    	}
    public static inline function frontFace(mode:Int):Void
    	{
    		context.frontFace(mode);
    	}
    public static inline function generateMipmap(target:Int):Void
    	{
    		context.generateMipmap(target);
    	}
    public static inline function getActiveAttrib(program:GLProgram, index:Int):GLActiveInfo
    	{
    		return context.getActiveAttrib(program, index);
    	}
    public static inline function getActiveUniform(program:GLProgram, index:Int):GLActiveInfo
    	{
    		return context.getActiveUniform(program, index);
    	}
    public static inline function getActiveUniformBlockName(program:GLProgram, uniformBlockIndex:Int):String
    	{
    		return context.getActiveUniformBlockName(program, uniformBlockIndex);
    	}
    public static inline function getActiveUniformBlockParameter(program:GLProgram, uniformBlockIndex:Int, pname:Int):Dynamic
    	{
    		return context.getActiveUniformBlockParameter(program, uniformBlockIndex, pname);
    	}
    public static inline function getActiveUniformBlocki(program:GLProgram, uniformBlockIndex:Int, pname:Int):Int
    	{
    		return context.getActiveUniformBlocki(program, uniformBlockIndex, pname);
    	}
    public static inline function getActiveUniformBlockiv(program:GLProgram, uniformBlockIndex:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getActiveUniformBlockiv(program, uniformBlockIndex, pname, params);
    	}
    public static inline function getActiveUniforms(program:GLProgram, uniformIndices:Array<Int>, pname:Int):Dynamic
    	{
    		return context.getActiveUniforms(program, uniformIndices, pname);
    	}
    public static inline function getActiveUniformsiv(program:GLProgram, uniformIndices:Array<Int>, pname:Int, params:DataPointer):Void
    	{
    		context.getActiveUniformsiv(program, uniformIndices, pname, params);
    	}
    public static inline function getAttachedShaders(program:GLProgram):Array<GLShader>
    	{
    		return context.getAttachedShaders(program);
    	}
    public static inline function getAttribLocation(program:GLProgram, name:String):Int
    	{
    		return context.getAttribLocation(program, name);
    	}
    public static inline function getBoolean(pname:Int):Bool
    	{
    		return context.getBoolean(pname);
    	}
    public static inline function getBooleanv(pname:Int, params:DataPointer):Void
    	{
    		context.getBooleanv(pname, params);
    	}
    public static inline function getBufferParameter(target:Int, pname:Int):Dynamic
    	{
    		return context.getBufferParameter(target, pname);
    	}
    public static inline function getBufferParameteri(target:Int, pname:Int):Int
    	{
    		return context.getBufferParameteri(target, pname);
    	}
    public static inline function getBufferParameteri64v(target:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getBufferParameteri64v(target, pname, params);
    	}
    public static inline function getBufferParameteriv(target:Int, pname:Int, data:DataPointer):Void
    	{
    		context.getBufferParameteriv(target, pname, data);
    	}
    public static inline function getBufferPointerv(target:Int, pname:Int):DataPointer
    	{
    		return context.getBufferPointerv(target, pname);
    	}
    public static inline function getBufferSubData(target:Int, offset:DataPointer, size:Int, data:DataPointer):Void
    	{
    		context.getBufferSubData(target, offset, size, data);
    	}
    public static inline function getContextAttributes():GLContextAttributes
    	{
    		return context.getContextAttributes();
    	}
    public static inline function getError():Int
    	{
    		return context.getError();
    	}
    public static inline function getExtension(name:String):Dynamic
    	{
    		return context.getExtension(name);
    	}
    public static inline function getFloat(pname:Int):Float
    	{
    		return context.getFloat(pname);
    	}
    public static inline function getFloatv(pname:Int, params:DataPointer):Void
    	{
    		context.getFloatv(pname, params);
    	}
    public static inline function getFragDataLocation(program:GLProgram, name:String):Int
    	{
    		return context.getFragDataLocation(program, name);
    	}
    public static inline function getFramebufferAttachmentParameter(target:Int, attachment:Int, pname:Int):Dynamic
    	{
    		return context.getFramebufferAttachmentParameter(target, attachment, pname);
    	}
    public static inline function getFramebufferAttachmentParameteri(target:Int, attachment:Int, pname:Int):Int
    	{
    		return context.getFramebufferAttachmentParameteri(target, attachment, pname);
    	}
    public static inline function getFramebufferAttachmentParameteriv(target:Int, attachment:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getFramebufferAttachmentParameteriv(target, attachment, pname, params);
    	}
    public static inline function getIndexedParameter(target:Int, index:Int):Dynamic
    	{
    		return context.getIndexedParameter(target, index);
    	}
    public static inline function getInteger(pname:Int):Int
    	{
    		return context.getInteger(pname);
    	}
    public static inline function getInteger64(pname:Int):Int64
    	{
    		return context.getInteger64(pname);
    	}
    public static inline function getInteger64i(pname:Int):Int64
    	{
    		return context.getInteger64i(pname);
    	}
    public static inline function getInteger64i_v(pname:Int, index:Int, params:DataPointer):Void
    	{
    		context.getInteger64i_v(pname, index, params);
    	}
    public static inline function getInteger64v(pname:Int, params:DataPointer):Void
    	{
    		context.getInteger64v(pname, params);
    	}
    public static inline function getIntegeri_v(pname:Int, index:Int, params:DataPointer):Void
    	{
    		context.getIntegeri_v(pname, index, params);
    	}
    public static inline function getIntegerv(pname:Int, params:DataPointer):Void
    	{
    		context.getIntegerv(pname, params);
    	}
    public static inline function getInternalformatParameter(target:Int, internalformat:Int, pname:Int):Dynamic
    	{
    		return context.getInternalformatParameter(target, internalformat, pname);
    	}
    public static inline function getInternalformati(target:Int, internalformat:Int, pname:Int):Int
    	{
    		return context.getInternalformati(target, internalformat, pname);
    	}
    public static inline function getInternalformativ(target:Int, internalformat:Int, pname:Int, bufSize:Int, params:DataPointer):Void
    	{
    		context.getInternalformativ(target, internalformat, pname, bufSize, params);
    	}
    public static inline function getParameter(pname:Int):Dynamic
    	{
    		return context.getParameter(pname);
    	}
    public static inline function getProgramBinary(program:GLProgram, binaryFormat:Int):Bytes
    	{
    		return context.getProgramBinary(program, binaryFormat);
    	}
    public static inline function getProgramInfoLog(program:GLProgram):String
    	{
    		return context.getProgramInfoLog(program);
    	}
    public static inline function getProgramParameter(program:GLProgram, pname:Int):Dynamic
    	{
    		return context.getProgramParameter(program, pname);
    	}
    public static inline function getProgrami(program:GLProgram, pname:Int):Int
    	{
    		return context.getProgrami(program, pname);
    	}
    public static inline function getProgramiv(program:GLProgram, pname:Int, params:DataPointer):Void
    	{
    		context.getProgramiv(program, pname, params);
    	}
    public static inline function getQuery(target:Int, pname:Int):GLQuery
    	{
    		return context.getQuery(target, pname);
    	}
    public static inline function getQueryObjectui(query:GLQuery, pname:Int):Int
    	{
    		return context.getQueryObjectui(query, pname);
    	}
    public static inline function getQueryObjectuiv(query:GLQuery, pname:Int, params:DataPointer):Void
    	{
    		context.getQueryObjectuiv(query, pname, params);
    	}
    public static inline function getQueryParameter(query:GLQuery, pname:Int):Dynamic
    	{
    		return context.getQueryParameter(query, pname);
    	}
    public static inline function getQueryi(target:Int, pname:Int):Int
    	{
    		return context.getQueryi(target, pname);
    	}
    public static inline function getQueryiv(target:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getQueryiv(target, pname, params);
    	}
    public static inline function getRenderbufferParameter(target:Int, pname:Int):Dynamic
    	{
    		return context.getRenderbufferParameter(target, pname);
    	}
    public static inline function getRenderbufferParameteri(target:Int, pname:Int):Int
    	{
    		return context.getRenderbufferParameteri(target, pname);
    	}
    public static inline function getRenderbufferParameteriv(target:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getRenderbufferParameteriv(target, pname, params);
    	}
    public static inline function getSamplerParameter(sampler:GLSampler, pname:Int):Dynamic
    	{
    		return context.getSamplerParameter(sampler, pname);
    	}
    public static inline function getSamplerParameterf(sampler:GLSampler, pname:Int):Float
    	{
    		return context.getSamplerParameterf(sampler, pname);
    	}
    public static inline function getSamplerParameterfv(sampler:GLSampler, pname:Int, params:DataPointer):Void
    	{
    		context.getSamplerParameterfv(sampler, pname, params);
    	}
    public static inline function getSamplerParameteri(sampler:GLSampler, pname:Int):Int
    	{
    		return context.getSamplerParameteri(sampler, pname);
    	}
    public static inline function getSamplerParameteriv(sampler:GLSampler, pname:Int, params:DataPointer):Void
    	{
    		context.getSamplerParameteriv(sampler, pname, params);
    	}
    public static inline function getShaderInfoLog(shader:GLShader):String
    	{
    		return context.getShaderInfoLog(shader);
    	}
    public static inline function getShaderParameter(shader:GLShader, pname:Int):Dynamic
    	{
    		return context.getShaderParameter(shader, pname);
    	}
    public static inline function getShaderPrecisionFormat(shadertype:Int, precisiontype:Int):GLShaderPrecisionFormat
    	{
    		return context.getShaderPrecisionFormat(shadertype, precisiontype);
    	}
    public static inline function getShaderSource(shader:GLShader):String
    	{
    		return context.getShaderSource(shader);
    	}
    public static inline function getShaderi(shader:GLShader, pname:Int):Int
    	{
    		return context.getShaderi(shader, pname);
    	}
    public static inline function getShaderiv(shader:GLShader, pname:Int, params:DataPointer):Void
    	{
    		context.getShaderiv(shader, pname, params);
    	}
    public static inline function getString(name:Int):String
    	{
    		return context.getString(name);
    	}
    public static inline function getStringi(name:Int, index:Int):String
    	{
    		return context.getStringi(name, index);
    	}
    public static inline function getSupportedExtensions():Array<String>
    	{
    		return context.getSupportedExtensions();
    	}
    public static inline function getSyncParameter(sync:GLSync, pname:Int):Dynamic
    	{
    		return context.getSyncParameter(sync, pname);
    	}
    public static inline function getSyncParameteri(sync:GLSync, pname:Int):Int
    	{
    		return context.getSyncParameteri(sync, pname);
    	}
    public static inline function getSyncParameteriv(sync:GLSync, pname:Int, params:DataPointer):Void
    	{
    		context.getSyncParameteriv(sync, pname, params);
    	}
    public static inline function getTexParameter(target:Int, pname:Int):Dynamic
    	{
    		return context.getTexParameter(target, pname);
    	}
    public static inline function getTexParameterf(target:Int, pname:Int):Float
    	{
    		return context.getTexParameterf(target, pname);
    	}
    public static inline function getTexParameterfv(target:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getTexParameterfv(target, pname, params);
    	}
    public static inline function getTexParameteri(target:Int, pname:Int):Int
    	{
    		return context.getTexParameteri(target, pname);
    	}
    public static inline function getTexParameteriv(target:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getTexParameteriv(target, pname, params);
    	}
    public static inline function getTransformFeedbackVarying(program:GLProgram, index:Int):GLActiveInfo
    	{
    		return context.getTransformFeedbackVarying(program, index);
    	}
    public static inline function getUniform(program:GLProgram, location:GLUniformLocation):Dynamic
    	{
    		return context.getUniform(program, location);
    	}
    public static inline function getUniformBlockIndex(program:GLProgram, uniformBlockName:String):Int
    	{
    		return context.getUniformBlockIndex(program, uniformBlockName);
    	}
    public static inline function getUniformIndices(program:GLProgram, uniformNames:Array<String>):Array<Int>
    	{
    		return context.getUniformIndices(program, uniformNames);
    	}
    public static inline function getUniformLocation(program:GLProgram, name:String):GLUniformLocation
    	{
    		return context.getUniformLocation(program, name);
    	}
    public static inline function getUniformf(program:GLProgram, location:GLUniformLocation):Float
    	{
    		return context.getUniformf(program, location);
    	}
    public static inline function getUniformfv(program:GLProgram, location:GLUniformLocation, params:DataPointer):Void
    	{
    		context.getUniformfv(program, location, params);
    	}
    public static inline function getUniformi(program:GLProgram, location:GLUniformLocation):Int
    	{
    		return context.getUniformi(program, location);
    	}
    public static inline function getUniformiv(program:GLProgram, location:GLUniformLocation, params:DataPointer):Void
    	{
    		context.getUniformiv(program, location, params);
    	}
    public static inline function getUniformui(program:GLProgram, location:GLUniformLocation):Int
    	{
    		return context.getUniformui(program, location);
    	}
    public static inline function getUniformuiv(program:GLProgram, location:GLUniformLocation, params:DataPointer):Void
    	{
    		context.getUniformuiv(program, location, params);
    	}
    public static inline function getVertexAttrib(index:Int, pname:Int):Dynamic
    	{
    		return context.getVertexAttrib(index, pname);
    	}
    public static inline function getVertexAttribIi(index:Int, pname:Int):Int
    	{
    		return context.getVertexAttribIi(index, pname);
    	}
    public static inline function getVertexAttribIiv(index:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getVertexAttribIiv(index, pname, params);
    	}
    public static inline function getVertexAttribIui(index:Int, pname:Int):Int
    	{
    		return context.getVertexAttribIui(index, pname);
    	}
    public static inline function getVertexAttribIuiv(index:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getVertexAttribIuiv(index, pname, params);
    	}
    public static inline function getVertexAttribPointerv(index:Int, pname:Int):DataPointer
    	{
    		return context.getVertexAttribPointerv(index, pname);
    	}
    public static inline function getVertexAttribf(index:Int, pname:Int):Float
    	{
    		return context.getVertexAttribf(index, pname);
    	}
    public static inline function getVertexAttribfv(index:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getVertexAttribfv(index, pname, params);
    	}
    public static inline function getVertexAttribi(index:Int, pname:Int):Int
    	{
    		return context.getVertexAttribi(index, pname);
    	}
    public static inline function getVertexAttribiv(index:Int, pname:Int, params:DataPointer):Void
    	{
    		context.getVertexAttribiv(index, pname, params);
    	}
    public static inline function hint(target:Int, mode:Int):Void
    	{
    		context.hint(target, mode);
    	}
    public static inline function invalidateFramebuffer(target:Int, attachments:Array<Int>):Void
    	{
    		context.invalidateFramebuffer(target, attachments);
    	}
    public static inline function invalidateSubFramebuffer(target:Int, attachments:Array<Int>, x:Int, y:Int, width:Int, height:Int):Void
    	{
    		context.invalidateSubFramebuffer(target, attachments, x, y, width, height);
    	}
    public static inline function isBuffer(buffer:GLBuffer):Bool
    	{
    		return context.isBuffer(buffer);
    	}
    public static inline function isContextLost():Bool
    	{
    		return context.isContextLost();
    	}
    public static inline function isEnabled(cap:Int):Bool
    	{
    		return context.isEnabled(cap);
    	}
    public static inline function isFramebuffer(framebuffer:GLFramebuffer):Bool
    	{
    		return context.isFramebuffer(framebuffer);
    	}
    public static inline function isProgram(program:GLProgram):Bool
    	{
    		return context.isProgram(program);
    	}
    public static inline function isQuery(query:GLQuery):Bool
    	{
    		return context.isQuery(query);
    	}
    public static inline function isRenderbuffer(renderbuffer:GLRenderbuffer):Bool
    	{
    		return context.isRenderbuffer(renderbuffer);
    	}
    public static inline function isSampler(sampler:GLSampler):Bool
    	{
    		return context.isSampler(sampler);
    	}
    public static inline function isShader(shader:GLShader):Bool
    	{
    		return context.isShader(shader);
    	}
    public static inline function isSync(sync:GLSync):Bool
    	{
    		return context.isSync(sync);
    	}
    public static inline function isTexture(texture:GLTexture):Bool
    	{
    		return context.isTexture(texture);
    	}
    public static inline function isTransformFeedback(transformFeedback:GLTransformFeedback):Bool
    	{
    		return context.isTransformFeedback(transformFeedback);
    	}
    public static inline function isVertexArray(vertexArray:GLVertexArrayObject):Bool
    	{
    		return context.isVertexArray(vertexArray);
    	}
    public static inline function lineWidth(width:Float):Void
    	{
    		context.lineWidth(width);
    	}
    public static inline function linkProgram(program:GLProgram):Void
    	{
    		context.linkProgram(program);
    	}
    public static inline function mapBufferRange(target:Int, offset:DataPointer, length:Int, access:Int):DataPointer
    	{
    		return context.mapBufferRange(target, offset, length, access);
    	}
    public static inline function pauseTransformFeedback():Void
    	{
    		context.pauseTransformFeedback();
    	}
    public static inline function pixelStorei(pname:Int, param:Int):Void
    	{
    		context.pixelStorei(pname, param);
    	}
    public static inline function polygonOffset(factor:Float, units:Float):Void
    	{
    		context.polygonOffset(factor, units);
    	}
    public static inline function programBinary(program:GLProgram, binaryFormat:Int, binary:DataPointer, length:Int):Void
    	{
    		context.programBinary(program, binaryFormat, binary, length);
    	}
    public static inline function programParameteri(program:GLProgram, pname:Int, value:Int):Void
    	{
    		context.programParameteri(program, pname, value);
    	}
    public static inline function readBuffer(src:Int):Void
    	{
    		context.readBuffer(src);
    	}
    public static inline function readPixels(x:Int, y:Int, width:Int, height:Int, format:Int, type:Int, pixels:BytePointer):Void
    	{
    		context.readPixels(x, y, width, height, format, type, pixels);
    	}
    public static inline function releaseShaderCompiler():Void
    	{
    		context.releaseShaderCompiler();
    	}
    public static inline function renderbufferStorage(target:Int, internalformat:Int, width:Int, height:Int):Void
    	{
    		context.renderbufferStorage(target, internalformat, width, height);
    	}
    public static inline function renderbufferStorageMultisample(target:Int, samples:Int, internalformat:Int, width:Int, height:Int):Void
    	{
    		context.renderbufferStorageMultisample(target, samples, internalformat, width, height);
    	}
    public static inline function resumeTransformFeedback():Void
    	{
    		context.resumeTransformFeedback();
    	}
    public static inline function sampleCoverage(value:Float, invert:Bool):Void
    	{
    		context.sampleCoverage(value, invert);
    	}
    public static inline function samplerParameterf(sampler:GLSampler, pname:Int, param:Float):Void
    	{
    		context.samplerParameterf(sampler, pname, param);
    	}
    public static inline function samplerParameteri(sampler:GLSampler, pname:Int, param:Int):Void
    	{
    		context.samplerParameteri(sampler, pname, param);
    	}
    public static inline function scissor(x:Int, y:Int, width:Int, height:Int):Void
    	{
    		context.scissor(x, y, width, height);
    	}
    public static inline function shaderBinary(shaders:Array<GLShader>, binaryformat:Int, binary:DataPointer, length:Int):Void
    	{
    		context.shaderBinary(shaders, binaryformat, binary, length);
    	}
    public static inline function shaderSource(shader:GLShader, source:String):Void
    	{
    		context.shaderSource(shader, source);
    	}
    public static inline function stencilFunc(func:Int, ref:Int, mask:Int):Void
    	{
    		context.stencilFunc(func, ref, mask);
    	}
    public static inline function stencilFuncSeparate(face:Int, func:Int, ref:Int, mask:Int):Void
    	{
    		context.stencilFuncSeparate(face, func, ref, mask);
    	}
    public static inline function stencilMask(mask:Int):Void
    	{
    		context.stencilMask(mask);
    	}
    public static inline function stencilMaskSeparate(face:Int, mask:Int):Void
    	{
    		context.stencilMaskSeparate(face, mask);
    	}
    public static inline function stencilOp(fail:Int, zfail:Int, zpass:Int):Void
    	{
    		context.stencilOp(fail, zfail, zpass);
    	}
    public static inline function stencilOpSeparate(face:Int, fail:Int, zfail:Int, zpass:Int):Void
    	{
    		context.stencilOpSeparate(face, fail, zfail, zpass);
    	}
    public static inline function texImage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, border:Int, format:Int, type:Int,
    			data:DataPointer):Void
    	{
    		context.texImage2D(target, level, internalformat, width, height, border, format, type, data);
    	}
    public static inline function texImage3D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, depth:Int, border:Int, format:Int, type:Int,
    			data:DataPointer):Void
    	{
    		context.texImage3D(target, level, internalformat, width, height, depth, border, format, type, data);
    	}
    public static inline function texParameterf(target:Int, pname:Int, param:Float):Void
    	{
    		context.texParameterf(target, pname, param);
    	}
    public static inline function texParameteri(target:Int, pname:Int, param:Int):Void
    	{
    		context.texParameteri(target, pname, param);
    	}
    public static inline function texStorage2D(target:Int, level:Int, internalformat:Int, width:Int, height:Int):Void
    	{
    		context.texStorage2D(target, level, internalformat, width, height);
    	}
    public static inline function texStorage3D(target:Int, level:Int, internalformat:Int, width:Int, height:Int, depth:Int):Void
    	{
    		context.texStorage3D(target, level, internalformat, width, height, depth);
    	}
    public static inline function texSubImage2D(target:Int, level:Int, xoffset:Int, yoffset:Int, width:Int, height:Int, format:Int, type:Int,
    			pixels:ArrayBufferView):Void
    	{
    		context.texSubImage2D(target, level, xoffset, yoffset, width, height, format, type, pixels);
    	}
    public static inline function texSubImage3D(target:Int, level:Int, xoffset:Int, yoffset:Int, zoffset:Int, width:Int, height:Int, depth:Int, format:Int,
    			type:Int, data:DataPointer):Void
    	{
    		context.texSubImage3D(target, level, xoffset, yoffset, zoffset, width, height, depth, format, type, data);
    	}
    public static inline function transformFeedbackVaryings(program:GLProgram, varyings:Array<String>, bufferMode:Int):Void
    	{
    		context.transformFeedbackVaryings(program, varyings, bufferMode);
    	}
    public static inline function uniform1f(location:GLUniformLocation, v0:Float):Void
    	{
    		context.uniform1f(location, v0);
    	}
    public static inline function uniform1fv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform1fv(location, count, v);
    	}
    public static inline function uniform1i(location:GLUniformLocation, v0:Int):Void
    	{
    		context.uniform1i(location, v0);
    	}
    public static inline function uniform1iv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform1iv(location, count, v);
    	}
    public static inline function uniform1ui(location:GLUniformLocation, v0:Int):Void
    	{
    		context.uniform1ui(location, v0);
    	}
    public static inline function uniform1uiv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform1uiv(location, count, v);
    	}
    public static inline function uniform2f(location:GLUniformLocation, v0:Float, v1:Float):Void
    	{
    		context.uniform2f(location, v0, v1);
    	}
    public static inline function uniform2fv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform2fv(location, count, v);
    	}
    public static inline function uniform2i(location:GLUniformLocation, x:Int, y:Int):Void
    	{
    		context.uniform2i(location, x, y);
    	}
    public static inline function uniform2iv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform2iv(location, count, v);
    	}
    public static inline function uniform2ui(location:GLUniformLocation, x:Int, y:Int):Void
    	{
    		context.uniform2ui(location, x, y);
    	}
    public static inline function uniform2uiv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform2uiv(location, count, v);
    	}
    public static inline function uniform3f(location:GLUniformLocation, v0:Float, v1:Float, v2:Float):Void
    	{
    		context.uniform3f(location, v0, v1, v2);
    	}
    public static inline function uniform3fv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform3fv(location, count, v);
    	}
    public static inline function uniform3i(location:GLUniformLocation, v0:Int, v1:Int, v2:Int):Void
    	{
    		context.uniform3i(location, v0, v1, v2);
    	}
    public static inline function uniform3iv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform3iv(location, count, v);
    	}
    public static inline function uniform3ui(location:GLUniformLocation, v0:Int, v1:Int, v2:Int):Void
    	{
    		context.uniform3ui(location, v0, v1, v2);
    	}
    public static inline function uniform3uiv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform3uiv(location, count, v);
    	}
    public static inline function uniform4f(location:GLUniformLocation, v0:Float, v1:Float, v2:Float, v3:Float):Void
    	{
    		context.uniform4f(location, v0, v1, v2, v3);
    	}
    public static inline function uniform4fv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform4fv(location, count, v);
    	}
    public static inline function uniform4i(location:GLUniformLocation, v0:Int, v1:Int, v2:Int, v3:Int):Void
    	{
    		context.uniform4i(location, v0, v1, v2, v3);
    	}
    public static inline function uniform4iv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform4iv(location, count, v);
    	}
    public static inline function uniform4ui(location:GLUniformLocation, v0:Int, v1:Int, v2:Int, v3:Int):Void
    	{
    		context.uniform4ui(location, v0, v1, v2, v3);
    	}
    public static inline function uniform4uiv(location:GLUniformLocation, count:Int, v:DataPointer):Void
    	{
    		context.uniform4uiv(location, count, v);
    	}
    public static inline function uniformBlockBinding(program:GLProgram, uniformBlockIndex:Int, uniformBlockBinding:Int):Void
    	{
    		context.uniformBlockBinding(program, uniformBlockIndex, uniformBlockBinding);
    	}
    public static inline function uniformMatrix2fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix2fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix2x3fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix2x3fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix2x4fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix2x4fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix3fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix3fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix3x2fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix3x2fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix3x4fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix3x4fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix4fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix4fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix4x2fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix4x2fv(location, count, transpose, v);
    	}
    public static inline function uniformMatrix4x3fv(location:GLUniformLocation, count:Int, transpose:Bool, v:DataPointer):Void
    	{
    		context.uniformMatrix4x3fv(location, count, transpose, v);
    	}
    public static inline function unmapBuffer(target:Int):Bool
    	{
    		return context.unmapBuffer(target);
    	}
    public static inline function useProgram(program:GLProgram):Void
    	{
    		context.useProgram(program);
    	}
    public static inline function validateProgram(program:GLProgram):Void
    	{
    		context.validateProgram(program);
    	}
    public static inline function vertexAttrib1f(index:Int, v0:Float):Void
    	{
    		context.vertexAttrib1f(index, v0);
    	}
    public static inline function vertexAttrib1fv(index:Int, v:#if (!js || !html5 || doc_gen) DataPointer #else Dynamic #end):Void
    	{
    		#if !doc_gen
    		context.vertexAttrib1fv(index, v);
    		#end
    	}
    public static inline function vertexAttrib2f(index:Int, v0:Float, v1:Float):Void
    	{
    		context.vertexAttrib2f(index, v0, v1);
    	}
    public static inline function vertexAttrib2fv(index:Int, v:#if (!js || !html5 || doc_gen) DataPointer #else Dynamic #end):Void
    	{
    		#if !doc_gen
    		context.vertexAttrib2fv(index, v);
    		#end
    	}
    public static inline function vertexAttrib3f(index:Int, v0:Float, v1:Float, v2:Float):Void
    	{
    		context.vertexAttrib3f(index, v0, v1, v2);
    	}
    public static inline function vertexAttrib3fv(index:Int, v:#if (!js || !html5 || doc_gen) DataPointer #else Dynamic #end):Void
    	{
    		#if !doc_gen
    		context.vertexAttrib3fv(index, v);
    		#end
    	}
    public static inline function vertexAttrib4f(index:Int, v0:Float, v1:Float, v2:Float, v3:Float):Void
    	{
    		context.vertexAttrib4f(index, v0, v1, v2, v3);
    	}
    public static inline function vertexAttrib4fv(index:Int, v:#if (!js || !html5 || doc_gen) DataPointer #else Dynamic #end):Void
    	{
    		#if !doc_gen
    		context.vertexAttrib4fv(index, v);
    		#end
    	}
    public static inline function vertexAttribDivisor(index:Int, divisor:Int):Void
    	{
    		context.vertexAttribDivisor(index, divisor);
    	}
    public static inline function vertexAttribI4i(index:Int, v0:Int, v1:Int, v2:Int, v3:Int):Void
    	{
    		context.vertexAttribI4i(index, v0, v1, v2, v3);
    	}
    public static inline function vertexAttribI4iv(index:Int, v:#if (!js || !html5 || doc_gen) DataPointer #else Dynamic #end):Void
    	{
    		#if !doc_gen
    		context.vertexAttribI4iv(index, v);
    		#end
    	}
    public static inline function vertexAttribI4ui(index:Int, v0:Int, v1:Int, v2:Int, v3:Int):Void
    	{
    		context.vertexAttribI4ui(index, v0, v1, v2, v3);
    	}
    public static inline function vertexAttribI4uiv(index:Int, v:#if (!js || !html5 || doc_gen) DataPointer #else Dynamic #end):Void
    	{
    		#if !doc_gen
    		context.vertexAttribI4uiv(index, v);
    		#end
    	}
    public static inline function vertexAttribIPointer(index:Int, size:Int, type:Int, stride:Int, offset:DataPointer):Void
    	{
    		context.vertexAttribIPointer(index, size, type, stride, offset);
    	}
    public static inline function vertexAttribPointer(index:Int, size:Int, type:Int, normalized:Bool, stride:Int, offset:DataPointer):Void
    	{
    		context.vertexAttribPointer(index, size, type, normalized, stride, offset);
    	}
    public static inline function viewport(x:Int, y:Int, width:Int, height:Int):Void
    	{
    		context.viewport(x, y, width, height);
    	}
    public static inline function waitSync(sync:GLSync, flags:Int, timeout:#if (!js || !html5 || doc_gen) Int64 #else Dynamic #end):Void
    	{
    		context.waitSync(sync, flags, timeout);
    	}
}
