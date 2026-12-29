package lime.graphics.opengl;
// 骨架 v2（自动生成）：方法名与顺序来自官方 exe 的字符串池；字段来自成员表（get/set 校验）。
// 方法体尚未恢复，占位为 throw。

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

    // ---- 方法（官方声明顺序，291 个）----
    public function __getObjectID():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.__getObjectID");
    }
    public function activeTexture():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.activeTexture");
    }
    public function attachShader():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.attachShader");
    }
    public function beginQuery():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.beginQuery");
    }
    public function beginTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.beginTransformFeedback");
    }
    public function bindAttribLocation():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindAttribLocation");
    }
    public function bindBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindBuffer");
    }
    public function bindBufferBase():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindBufferBase");
    }
    public function bindBufferRange():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindBufferRange");
    }
    public function bindFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindFramebuffer");
    }
    public function bindRenderbuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindRenderbuffer");
    }
    public function bindSampler():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindSampler");
    }
    public function bindTexture():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindTexture");
    }
    public function bindTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindTransformFeedback");
    }
    public function bindVertexArray():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bindVertexArray");
    }
    public function blendColor():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.blendColor");
    }
    public function blendEquation():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.blendEquation");
    }
    public function blendEquationSeparate():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.blendEquationSeparate");
    }
    public function blendFunc():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.blendFunc");
    }
    public function blendFuncSeparate():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.blendFuncSeparate");
    }
    public function blitFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.blitFramebuffer");
    }
    public function boot():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.boot");
    }
    public function bufferData():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bufferData");
    }
    public function bufferSubData():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.bufferSubData");
    }
    public function checkFramebufferStatus():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.checkFramebufferStatus");
    }
    public function clear():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clear");
    }
    public function clearBufferfi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearBufferfi");
    }
    public function clearBufferfv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearBufferfv");
    }
    public function clearBufferiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearBufferiv");
    }
    public function clearBufferuiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearBufferuiv");
    }
    public function clearColor():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearColor");
    }
    public function clearDepthf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearDepthf");
    }
    public function clearStencil():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clearStencil");
    }
    public function clientWaitSync():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.clientWaitSync");
    }
    public function colorMask():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.colorMask");
    }
    public function compileShader():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.compileShader");
    }
    public function compressedTexImage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.compressedTexImage2D");
    }
    public function compressedTexImage3D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.compressedTexImage3D");
    }
    public function compressedTexSubImage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.compressedTexSubImage2D");
    }
    public function compressedTexSubImage3D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.compressedTexSubImage3D");
    }
    public function copyBufferSubData():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.copyBufferSubData");
    }
    public function copyTexImage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.copyTexImage2D");
    }
    public function copyTexSubImage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.copyTexSubImage2D");
    }
    public function copyTexSubImage3D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.copyTexSubImage3D");
    }
    public function createBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createBuffer");
    }
    public function createFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createFramebuffer");
    }
    public function createProgram():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createProgram");
    }
    public function createQuery():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createQuery");
    }
    public function createRenderbuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createRenderbuffer");
    }
    public function createSampler():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createSampler");
    }
    public function createShader():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createShader");
    }
    public function createTexture():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createTexture");
    }
    public function createTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createTransformFeedback");
    }
    public function createVertexArray():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.createVertexArray");
    }
    public function cullFace():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.cullFace");
    }
    public function deleteBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteBuffer");
    }
    public function deleteFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteFramebuffer");
    }
    public function deleteProgram():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteProgram");
    }
    public function deleteQuery():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteQuery");
    }
    public function deleteRenderbuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteRenderbuffer");
    }
    public function deleteSampler():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteSampler");
    }
    public function deleteShader():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteShader");
    }
    public function deleteSync():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteSync");
    }
    public function deleteTexture():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteTexture");
    }
    public function deleteTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteTransformFeedback");
    }
    public function deleteVertexArray():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.deleteVertexArray");
    }
    public function depthFunc():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.depthFunc");
    }
    public function depthMask():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.depthMask");
    }
    public function depthRangef():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.depthRangef");
    }
    public function detachShader():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.detachShader");
    }
    public function disable():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.disable");
    }
    public function disableVertexAttribArray():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.disableVertexAttribArray");
    }
    public function drawArrays():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.drawArrays");
    }
    public function drawArraysInstanced():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.drawArraysInstanced");
    }
    public function drawBuffers():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.drawBuffers");
    }
    public function drawElements():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.drawElements");
    }
    public function drawElementsInstanced():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.drawElementsInstanced");
    }
    public function drawRangeElements():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.drawRangeElements");
    }
    public function enable():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.enable");
    }
    public function enableVertexAttribArray():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.enableVertexAttribArray");
    }
    public function endQuery():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.endQuery");
    }
    public function endTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.endTransformFeedback");
    }
    public function fenceSync():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.fenceSync");
    }
    public function finish():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.finish");
    }
    public function flush():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.flush");
    }
    public function framebufferRenderbuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.framebufferRenderbuffer");
    }
    public function framebufferTexture2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.framebufferTexture2D");
    }
    public function framebufferTextureLayer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.framebufferTextureLayer");
    }
    public function frontFace():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.frontFace");
    }
    public function generateMipmap():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.generateMipmap");
    }
    public function getActiveAttrib():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveAttrib");
    }
    public function getActiveUniform():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniform");
    }
    public function getActiveUniformBlockName():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniformBlockName");
    }
    public function getActiveUniformBlockParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniformBlockParameter");
    }
    public function getActiveUniformBlocki():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniformBlocki");
    }
    public function getActiveUniformBlockiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniformBlockiv");
    }
    public function getActiveUniforms():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniforms");
    }
    public function getActiveUniformsiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getActiveUniformsiv");
    }
    public function getAttachedShaders():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getAttachedShaders");
    }
    public function getAttribLocation():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getAttribLocation");
    }
    public function getBoolean():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBoolean");
    }
    public function getBooleanv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBooleanv");
    }
    public function getBufferParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBufferParameter");
    }
    public function getBufferParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBufferParameteri");
    }
    public function getBufferParameteri64v():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBufferParameteri64v");
    }
    public function getBufferParameteriv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBufferParameteriv");
    }
    public function getBufferPointerv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBufferPointerv");
    }
    public function getBufferSubData():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getBufferSubData");
    }
    public function getContextAttributes():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getContextAttributes");
    }
    public function getError():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getError");
    }
    public function getExtension():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getExtension");
    }
    public function getFloat():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getFloat");
    }
    public function getFloatv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getFloatv");
    }
    public function getFragDataLocation():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getFragDataLocation");
    }
    public function getFramebufferAttachmentParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getFramebufferAttachmentParameter");
    }
    public function getFramebufferAttachmentParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getFramebufferAttachmentParameteri");
    }
    public function getFramebufferAttachmentParameteriv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getFramebufferAttachmentParameteriv");
    }
    public function getIndexedParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getIndexedParameter");
    }
    public function getInteger():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInteger");
    }
    public function getInteger64():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInteger64");
    }
    public function getInteger64i():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInteger64i");
    }
    public function getInteger64i_v():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInteger64i_v");
    }
    public function getInteger64v():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInteger64v");
    }
    public function getIntegeri_v():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getIntegeri_v");
    }
    public function getIntegerv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getIntegerv");
    }
    public function getInternalformatParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInternalformatParameter");
    }
    public function getInternalformati():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInternalformati");
    }
    public function getInternalformativ():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getInternalformativ");
    }
    public function getParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getParameter");
    }
    public function getProgramBinary():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getProgramBinary");
    }
    public function getProgramInfoLog():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getProgramInfoLog");
    }
    public function getProgramParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getProgramParameter");
    }
    public function getProgrami():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getProgrami");
    }
    public function getProgramiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getProgramiv");
    }
    public function getQuery():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getQuery");
    }
    public function getQueryObjectui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getQueryObjectui");
    }
    public function getQueryObjectuiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getQueryObjectuiv");
    }
    public function getQueryParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getQueryParameter");
    }
    public function getQueryi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getQueryi");
    }
    public function getQueryiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getQueryiv");
    }
    public function getRenderbufferParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getRenderbufferParameter");
    }
    public function getRenderbufferParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getRenderbufferParameteri");
    }
    public function getRenderbufferParameteriv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getRenderbufferParameteriv");
    }
    public function getSamplerParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSamplerParameter");
    }
    public function getSamplerParameterf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSamplerParameterf");
    }
    public function getSamplerParameterfv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSamplerParameterfv");
    }
    public function getSamplerParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSamplerParameteri");
    }
    public function getSamplerParameteriv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSamplerParameteriv");
    }
    public function getShaderInfoLog():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getShaderInfoLog");
    }
    public function getShaderParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getShaderParameter");
    }
    public function getShaderPrecisionFormat():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getShaderPrecisionFormat");
    }
    public function getShaderSource():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getShaderSource");
    }
    public function getShaderi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getShaderi");
    }
    public function getShaderiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getShaderiv");
    }
    public function getString():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getString");
    }
    public function getStringi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getStringi");
    }
    public function getSupportedExtensions():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSupportedExtensions");
    }
    public function getSyncParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSyncParameter");
    }
    public function getSyncParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSyncParameteri");
    }
    public function getSyncParameteriv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getSyncParameteriv");
    }
    public function getTexParameter():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getTexParameter");
    }
    public function getTexParameterf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getTexParameterf");
    }
    public function getTexParameterfv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getTexParameterfv");
    }
    public function getTexParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getTexParameteri");
    }
    public function getTexParameteriv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getTexParameteriv");
    }
    public function getTransformFeedbackVarying():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getTransformFeedbackVarying");
    }
    public function getUniform():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniform");
    }
    public function getUniformBlockIndex():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformBlockIndex");
    }
    public function getUniformIndices():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformIndices");
    }
    public function getUniformLocation():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformLocation");
    }
    public function getUniformf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformf");
    }
    public function getUniformfv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformfv");
    }
    public function getUniformi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformi");
    }
    public function getUniformiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformiv");
    }
    public function getUniformui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformui");
    }
    public function getUniformuiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getUniformuiv");
    }
    public function getVertexAttrib():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttrib");
    }
    public function getVertexAttribIi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribIi");
    }
    public function getVertexAttribIiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribIiv");
    }
    public function getVertexAttribIui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribIui");
    }
    public function getVertexAttribIuiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribIuiv");
    }
    public function getVertexAttribPointerv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribPointerv");
    }
    public function getVertexAttribf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribf");
    }
    public function getVertexAttribfv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribfv");
    }
    public function getVertexAttribi():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribi");
    }
    public function getVertexAttribiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.getVertexAttribiv");
    }
    public function hint():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.hint");
    }
    public function invalidateFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.invalidateFramebuffer");
    }
    public function invalidateSubFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.invalidateSubFramebuffer");
    }
    public function isBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isBuffer");
    }
    public function isContextLost():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isContextLost");
    }
    public function isEnabled():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isEnabled");
    }
    public function isFramebuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isFramebuffer");
    }
    public function isProgram():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isProgram");
    }
    public function isQuery():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isQuery");
    }
    public function isRenderbuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isRenderbuffer");
    }
    public function isSampler():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isSampler");
    }
    public function isShader():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isShader");
    }
    public function isSync():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isSync");
    }
    public function isTexture():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isTexture");
    }
    public function isTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isTransformFeedback");
    }
    public function isVertexArray():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.isVertexArray");
    }
    public function lineWidth():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.lineWidth");
    }
    public function linkProgram():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.linkProgram");
    }
    public function mapBufferRange():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.mapBufferRange");
    }
    public function pauseTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.pauseTransformFeedback");
    }
    public function pixelStorei():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.pixelStorei");
    }
    public function polygonOffset():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.polygonOffset");
    }
    public function programBinary():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.programBinary");
    }
    public function programParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.programParameteri");
    }
    public function readBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.readBuffer");
    }
    public function readPixels():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.readPixels");
    }
    public function releaseShaderCompiler():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.releaseShaderCompiler");
    }
    public function renderbufferStorage():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.renderbufferStorage");
    }
    public function renderbufferStorageMultisample():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.renderbufferStorageMultisample");
    }
    public function resumeTransformFeedback():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.resumeTransformFeedback");
    }
    public function sampleCoverage():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.sampleCoverage");
    }
    public function samplerParameterf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.samplerParameterf");
    }
    public function samplerParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.samplerParameteri");
    }
    public function scissor():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.scissor");
    }
    public function shaderBinary():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.shaderBinary");
    }
    public function shaderSource():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.shaderSource");
    }
    public function stencilFunc():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.stencilFunc");
    }
    public function stencilFuncSeparate():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.stencilFuncSeparate");
    }
    public function stencilMask():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.stencilMask");
    }
    public function stencilMaskSeparate():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.stencilMaskSeparate");
    }
    public function stencilOp():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.stencilOp");
    }
    public function stencilOpSeparate():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.stencilOpSeparate");
    }
    public function texImage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texImage2D");
    }
    public function texImage3D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texImage3D");
    }
    public function texParameterf():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texParameterf");
    }
    public function texParameteri():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texParameteri");
    }
    public function texStorage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texStorage2D");
    }
    public function texStorage3D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texStorage3D");
    }
    public function texSubImage2D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texSubImage2D");
    }
    public function texSubImage3D():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.texSubImage3D");
    }
    public function transformFeedbackVaryings():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.transformFeedbackVaryings");
    }
    public function uniform1f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform1f");
    }
    public function uniform1fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform1fv");
    }
    public function uniform1i():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform1i");
    }
    public function uniform1iv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform1iv");
    }
    public function uniform1ui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform1ui");
    }
    public function uniform1uiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform1uiv");
    }
    public function uniform2f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform2f");
    }
    public function uniform2fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform2fv");
    }
    public function uniform2i():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform2i");
    }
    public function uniform2iv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform2iv");
    }
    public function uniform2ui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform2ui");
    }
    public function uniform2uiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform2uiv");
    }
    public function uniform3f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform3f");
    }
    public function uniform3fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform3fv");
    }
    public function uniform3i():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform3i");
    }
    public function uniform3iv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform3iv");
    }
    public function uniform3ui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform3ui");
    }
    public function uniform3uiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform3uiv");
    }
    public function uniform4f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform4f");
    }
    public function uniform4fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform4fv");
    }
    public function uniform4i():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform4i");
    }
    public function uniform4iv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform4iv");
    }
    public function uniform4ui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform4ui");
    }
    public function uniform4uiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniform4uiv");
    }
    public function uniformBlockBinding():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformBlockBinding");
    }
    public function uniformMatrix2fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix2fv");
    }
    public function uniformMatrix2x3fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix2x3fv");
    }
    public function uniformMatrix2x4fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix2x4fv");
    }
    public function uniformMatrix3fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix3fv");
    }
    public function uniformMatrix3x2fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix3x2fv");
    }
    public function uniformMatrix3x4fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix3x4fv");
    }
    public function uniformMatrix4fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix4fv");
    }
    public function uniformMatrix4x2fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix4x2fv");
    }
    public function uniformMatrix4x3fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.uniformMatrix4x3fv");
    }
    public function unmapBuffer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.unmapBuffer");
    }
    public function useProgram():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.useProgram");
    }
    public function validateProgram():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.validateProgram");
    }
    public function vertexAttrib1f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib1f");
    }
    public function vertexAttrib1fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib1fv");
    }
    public function vertexAttrib2f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib2f");
    }
    public function vertexAttrib2fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib2fv");
    }
    public function vertexAttrib3f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib3f");
    }
    public function vertexAttrib3fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib3fv");
    }
    public function vertexAttrib4f():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib4f");
    }
    public function vertexAttrib4fv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttrib4fv");
    }
    public function vertexAttribDivisor():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribDivisor");
    }
    public function vertexAttribI4i():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribI4i");
    }
    public function vertexAttribI4iv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribI4iv");
    }
    public function vertexAttribI4ui():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribI4ui");
    }
    public function vertexAttribI4uiv():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribI4uiv");
    }
    public function vertexAttribIPointer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribIPointer");
    }
    public function vertexAttribPointer():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.vertexAttribPointer");
    }
    public function viewport():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.viewport");
    }
    public function waitSync():Dynamic {
        throw new haxe.Exception("TODO lime.graphics.opengl.GL.waitSync");
    }
}
