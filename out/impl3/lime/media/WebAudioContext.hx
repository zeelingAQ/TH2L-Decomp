package lime.media;
// 移植 v2：字段来自成员表；方法体优先官方源码库（psych/flixel/lime）同名方法，其余占位。

class WebAudioContext {

    public function createAnalyser():Dynamic /*AnalyserNode*/
    	{
    		return null;
    	}
    public function createBiquadFilter():Dynamic /*BiquadFilterNode*/
    	{
    		return null;
    	}
    public function createBuffer(buffer:Dynamic /*js.html.ArrayBuffer*/, mixToMono:Bool):Dynamic /*AudioBuffer*/
    	{
    		return null;
    	}
    public function createBufferSource():Dynamic /*AudioBufferSourceNode*/
    	{
    		return null;
    	}
    public function createChannelMerger(?numberOfInputs:Int):Dynamic /*ChannelMergerNode*/
    	{
    		return null;
    	}
    public function createChannelSplitter(?numberOfOutputs:Int):Dynamic /*ChannelSplitterNode*/
    	{
    		return null;
    	}
    public function createConvolver():Dynamic /*ConvolverNode*/
    	{
    		return null;
    	}
    public function createDelay(?maxDelayTime:Float):Dynamic /*DelayNode*/
    	{
    		return null;
    	}
    public function createDynamicsCompressor():Dynamic /*DynamicsCompressorNode*/
    	{
    		return null;
    	}
    public function createGain():Dynamic /*GainNode*/
    	{
    		return null;
    	}
    public function createMediaElementSource(mediaElement:Dynamic /*js.html.MediaElement*/):Dynamic /*MediaElementAudioSourceNode*/
    	{
    		return null;
    	}
    public function createMediaStreamSource(mediaStream:Dynamic /*js.html.rtc.MediaStream*/):Dynamic /*MediaStreamAudioSourceNode*/
    	{
    		return null;
    	}
    public function createOscillator():Dynamic /*OscillatorNode*/
    	{
    		return null;
    	}
    public function createPanner():Dynamic /*PannerNode*/
    	{
    		return null;
    	}
    public function createScriptProcessor(bufferSize:Int, ?numberOfInputChannels:Int, ?numberOfOutputChannels:Int):Dynamic /*ScriptProcessorNode*/
    	{
    		return null;
    	}
    public function createWaveShaper():Dynamic /*WaveShaperNode*/
    	{
    		return null;
    	}
    public function createWaveTable(real:Dynamic /*js.html.Float32Array*/, imag:Dynamic /*js.html.Float32Array*/):Dynamic /*WaveTable*/
    	{
    		return null;
    	}
    public function decodeAudioData(audioData:Dynamic /*js.html.ArrayBuffer*/, successCallback:Dynamic /*AudioBufferCallback*/,
    		?errorCallback:Dynamic /*AudioBufferCallback*/):Void {}
    public function new():Dynamic {
        throw new haxe.Exception("TODO lime.media.WebAudioContext.new");
    }
    public function resume():Dynamic {
        throw new haxe.Exception("TODO lime.media.WebAudioContext.resume");
    }
    public function startRendering():Dynamic {
        throw new haxe.Exception("TODO lime.media.WebAudioContext.startRendering");
    }
}
