# Direção artística de Lost Heroes Training

O responsável pelo projeto aprovou a direção visual abaixo. A Etapa 08.5D.1 registra essas decisões. A aprovação de cada desenho e a validação técnica dos modelos continuam separadas.

## Personagens

Use o estilo Roblox estilizado, com as proporções características da plataforma. Dê a cada herói uma combinação própria de rosto, cabelo, roupa, arma e acessórios. Evite personagens genéricos ou tão parecidos que só a cor permita distingui-los. Chibi, fotorrealismo e pixel art não são padrões obrigatórios.

Dois heróis da mesma classe, subclasse, raridade ou elemento podem ter aparências completamente diferentes. Nenhuma dessas categorias impõe arma, vestimenta ou uniforme. Heróis comuns também devem ser atraentes e memoráveis.

### Armas e armaduras

Nos equipamentos iniciais, predomina a fantasia medieval clássica. Varie as peças de acordo com a identidade de cada personagem. O acabamento pode ganhar complexidade conforme a raridade e a evolução. Formas avançadas podem incluir cristais, runas, ornamentos e detalhes elementais. Use elementos arcanos quando fizerem sentido para a história e a identidade do herói.

### Continuidade na evolução visual

A evolução deve reforçar a identidade do herói. Ao comparar duas formas, confira se o jogador reconhece o mesmo personagem pelo rosto, cabelo, silhueta, conceito da vestimenta, conceito da arma, identidade cromática e personalidade visual.

Armaduras aprimoradas, adornos, efeitos elementais e variações de animação podem enriquecer essa base. Um bom teste de revisão é comparar as silhuetas à distância da câmera de jogo e depois conferir rosto, cabelo e equipamento de perto. A diretriz visual não define mecânicas, requisitos, número de estágios ou custos de evolução.

## Cenários, paleta e atmosfera

Construa cenários low-poly estilizados, com detalhamento moderado, cores agradáveis e construções personalizadas. Concentre detalhes nos pontos de interesse. Simplifique elementos repetidos quando isso melhorar a leitura das rotas ou o desempenho mobile. Evite tanto espaços vazios de referências quanto ornamentos sem função visual.

### Referência permanente de qualidade ambiental

O padrão oficial é **low-poly estilizado com detalhamento moderado**. Evite o minimalismo de volumes genéricos, a repetição mecânica e a busca de fotorrealismo. As imagens indicadas pelo responsável orientam a qualidade e a composição. Crie interpretações próprias, sem reproduzir integralmente cenas, modelos ou layouts. Preserve as proporções dos personagens Roblox e a leitura das silhuetas em movimento.

| Ambiente | Direção para a futura produção artística | Reserva espacial no blockout |
|---|---|---|
| Florestas | Árvores facetadas com copas e alturas variadas, solo em diferentes níveis, flores, arbustos e vegetação diversa. Rochas irregulares, clareiras e caminhos naturais compostos em conjunto. | Deixar faixas livres junto às trilhas, variar grupos e preservar a visão das bifurcações. |
| Vilas | Arquitetura medieval estilizada, telhas representadas, vigas de madeira, portas e janelas próprias de cada construção. Caminhos de pedra, fontes, barris, bandeiras e pequenos objetos dão escala e variedade. | Reservar profundidade para beirais, fachadas e bancas. Manter livres saídas, encontros de ruas e o contorno da fonte. |
| Ruínas | Alvenaria estilizada com pedras irregulares, colunas e estruturas parcialmente destruídas. Integrar vegetação à arquitetura, cristais e elementos mágicos. | Alternar massas inteiras e quebradas, com passagens legíveis e espaço para a câmera. |
| Dungeons | Arquitetura temática, portões e pilares personalizados, luz atmosférica e decoração coerente com a região. Cristais, monumentos e estruturas mágicas criam marcos próprios. | Na 09A há somente uma reserva de acesso fechada. O interior e a iluminação temática dependem de outra autorização. |

Distribua o detalhe por distância de leitura. Priorize os marcos principais, varie módulos repetidos e concentre vegetação miúda longe da circulação. Verifique visibilidade, custo das sombras, materiais, triângulos e colisão em vistas densas e em telas pequenas. Os próximos modelos mais elaborados serão originais e poderão ser produzidos no Blender quando autorizados. Os volumes, cores, construções e nomes do [blockout](WORLD_09A.md) continuam provisórios.

Na vista de exploração, o jogador deve conseguir identificar o próximo marco e distinguir o caminho percorrível. Considere a câmera e a circulação dos acompanhantes. Avalie o custo das repetições na cena inteira, especialmente em vistas longas e telas pequenas.

Equilibre cores vibrantes com tons controlados para transmitir fantasia épica, aventura, esperança e mistério. Use iluminação estilizada apropriada a cada região. A atmosfera pode variar entre regiões e cada personagem pode ter sua própria paleta.

## Interface

Use menus inspirados em RPGs modernos de fantasia, com hierarquia de informações clara e ornamentação moderada. Durante a exploração, mantenha o HUD minimalista para preservar a visão do mundo. Verifique leitura e interação em computadores e dispositivos móveis. O posicionamento definitivo dos componentes permanece em aberto.

## Especificações e validações pendentes

- **08.5D.2** — Aprovada com ressalvas para experimentação local. Permanecem abertas a equivalência de materiais, a estabilidade como plataforma e a portabilidade externa.
- **08.5D.3** — [Piloto](#kael-no-sandbox) aprovado com ressalvas técnicas. Aparência R2 aprovada em definitivo.
- **08.5D.4** — [Kael R2 no projeto principal](#kael-r2-no-projeto-principal) aprovado com as ressalvas técnicas registradas.
- **Produção** — Orçamentos por categoria, desempenho em aparelhos físicos e disponibilidade das malhas em outros ambientes dependem de medições. O [roteiro](ROADMAP.md) registra o estado de cada subetapa.

## Procedimentos técnicos experimentais

Use referências autorizadas e modele conteúdo original. O Prisma da Maré permanece um estudo técnico, sem inclusão automática no catálogo oficial.

### Fluxo para trabalho autorizado

1. Inspecione a cena com Blender MCP. Preserve o original e trabalhe em uma versão editável .blend. Defina a dimensão desejada em studs e uma referência de escala do avatar.
2. Nomeie objetos e materiais de forma estável. Revise silhueta, orientação frontal, transformações, pivô de apoio ou articulação, normais externas, faces internas e geometria redundante. Confira UVs e texturas quando usadas.
3. Preserve o editável e exporte FBX e GLB separadamente. Registre versão, eixos, escala, contagens e materiais esperados. Não envie assets permanentemente sem aprovação.
4. Importe de fato no Studio em ambiente isolado. Use Roblox Studio MCP para inspecionar MeshParts, pivôs e dimensões em studs. Compare orientação, aparência sob iluminação equivalente, texturas e materiais com o original. Neon sozinho não ilumina efetivamente o entorno.
5. Separe malha visual e colisão simples quando adequado. Teste raios, quedas, passagem do avatar e navegação de acompanhantes. Verifique disponibilidade em outra máquina antes de concluir portabilidade.

### Orçamento por categoria

| Categoria | Como definir o orçamento de triângulos |
|---|---|
| Pequenos objetos repetidos | Dividir a verba da cena pela quantidade simultaneamente visível e simplificar detalhes distantes |
| Arquitetura e terreno modular | Medir trechos conectados, faces ocultas, peças repetidas e custo de colisores |
| Heróis e inimigos | Medir a equipe e inimigos simultâneos em animação, incluindo acessórios |
| Marcos e peças únicas | Reservar detalhe para a silhueta visível e medir o impacto na cena completa |

Antes de aprovar cada categoria, registrar triângulos por peça e por cena, malhas, materiais, memória de textura e tempo de quadro em dispositivo móvel. Comparar versões no mesmo enquadramento. Não há teto universal aprovado.

## Evidência da Etapa 08.5A

Prisma da Maré teve 844 vértices, 1.504 triângulos, oito objetos de malha e seis materiais. O orçamento de 2.000 triângulos valia só para esse estudo. Foram importadas oito MeshParts com altura final do conjunto de seis studs.

O FBX exigiu reaplicação de materiais no Studio. Na 08.5A o GLB foi apenas exportado e a queda alta ficou inconclusiva.

## Validação local da Etapa 08.5D.2

A 08.5D.1 foi aprovada. O Prisma é uma amostra estática opaca. As duas experiências reproduziram os resultados abaixo com oito MeshParts e cerca de seis studs por conjunto. Não houve recoloração manual. A e B falharam no critério de cor mesmo com geometria correta.

| Método | Entrada | Resultado local |
|---|---|---|
| A | FBX original | Cinza em Plastic |
| B | GLB com seis materiais sem imagens | Cinza em Plastic. Fatores de cor, metalicidade, rugosidade e emissão do arquivo não reproduziram o acabamento |
| C | GLB com COLOR_0 por canto | Cores distinguíveis, mais escuras. Sem texturas |
| D | GLB com UVs e duas imagens originais | Melhor aproximação visual. Oito SurfaceAppearances com ColorMap, MetalnessMap e RoughnessMap. Sem mapa normal |
| E | Cópia de A e tabela Luau específica do Prisma | Oito nomes associados a cores e Slate, Metal, SmoothPlastic ou Neon. Sem textura nem luz adicional |

### Procedimento reproduzível

1. Preserve o editável e compare exportações da mesma geometria. Em C, use atributo de cor ativo e confira COLOR_0. Em D, o atlas de 96 × 16 tem seis faixas. Use cor em sRGB e dados lineares de rugosidade no canal verde e metalicidade no azul da segunda imagem. Verifique TEXCOORD_0 e imagens incorporadas.
2. Em experiência isolada, abra a prévia individual de cada arquivo. Desmarque **Upload to Roblox** em cada importação. Para C, confirme **Ignore Vertex Colors** desmarcado na geometria da malha. Confira a hierarquia. Neste GLB, as MeshParts receberam prefixo PM_ dentro de objetos intermediários.
3. Registre o estado antes de corrigir. Compare escala, orientação e aparência sob a mesma câmera e luz no Studio. Inspecione também os mapas e a imagem renderizada. A cor da MeshPart isoladamente não descreve C ou D. A iluminação do Blender difere da do Studio. Não foi demonstrada equivalência óptica dos mapas, transparência ou emissão.
4. Em E, valide os nomes contra uma tabela própria do objeto e aplique as propriedades em lote. Preserve materiais distintos por peça. Guarde a receita e as fontes junto à evidência externa.
5. Salve, feche e reabra. Compare referências e aparência na sessão seguinte. Reimporte do zero em outra experiência. Os 64 MeshParts da cena de testes mantiveram as propriedades inspecionadas em nova sessão local. As 32 malhas reimportadas de A a D receberam novos IDs. Não dependa de IDs locais para distribuição.

### Colisões e movimento

Cinco repetições por condição em Play. Default e Box usaram as oito malhas sólidas. No terceiro conjunto, CanCollide, CanTouch e CanQuery ficaram desativados nas malhas. Uma Part invisível e ancorada de 3,3 × 2,12 × 3,3 studs manteve as três opções ativas para a base.

| Resultado | Default | Box | Colisor separado |
|---|---|---|---|
| Aproximação frontal e lateral | Apoio irregular | Subida lateral excessiva | Contato com a base |
| Volta completa, passagem próxima e chegada do acompanhante por caminho | 5/5 em cada | 5/5 em cada | 5/5 em cada |
| Salto ao centro | Apoio alto nos detalhes | Apoio no volume superior | Apoio na base |
| Saída dentro de 1,7 s, distância horizontal menor que 1,2 stud do destino | 4/5 | 0/5 | 3/5 |
| Raios horizontais a 0,6 e 4 studs | Filigrana e cristal | Filigrana e cristal | Base e passagem livre |
| Queda central de 7 studs | 5 desvios ao piso | 5 apoios no topo | 5 apoios na base |
| Queda central de 24 studs | 5 terminaram no piso | 5 no topo | 5 contatos com a base, 4 terminaram no piso |

A primeira queda curta começou sobreposta a ornamentos. No controle a 3,2 studs e deslocamento de 1,35 em Z, as cinco sondas por condição terminaram no piso, no volume da filigrana e na base, respectivamente. Com apenas as duas pedras ativas, a queda central de 7 atingiu 02_Slate em 198–202 ms nas cinco tentativas, com apoio observado por amostragem até cerca de 4 s. Saída fora do prazo não demonstra aprisionamento permanente. O acompanhante experimental percorreu uma rota entre pontos fixos.

### Escolha por categoria

Para decoração simples, E permite cores nativas automatizadas e C dispensa imagens se a tonalidade for aceitável. Para objetos mágicos, avaliar D com destaques nativos de E. A combinação ainda precisa de ensaio. Preferir colisor separado para o pedestal decorativo. Não homologar como plataforma jogável.

Hipóteses a medir em novas amostras quando autorizadas — materiais reutilizáveis em construções, cores de vértice em vegetação, atlas PBR em armas e armaduras e personagens com deformação por ossos. Sem orçamento universal ou resultado de desempenho mobile. Consulte as [pendências](KNOWN_ISSUES.md).

## Kael · decisão da 09B.3 R3

O responsável cancelou a reformulação e a migração para R15. Manter [Kael R2](#kael-r2-no-projeto-principal), produzido no Blender, com rig R6 e os sete movimentos existentes. Permanecem as diretrizes de personagens originais acima. Preservar todas as alternativas exclusivamente no Sandbox.

### Histórico arquivado do estudo R15

Os registros abaixo permitem identificar as prévias descartadas. Nenhum item do catálogo integra o herói oficial.

No Sandbox local, abrir `Workspace.KaelR15` a 1.200 studs de altura. A usa túnica, cachecol vivo e espada curta. B usa roupa de guilda, olhos dourados e espada medieval embainhada. Player é a referência de escala do avatar da conta. As espadas são acessórios de cintura para avaliar a aparência em repouso. A mão esquerda fica próxima da arma e requer revisão em movimento.

### Dependências do catálogo

| HumanoidDescription | A | B |
|---|---|---|
| HairAccessory | 14809972296 · Vala UGC | 11899495404 · bankwear |
| FaceAccessory | 137027561361328 · NapCall Fan Group | 18685867307 · Rektway |
| Shirt | 77317482485147 · po_or | 124305015471824 · Chapeau Lodge |
| Pants | 3424271939 · Blotnik | 3424271939 · Blotnik |
| NeckAccessory | 12484373570 · Kelvingts | 77554427461904 · Hungs UGC |
| WaistAccessory | 18621272441 · Smooths Basement | 18484428324 · Smooths Basement |

Base ROBLOX Boy de Roblox, pacote 109. Torso 376532000, braços esquerdo e direito 376530220 e 376531012, pernas esquerda e direita 376531300 e 376531703. Altura 1,04, largura 0,91, profundidade 0,92, cabeça 1, tipo corporal 0,45 e proporção 0,65. Pele RGB (248, 194, 149). Gerar via `Players:CreateHumanoidModelFromDescriptionAsync` com R15 e `AssetTypeVerification.Always`. Na prévia local, limpar `Head.TextureID` da cabeça padrão após a geração para evitar marcas da expressão original sobre os olhos. Raiz ancorada e sem scripts internos.

O AvatarEditorService indicou pacote adquirido e onze itens individuais disponíveis em ShopAndAllExperiences, sem restrições listadas e sem propriedade pela conta. Carregamento confirmado localmente. Antes de distribuir, rever disponibilidade e direitos de uso de cada item. Nenhuma compra ou publicação.

### Limites da prévia

Após reabrir o Sandbox, as prévias estáticas apareceram em Play junto ao spawn, com câmera padrão de 70° e HeroUI oculta apenas para a captura. A posição em Play foi temporária. A pasta de exposição não integra o registro de heróis.

HeroGait e KaelPose esperam juntas R6 como Right Shoulder, Right Hip, RootJoint e Grip. O R15 gerado usa AnimationConstraint nos ombros e divide tronco e membros. Uma futura integração precisa adaptar as poses, a empunhadura e a sincronização do impacto, validar HipHeight, colisões e navegação e manter o caminho R6 dos demais heróis. Não houve migração nem teste de combate com R15.

## Kael no Sandbox

O jovem espadachim aventureiro usa casaco curto vermelho com transpasse, faixa, couro, ombreira única e espada de uma mão. A assimetria e os fechos sugerem a influência oriental. Preservar o rosto confiante, as mechas castanhas, a silhueta ágil, o vermelho, o corte da roupa e a espada. Proteções, adornos, tecidos, bainha, acabamento da espada, efeitos e movimentos admitem variações futuras sujeitas a aprovação.

Os experimentos da 08.5D.3 ficam em `Lost Heroes Training - Art Pipeline Test/Heroes/Kael/`, junto ao projeto externo `Sandbox.rbxlx`. Preserve esses originais. Confira a experiência ativa e a opção de upload desmarcada antes de importar. A tabela registra o piloto inicial, anterior aos dois acabamentos.

| Ensaio local | Evidência da 08.5D.3 |
|---|---|
| Modelo completo | 3.302 vértices no Blender, 5.964 triângulos com equipamento, 11 malhas e um atlas de cor de 512 × 512. A faixa de 3–6 mil triângulos vale só para o piloto |
| Studio após reabertura | GLB visual com 11 MeshParts texturizadas. Correção de 180° em Y relativa ao pivô importado. Dimensões de repouso com espada de 4,03 × 5,48 × 3,74 studs. O provisório mede 3,48 × 5,40 × 1,76 |
| Montagem | R6 rígido existente, HumanoidRootPart, seis Motor6D corporais, Grip para a espada e dez soldas. As malhas sem massa e sem colisão acompanham o corpo físico simplificado |
| Movimento | Idle, Walk, Run, CombatIdle, Attack, HitReaction e Defeat usam ângulos compartilhados entre Blender e KaelPose. As exportações animadas guardam a linha do tempo por objeto. No Studio, HeroGait aciona as poses locais com base no estado replicado |
| Compatibilidade | Em Play, o piloto contornou obstáculo, atacou, recebeu dano, caiu, retornou e foi desequipado. A adaptação ficou no modelo e no cliente do Sandbox. As regras do servidor permaneceram intactas |

O atlas preservou a leitura cromática local. Aço e couro são indicados por cor e geometria. Não há validação de equivalência PBR, importação direta de animações, portabilidade externa ou desempenho em produção. A escolha de articulações rígidas reaproveita o R6 e mantém a espada independente. Malhas deformáveis exigiriam outro ensaio.

## Kael R2 no projeto principal

| Revisão | Triângulos | Malhas | Acabamento |
|---|---:|---:|---|
| Piloto | 5.964 | 11 | Rosto em camadas, peça facial independente e dez soldas |
| R1 | 5.436 | 10 | Detalhes planos e olhos projetados no atlas da cabeça. Bainha octogonal contínua eliminou discos coplanares. Pose de impacto sustentada por 65 ms |
| R2 aprovada | 5.460 | 10 | Cobertura elevada na coroa e dois preenchimentos internos nas têmporas. Mantidos os 684 vértices das 38 mechas. Cabelo passou de 1.336 para 1.360 triângulos |

A R2 usa um material e um atlas de 512 × 512. São medições deste herói. Orçar cada personagem segundo sua função e as medições em cena. Conservar expressão, cabelo, ombreira, roupas, proporções, arma e bainha da [fonte editável](../assets/animations/heroes/kael/README.md).

Na 08.5D.4, o Studio reabriu o projeto principal com dez MeshParts distintas, nove soldas e sete Motor6D, incluindo Grip. Dimensões em repouso de 4,029 × 5,477 × 3,737 studs. O Play local mostrou textura, articulações e os sete movimentos. Em quatro impactos contra o Colosso, o ombro direito chegou a menos de 16° da pose de contato em 0–16 ms a partir da queda de HP observada no cliente. A medição local não cobre latência multiplayer. Consulte as [limitações](KNOWN_ISSUES.md).

## Primeiro passe artístico · 09A.1

A estrutura da 09A foi aprovada. O [kit Vale](../assets/blender/world/README.md) é candidato à aprovação visual. O Blender é a ferramenta principal de produção dos módulos originais. O piloto com casa, árvore, rocha, flores e barril passou pelo Sandbox local antes da expansão. As referências em imagem não estavam acessíveis nesta execução. A comparação usou as descrições aprovadas deste guia e do pedido.

Para o low-poly estilizado com detalhamento moderado, varie as inclinações dos telhados, as telhas, a madeira aparente, a direção dos galhos e a massa de folhagem. Concentre o detalhe na fonte, nos marcos, na banca, nas fachadas e nas bordas de caminhos. Preserve as linhas de circulação, as clareiras de combate e a leitura da ponte. A entrada da reserva continua fechada. A arte mantém nomes e formas provisórios.

Este conjunto usa GLB com UVs por face e atlas de cores de 128 × 192 empacotado. A transferência local preservou o atlas. As variações de cor dispensaram PBR por objeto e um fluxo separado de cores de vértices. Grama, chão e água sólida usam materiais nativos. O rio usa Glass com refletância 0,12. A luz passou das 14h30 para 15h09, com ambiente RGB 105/99/116, exterior 123/126/144, luz superior 255/235/205, densidade 0,268 e névoa 1,08. Peças baixas de até 1,4 stud dispensam sombra no kit. Rever o custo do conjunto por vista no [relatório do mundo](WORLD_09A.md).

## 09A.1 R1 · Acabamento aprovado em direção geral

O responsável aprovou a identidade, o layout, a composição e a aparência geral da 09A.1. A validação técnica da revisão continua aberta. Na R1, o Blender serviu para medir os originais, sem alterar as malhas. Os telhados pedem apoios por variante, considerando a posição da cumeeira, a inclinação e a cobertura maior da Smithy. Em placas e mobiliário, conferir a origem da peça antes de orientar o apoio. Na praça, os setores do calçamento têm juntas reais. O disco de fundo passou a cobrir o diâmetro das juntas externas com tom de argamassa. Rever pequenas linhas residuais em movimento.

A água conserva a cor e o piso originais. [Terrain Water](https://create.roblox.com/docs/reference/engine/classes/Terrain) oferece ondas, mas exigiria reavaliar a travessia. O deslocamento de [Texture](https://create.roblox.com/docs/reference/engine/classes/Texture) exigiria uma imagem apropriada para repetição. A R1 escolheu reflexos e espuma locais, com fluxo para +X a 4,25 studs/s. Oito gotas seguem os jatos existentes e oito ondulações acompanham a queda. A intensidade e a direção são provisórias. Conferir integração dos [materiais](https://create.roblox.com/docs/parts/materials) em movimento e nas duas margens.
