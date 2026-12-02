# IPA Treino

**Request by:** lxur4.77  
**Made by:** player14sbs

## About

Zurich Train Map / Racha Cuca e Trens em Movimento.

- **App:** IPA file (iOS target planned)
- **Build:** Unity Build Automation (UBA)

## Current project status

The repository is being prepared from an AssetRipper export of the SurfVT14 WebGL build. The export is based on Unity **2022.3.62f3** and includes Unity assets, scenes, prefabs, textures, meshes, animations, audio, localization resources, Packages, and ProjectSettings.

The Extra 2 training route was identified in IL2CPP metadata as `TrainingSettings.Extra2Route`. Training prefabs and localization entries have been extracted. The route's serialized references still need recovery and validation before an iOS bundle or IPA can be considered build-ready.

No IPA or iOS AssetBundle has been produced yet. UBA setup will also need the appropriate Apple signing certificate and provisioning profile if the build target requires signing.
