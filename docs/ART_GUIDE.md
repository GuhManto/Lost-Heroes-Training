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

- **08.5D.2** — Comparar os materiais do GLB importado com o original e completar os testes de colisão. O resultado do FBX não determina o do GLB.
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

O FBX exigiu reaplicação de materiais no Studio. A transferência de materiais do GLB ainda não foi validada. Colisões tiveram validação parcial. A importação local não prova disponibilidade das malhas em outra máquina ou em produção. Veja [pendências](KNOWN_ISSUES.md).
