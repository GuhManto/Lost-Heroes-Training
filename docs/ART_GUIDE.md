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

Na vista de exploração, o jogador deve conseguir identificar o próximo marco e distinguir o caminho percorrível. Considere a câmera e a circulação dos acompanhantes. Avalie o custo das repetições na cena inteira, especialmente em vistas longas e telas pequenas.

Equilibre cores vibrantes com tons controlados para transmitir fantasia épica, aventura, esperança e mistério. Use iluminação estilizada apropriada a cada região. A atmosfera pode variar entre regiões e cada personagem pode ter sua própria paleta.

## Interface

Use menus inspirados em RPGs modernos de fantasia, com hierarquia de informações clara e ornamentação moderada. Durante a exploração, mantenha o HUD minimalista para preservar a visão do mundo. Verifique leitura e interação em computadores e dispositivos móveis. O posicionamento definitivo dos componentes permanece em aberto.

## Especificações e validações pendentes

- **08.5D.2** — Ensaios locais registrados abaixo. Permanecem abertas a equivalência de materiais, a estabilidade como plataforma e a portabilidade externa.
- **08.5D.3** — Kael é o candidato inicial a herói piloto. O responsável pelo projeto deve aprovar sua aparência definitiva antes da modelagem. Rigging, deformação e animações ainda precisam de validação.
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

Hipóteses a medir em novas amostras quando autorizadas — materiais reutilizáveis em construções, cores de vértice em vegetação, atlas PBR em armas e armaduras e GLB texturizado em personagens após testes de rigging e deformação. Sem orçamento universal ou resultado de desempenho mobile. Consulte as [pendências](KNOWN_ISSUES.md).
