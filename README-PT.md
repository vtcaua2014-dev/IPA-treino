# Extra 2 — pacote de migração

Este diretório reúne os artefatos recuperáveis relacionados ao sistema de treino da build WebGL `ssrandomkzn`.

## Conteúdo

- `Assets/GameObject`: 24 prefabs de treino e seus 24 arquivos `.meta`.
- `Assets/Localization`: traduções que contêm `SETTINGS_TRAINING_EXTRA_2`.
- `RecoveredAssemblies/Assembly-CSharp.dll`: assembly reconstruído com Cpp2IL a partir do WASM e do metadata IL2CPP.
- `Evidence-global-metadata.dat`: metadata original usado para confirmar `TrainingSettings.Extra2Route`.

## O que foi confirmado

- Unity: `2022.3.62f3`.
- Classe: `TrainingSettings`.
- Campo serializado: `Extra2Route`.
- Chave de interface: `SETTINGS_TRAINING_EXTRA_2`.
- O arquivo original não foi modificado.

## Limitação importante

O DATA WebGL não identifica, sozinho, um subconjunto autônomo que possa ser copiado para iOS. Os prefabs deste pacote são os candidatos de treino recuperados. A ligação exata entre `Extra2Route` e cada dependência precisa ser reconstituída no projeto Unity e validada em execução.

## Uso em IPA

Não coloque `ssrandomkzn.data`, `data.unity3d` ou arquivos `.unityweb` diretamente dentro de um IPA: eles são artefatos WebGL e não são um AssetBundle iOS compatível.

Para iOS, importe estes assets e as dependências em Unity `2022.3.62f3`, restaure as referências e scripts, compile um AssetBundle para iOS ou gere uma nova build Xcode/iOS, assine o aplicativo novamente e valide em aparelho. O aplicativo também precisa ter código capaz de carregar o novo bundle.

