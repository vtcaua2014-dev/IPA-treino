Shader "SYBO/Bend/Combined" {
	Properties {
		[Header(Flags for what is enabled in the shader)] [Toggle(VERTEX_COLORS_ENABLED)] _HasVertexColors ("Vertex Colors Enabled", Float) = 0
		[Toggle(DISPLACEMENT_ENABLED)] _HasDisplacement ("Displacement Enabled", Float) = 0
		[Toggle(REFLECTIONS_ENABLED)] _HasReflections ("Reflections Enabled", Float) = 0
		[Toggle(TINT_ENABLED)] _HasTint ("Tint Enabled", Float) = 0
		[Toggle(SCROLL_ENABLED)] _HasScroll ("Scroll Enabled", Float) = 0
		[Toggle(FOG_MULTIPLIER_ENABLED)] _HasFogMultiplier ("Fog Multiplier Enabled", Float) = 0
		[Toggle(ALTERNATE_COLORS_ENABLED)] _HasAlternateColors ("Alternative Colors Enabled", Float) = 0
		[Toggle(OFFSET_ENABLED)] _HasOffset ("Texture Offset Enabled", Float) = 0
		[Toggle(MULTIPLIER_ENABLED)] _HasMultiplier ("Multiplier Enabled", Float) = 0
		[Toggle(RIM_ENABLED)] _HasRim ("Rim Enabled", Float) = 0
		[KeywordEnum(Off, Alpha, Additive_Screen, Multiply)] FADE_MODE ("Fade mode", Float) = 0
		[Space(25)] [Header(Texture parameters)] _MainTex ("Texture", 2D) = "white" {}
		[NoScaleOffset] _AlternateTex ("Texture", 2D) = "white" {}
		[Header(Multiplier parameters)] _FogMultiplier ("FogMultiplier", Range(0, 2)) = 0
		_Multiplier ("ColorMultiplier", Float) = 1
		[Header(Rim parameters)] _RimAmount ("Rim Amount", Float) = 1.5
		_RimPower ("Rim Power", Float) = 2.75
		_RimColor ("Rim Color", Vector) = (1,1,1,1)
		[Header(Misc parameters)] _Color ("Tint", Vector) = (1,1,1,1)
		_Displacement ("Displacement", Float) = 0
		_ScrollSpeed ("Scroll Speed", Vector) = (0,0,0,0)
		[Header(Reflection parameters)] [NoScaleOffset] _RefCube ("Reflection Cubemap", Cube) = "white" {}
		[NoScaleOffset] _AlternateRef ("Alternate Reflection Cubemap", Cube) = "white" {}
		_RefColor ("Reflection Color", Vector) = (1,1,1,1)
		_AlternateRefColor ("Alternate Reflection Color", Vector) = (1,1,1,1)
		_RefDir ("Reflection Direction", Vector) = (1,0,0,1)
		[Space(25)] [Header(Blendmodes)] [Enum(UnityEngine.Rendering.BlendMode)] _SrcMode ("SrcMode", Float) = 1
		[Enum(UnityEngine.Rendering.BlendMode)] _DstMode ("DstMode", Float) = 0
		[Enum(UnityEngine.Rendering.CullMode)] _CullMode ("Cull Mode", Float) = 2
		[Enum(Off,0,On,1)] _ZWrite ("Depth Write", Float) = 1
		[Enum(Less,0,Greater,1,LEqual,2,GEqual,3,Equal,4,NotEqual,5,Always,6)] _ZTest ("Depth Test", Float) = 2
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