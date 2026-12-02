Shader "Custom/Distorted/Planar Projected Noise Overlay" {
	Properties {
		_MainTex ("Base (RGB)", 2D) = "white" {}
		_MaskTex ("Base Noise Mask (R)", 2D) = "white" {}
		_NoiseTex ("Noise (RGB)", 2D) = "white" {}
		_OverlayMultiplier ("Overlay Multiplier", Range(0.001, 5)) = 1
		_OverlayTranslationSpeedNoise0 ("Overlay Translation Speed U-Direction (Noise 0)", Float) = 1
		_OverlayTranslationSpeedNoise1 ("Overlay Translation Speed V-Direction (Noise 1)", Float) = 1
		_OverlayNoiseTexScale ("Overlay Noise Texture Scale", Float) = 1
		_EllipsePos ("Ellipse Position", Vector) = (0,0,0,1)
		_EllipseRadiiAndAngles ("Ellipse Radii (x,y) and (Sin of Angle (z) Cos of Angle (w) Do NOT touch)", Vector) = (0,-1,0,1)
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

			struct Fragment_Stage_Input
			{
				float2 uv : TEXCOORD0;
			};

			float4 frag(Fragment_Stage_Input input) : SV_TARGET
			{
				return _MainTex.Sample(sampler_MainTex, input.uv.xy);
			}

			ENDHLSL
		}
	}
}