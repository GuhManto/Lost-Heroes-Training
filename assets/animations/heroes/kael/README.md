# Kael R2 · reconstrução local

Use apenas a revisão aprovada de `hero_001`. A origem é `Heroes/Kael/Acabamento_R2/` do acervo externo. Trabalhe em cópias e preserve as fontes.

| Recurso | Uso |
|---|---|
| [Blender](../../../blender/heroes/kael/Kael_R2.blend) | Fonte editável com atlas empacotado. A imagem interna conserva o nome da R1 e os mesmos bytes do PNG aprovado |
| [GLB visual](../../../exports/heroes/kael/Kael_R2.glb) e [atlas](../../../textures/heroes/kael/Kael_R2.png) | Geometria em repouso e textura de cor |
| [GLB animado](../../../exports/heroes/kael/Kael_R2_Motion.glb) e [FBX animado](../../../exports/heroes/kael/Kael_R2_Motion.fbx) | Referência de movimento rígido por objeto |
| [Poses](Kael_R2.json) | Valores reproduzidos em StarterPlayer/StarterPlayerScripts/KaelPose no [projeto](../../../../LostHeroesTraining.rbxlx) |

## Recuperar geometria e montagem

1. Abra o Blender e confira 10 malhas, 5.460 triângulos, um material e atlas 512 × 512. Se faltar a imagem, religue o PNG preservando UVs. Prefira o GLB visual para recuperar malhas. Os arquivos Motion contêm também movimento.
2. No Sandbox existente, em trabalho autorizado, importe localmente com upload desmarcado. Interrompa se houver exigência de envio permanente. Compare por nome, dimensões e aparência. IDs locais podem mudar. Normalize o nome de importação `K_Sheath_R1` para `K_Sheath` quando presente.
3. Use uma cópia de ServerStorage/HeroModels/Kael como gabarito de rig, pivôs e juntas. Conserve Humanoid R6, HumanoidRootPart, seis motores corporais, C0/C1 e Grip no Right Arm. Se faltarem recursos, transfira a geometria das peças recém-importadas às homônimas com ApplyMesh e confira a textura de cada uma. Preserve Size, CFrame e ligações. Na montagem original, a transformação local é a da peça relativa ao pivô importado, pré-multiplicada por uma rotação de 180° em Y. Não repita a rotação em peças já alinhadas.
4. Ligue K_Head e K_Hair a Head, K_Coat e K_Sheath a Torso, K_Pauldron a Left Arm e os pares K_ArmL/R e K_LegL/R aos respectivos membros. Use nove WeldConstraints. K_Sword é Part1 de Grip. Mantenha malhas sem massa, sem ancoragem, colisão, consulta ou toque. Preserve a física do rig e o grupo HeroFollowers em execução.
5. Confira em repouso cerca de 4,029 × 5,477 × 3,737 studs. Inspecione rosto, coroa, têmporas e bainha de todos os lados. Verifique conexões e interseções em movimento, remova cópias de ensaio e confira novamente após reabrir. A disponibilidade em outra máquina permanece pendente.

## Reproduzir movimento

A linha do tempo no Blender usa 30 fps. Intervalos do piloto R2 em quadros — Idle 6–78, CombatIdle 86–129, Attack 137–156, HitReaction 164–175, Defeat 183–215, Walk 223–248 e Run 256–273.

Cada entrada JSON contém duração em segundos, repetição e quadros equidistantes. Para recompor a tabela local de KaelPose, associe esses três valores a `duration`, `loop` e `frames`. As colunas de cada quadro, numeradas a partir de 1, têm a seguinte ordem.

| Colunas | Transformação |
|---|---|
| 1–3 | RootJoint XYZ |
| 4–5 | Neck XY |
| 6–8 | Right Shoulder XYZ |
| 9–10 | Left Shoulder XZ |
| 11–12 | Right Hip X e Left Hip X |
| 13 | Grip X |
| 14 | Deslocamento Y da raiz em studs antes da rotação |

Converta graus para radianos e mantenha eixos omitidos em zero. KaelPose.sample interpola com `h²(3−2h)`. HeroGait chama KaelPose.step em PreSimulation. A fase de contato de Attack é 0,32 s com sustentação de 0,065 s após LastStrike. O módulo contém os dados para execução local por Motor6D. O jogo dispensa leitura de arquivos externos, importação de clipes e publicação de animações.
