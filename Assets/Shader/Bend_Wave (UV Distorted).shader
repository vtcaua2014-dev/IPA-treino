Shader "Bend/Wave (UV Distorted)" {
	Properties {
		_MainTex ("Base (RGB)", 2D) = "white" {}
		_Color ("Color (RGBA)", Vector) = (1,1,1,1)
		_AmplitudeX ("Amplitude X", Float) = 0.5
		_AmplitudeZ ("Amplitude Z", Float) = 0.1
		_FrequenceyX ("Frequencey X", Float) = 2
		_FrequenceyZ ("Frequencey Z", Float) = 2
		_SpeedX ("Speed X", Float) = 2
		_SpeedZ ("Speed Z", Float) = 2
		_ScrollSpeed ("Scroll speed (xy)", Vector) = (1,1,0,0)
		_xDistortionAplitude ("X Scroll Distortion Aplitude", Float) = 0.01
		_xDistortionFrequency ("X Scroll Distortion Frequency", Float) = 0.01
		_xDistortionSpeed ("X Scroll Distortion Speed", Float) = 0.01
		_xWaveYDistortionAplitude ("X Wave Y Distortion Aplitude", Float) = 0.01
		_xWaveYDistortionFrequency ("X Wave Y Distortion Frequency", Float) = 20
		_xWaveYDistortionSpeed ("X Wave Y Distortion Speed", Float) = 2
		_xWaveYDistortionStart ("X Wave Y Distortion Start", Float) = 0.5
		_xWaveYDistortionPosFactor ("X Wave Y Distortion Pos Factor", Float) = 0.4
		_yDistortionAplitude ("Y Scroll Distortion Aplitude", Float) = 0.4
		_yDistortionFrequency ("Y Scroll Distortion Frequency", Float) = 0.01
		_yDistortionSpeed ("Y Scroll Distortion Speed", Float) = 0.01
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200

		Pass
		{
			HLSLPROGRAM
			#pragma vertex vert
			#pragma fragment frag

			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;
			float4 _MainTex_ST;

			struct Vertex_Stage_Input
			{
				float4 pos : POSITION;
				float2 uv : TEXCOORD0;
			};

			struct Vertex_Stage_Output
			{
				float2 uv : TEXCOORD0;
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.uv = (input.uv.xy * _MainTex_ST.xy) + _MainTex_ST.zw;
				output.pos = mul(unity_MatrixVP, mul(unity_ObjectToWorld, input.pos));
				return output;
			}

			Texture2D<float4> _MainTex;
			SamplerState sampler_MainTex;
			float4 _Color;

			struct Fragment_Stage_Input
			{
				float2 uv : TEXCOORD0;
			};

			float4 frag(Fragment_Stage_Input input) : SV_TARGET
			{
				return _MainTex.Sample(sampler_MainTex, input.uv.xy) * _Color;
			}

			ENDHLSL
		}
	}
}