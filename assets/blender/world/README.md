# Vale · Kit ambiental da 09A.1

Na R1, a direção e a composição foram aprovadas. Consulte o [complemento físico do manifesto](../../exports/world/Vale.collision.json) para as 40 peças. Os proxies estão no arquivo Roblox, nas pastas Collision. Preserve as âncoras das cópias ao reimportar e recalcule os apoios se a escala ou o pivô mudar. O campo collide do manifesto original descreve apenas a malha visual.

Candidato à revisão humana. O [arquivo editável](Vale.blend) reúne as famílias em uma cena com 40 objetos independentes. O [GLB](../../exports/world/Vale.glb) conserva essa separação. O [manifesto](../../exports/world/Vale.json) usa eixos Blender XYZ, em unidades equivalentes a studs. Cada peça usa uma MeshPart ancorada, sem colisão, toque ou consulta, um material Vale e o mesmo [atlas](../../textures/world/Vale.png) de 128 × 192 incorporado. As dimensões abaixo são da base antes das variações de escala. As cópias correspondem ao XML salvo.

## Reconstrução local

1. Preserve a versão avaliada. Trabalhe em cópia da árvore assets. Abra a cena LHT_09A1 no Blender 5.3.1 para editar as malhas ou rode [rebuild.py](rebuild.py) com Blender em arquivo limpo para gerar a biblioteca, atlas se ausente, manifesto e GLB. O script sobrescreve esses produtos na cópia. A semente é 93. Na biblioteca gerada, selecione LHT_09A1 e salve como arquivo de trabalho. A versão entregue já abre nessa cena.
2. No importador 3D do Studio, escolha o GLB com os 40 nós, modelo único e upload desmarcado a cada operação. Confira nomes, imagem e tamanhos. Na máquina de teste os eixos do centro local passaram de (x,y,z) para (x,z,−y) após compensar 180° em Y na orientação da malha. O pivô das cópias guarda a âncora de montagem. Confira primeiro Hearth de frente e a altura do barril em pé.
3. Se as referências locais expirarem, use as cópias existentes em World como gabarito por nome. Para cada cópia, transfira Size, CFrame, PivotOffset, cor, sombra e flags de física para a peça correspondente reimportada. Mantenha o mesmo pai, painéis com SurfaceGui, colisores invisíveis e terreno. Compare antes de retirar cada visual substituído. Remova o conjunto de importação solto. Salve e reabra localmente, teste as rotas e compare com [o mapa](../../../docs/WORLD_09A.md).

## Orçamentos experimentais

Metas de triângulos para revisão do kit. Cada linha agrupa peças por função, incluindo variações e módulos complementares. Os totais são 28746 vértices de modelagem e 47.096 triângulos na fonte. As 1.515 cópias equivalem a 769.216 triângulos antes de recorte, oclusão e simplificação. A divisão de vértices nas UVs pode elevar o número de vértices no renderizador.

| Família | Uso na ordem das peças | Bases | Meta por peça | Maior peça |
|---|---|---:|---:|---:|
| Casas | Casas com variação de telhado, fachada e altura | 4 | 4500 | 4292 |
| Árvores | Copas e troncos de vila, floresta e cristas | 4 | 1500 | 1432 |
| Pedras | Musgo, afloramento terroso, encosta e cascalho | 4 | 500 | 480 |
| Sub-bosque | Samambaias, tufos, cogumelos e canteiros | 4 | 850 | 828 |
| Madeira caída | Tronco caído e toco com raízes | 2 | 400 | 344 |
| Piso | Calçamento circular e bordas dos caminhos | 2 | 4200 | 4140 |
| Marcos | Fonte, invocação e banca | 3 | 3200 | 3112 |
| Travessia | Ponte e arco de entrada da mata | 2 | 2400 | 2288 |
| Ruínas | Coluna, muralha, degraus, cristais e arco | 5 | 700 | 664 |
| Reserva | Portão fechado | 1 | 2000 | 1892 |
| Mobiliário | Banco, placa, flâmula, poste, barril e caixa | 6 | 350 | 288 |
| Treino | Cerca, cavalete de lanças e alvos | 3 | 750 | 736 |

## Inventário de montagem

| Peça | Grupo | Vértices | Triângulos | L × P × A | Cópias |
|---|---|---:|---:|---|---:|
| Hearth | Casas | 2572 | 4172 | 24.55 × 20.80 × 19.78 | 2 |
| Gable | Casas | 2652 | 4292 | 24.59 × 20.80 × 22.79 | 2 |
| Smithy | Casas | 2612 | 4240 | 24.49 × 21.85 × 17.39 | 2 |
| Lodge | Casas | 2652 | 4292 | 24.55 × 20.80 × 20.78 | 1 |
| Linden | Árvores | 568 | 992 | 15.27 × 14.67 × 21.88 | 55 |
| Fir | Árvores | 568 | 992 | 14.37 × 12.68 × 27.63 | 48 |
| Birch | Árvores | 568 | 992 | 15.79 × 13.56 × 20.89 | 51 |
| Elder | Árvores | 816 | 1432 | 19.22 × 18.86 × 21.52 | 21 |
| Shale | Pedras | 156 | 288 | 8.58 × 8.83 × 5.14 | 209 |
| Ochre | Pedras | 84 | 156 | 11.63 × 7.66 × 7.67 | 16 |
| Ridge | Pedras | 260 | 480 | 10.33 × 8.63 × 11.49 | 176 |
| Pebbles | Pedras | 180 | 324 | 6.51 × 2.89 × 0.70 | 57 |
| Fern | Sub-bosque | 480 | 640 | 4.03 × 2.87 × 1.72 | 100 |
| Grass | Sub-bosque | 72 | 96 | 4.39 × 3.23 × 1.66 | 391 |
| Caps | Sub-bosque | 220 | 368 | 5.44 × 3.01 × 1.88 | 62 |
| Bloom | Sub-bosque | 528 | 828 | 4.93 × 3.87 × 2.80 | 118 |
| Log | Madeira caída | 192 | 344 | 8.09 × 2.49 × 3.47 | 13 |
| Stump | Madeira caída | 138 | 240 | 4.28 × 4.28 × 2.82 | 13 |
| Piazza | Piso | 2760 | 4140 | 48.69 × 48.70 × 0.17 | 1 |
| Verge | Piso | 720 | 1296 | 12.29 × 11.40 × 0.13 | 94 |
| Spring | Marcos | 1012 | 1720 | 14.00 × 14.00 × 8.90 | 1 |
| Orrery | Marcos | 1240 | 1992 | 22.95 × 22.95 × 16.00 | 1 |
| Produce | Marcos | 1880 | 3112 | 17.47 × 11.84 × 10.34 | 1 |
| Bridge | Travessia | 1360 | 2288 | 25.14 × 32.40 × 7.36 | 1 |
| Crossing | Travessia | 528 | 832 | 34.00 × 6.00 × 17.09 | 1 |
| Relic | Ruínas | 372 | 664 | 6.00 × 6.00 × 10.85 | 13 |
| Rampart | Ruínas | 368 | 612 | 17.67 × 4.29 × 8.18 | 1 |
| Steps | Ruínas | 128 | 192 | 11.97 × 5.74 × 2.21 | 1 |
| Vein | Ruínas | 180 | 300 | 4.15 × 3.21 × 6.81 | 6 |
| Archivolt | Ruínas | 316 | 480 | 21.34 × 5.88 × 10.65 | 1 |
| Seal | Reserva | 1152 | 1892 | 21.34 × 6.27 × 21.68 | 1 |
| Seat | Mobiliário | 104 | 156 | 6.00 × 3.04 × 3.55 | 4 |
| Plaque | Mobiliário | 104 | 172 | 12.75 × 1.08 × 7.53 | 5 |
| Pennon | Mobiliário | 104 | 164 | 4.81 × 1.22 × 13.25 | 9 |
| Lamp | Mobiliário | 168 | 288 | 2.65 × 2.65 × 12.03 | 8 |
| Cask | Mobiliário | 156 | 280 | 2.74 × 2.74 × 3.06 | 9 |
| Case | Mobiliário | 88 | 132 | 3.10 × 3.53 × 3.00 | 9 |
| Fence | Treino | 80 | 136 | 9.22 × 1.22 × 4.54 | 8 |
| Arms | Treino | 208 | 344 | 9.22 × 1.48 × 8.69 | 1 |
| Archery | Treino | 400 | 736 | 9.22 × 1.33 × 5.46 | 2 |

