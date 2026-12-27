# Fundação do mundo 3D · 09A

O primeiro blockout funcional está em revisão. As regiões, seus nomes, a composição, a distribuição de encontros e a aparência das construções são provisórios. O [guia artístico](ART_GUIDE.md#referência-permanente-de-qualidade-ambiental) registra o padrão desejado para a produção futura. A 09B permanece bloqueada.

![Planta em escala do blockout](WORLD_09A.svg)

## Percurso e escala

O norte corresponde a −Z e o leste a +X. A planta usa studs e mostra a extensão dos pisos. A faixa de rochas nas extremidades reduz a largura útil. O piso principal tem 512 studs de comprimento total, incluindo o rio.

| Local | Intervalo X | Intervalo Z | Piso e circulação |
|---|---|---|---|
| Vila dos Sobreviventes | −90 a 90 | −90 a 90 | 180 × 180, piso Y = 0. Eixo norte de 18, via transversal de 14 e rotas secundárias de 9–10 |
| Travessia | −12 a 12 na ponte | −122 a −90 | Tabuleiro de 24 × 32, cerca de 22 livres entre postes. Rio raso com superfície sólida em Y = −1,35 |
| Floresta dos Ecos | −150 a 150 | −422 a −122 | 300 × 300. Via de 16 e caminhos de 9–11. Subida de 8 em 32 entre Z = −242 e −274, inclinação de aproximadamente 14° |

Do nascimento em (0, 41), contorne a fonte pelo lado leste para chegar ao treino. A praça tem 50 studs de diâmetro. A oeste ficam os marcos de invocação e missões. A banca ao sudeste reserva o comerciante. Sete construções delimitam os caminhos. Os marcadores são físicos. A interface de desenvolvimento continua responsável pela invocação.

Ao norte, a ponte conduz ao pórtico. A trilha central vira a noroeste e passa pela primeira clareira antes de subir ao patamar do Colosso. O ramo oeste entra nas ruínas e o leste permite contornar o encontro inicial. O caminho ao fundo termina junto ao portão fechado. Não há interior, teletransporte, loja, NPC ou missão nova. O percurso do início da ponte até a bifurcação mede 56 studs, cerca de 3,5 s a 16 studs/s sem paradas.

Para a arte posterior, preservar recuos de fachada, rotas dos dois lados da praça, larguras úteis da ponte, três acessos ao patamar, visão das bifurcações e vazios de combate. Reservar as margens para copas, vegetação baixa, variações de rochas e fragmentos sem comprimir a navegação. Os volumes atuais usam peças nativas ancoradas. O custo dos detalhes futuros precisa de nova medição.

## Organização persistida

```text
Workspace
├── Camera
├── Terrain
├── SpawnLocation
├── World
│   ├── Regions
│   │   ├── SurvivorVillage
│   │   │   ├── Meadow
│   │   │   ├── Buildings
│   │   │   ├── Paths
│   │   │   ├── Vegetation
│   │   │   └── Landmarks
│   │   │       ├── Plaza, Square, Pavers
│   │   │       ├── Summon, QuestBoard, Merchant
│   │   │       └── Training, sinalização e bandeiras
│   │   └── EchoForest
│   │       ├── Ground (LowGrove, Foundation, Rise, HighGrove)
│   │       ├── Paths
│   │       ├── Vegetation
│   │       └── Landmarks
│   │           ├── ForestGate, RaiderGlade, IronGlade
│   │           └── BrokenCourt, DungeonReserve
│   ├── RiverCrossing (River, Bridge, rochas e ondulações)
│   └── Perimeter
├── ActiveHeroes (somente em execução)
└── Enemies (somente em execução)
```

A Baseplate de 2.048 × 2.048 e a PvETestArea com 73 peças foram substituídas após conferir as referências. O SpawnLocation original foi reposicionado. Não há gerador de cenário em Play. O servidor continua criando as entidades com os modelos privados. O StreamingEnabled já estava ativo e foi preservado. Os cálculos de região usam dados privados, independentes do carregamento das placas no cliente.

## Encontros e zona segura

| Tipo | Origem X, Y, Z | Área |
|---|---|---|
| Dummy | 52, 3, −38 | Pátio neutro de 50 × 48, centro em (51, −31) |
| Raider | −30, 3, −188 | Clareira inferior de raio 24, a 66 studs do limite sul da floresta |
| Brute | 40, 11, −315 | Clareira superior de raio 34, com pilares nas bordas |

Um exemplar por tipo preserva a reposição indexada por tipo. O boneco é neutro. Hostis só recebem ordens válidas no volume da floresta. A ponte e a vila ficam fora desse volume. O Saqueador tem 44 studs de margem até a transição mesmo descontando 22 de perseguição a partir do nascimento. O inimigo retorna à origem se não houver atacantes válidos. A cada validação, proprietário, herói e alvo precisam ocupar o volume do encontro. Cruzar a fronteira encerra a ordem. Não há dano agendado pelo cliente. Contribuição já obtida em combate mantém as regras anteriores.

| Código alterado | Motivo |
|---|---|
| CombatConfig | Trocar o retângulo único por Encounters, com origem e volume por tipo. Treino em Y de −9 a 15, floresta de −9 a 23 |
| EnemyCatalog | Retirar deslocamentos da arena antiga e preservar os parâmetros de combate e recompensa |
| EnemyService | Criar e repor cada modelo na origem de seu encontro |
| TargetService | Resolver o volume pelo tipo privado e conferir os participantes na seleção |
| CombatService | Revalidar o acompanhante no mesmo volume durante o confronto |
| CombatController | Ajustar duas mensagens que ainda direcionavam à arena |

Sem alteração de alcance de seleção (42), perseguição (48), distância da origem (22), renascimento (6 s), recuperação (7 s), cálculo de dano, recompensas, esquema 4, capacidade de equipe ou remotos.

## Ensaios locais da 09A

Play no Studio com um jogador, MemoryAdapter e instrumentos temporários. Deslocamentos medidos usaram comandos de movimento do Humanoid. Alguns ensaios isolados reposicionaram o avatar no ponto inicial. As capturas de cenário omitiram a interface de desenvolvimento.

| Caso | Resultado observado | Estado local |
|---|---|---|
| Entrada e equipamento | Perfil novo v4, dez tickets, escolha inicial pelo remoto, uma entidade Kael R2 | Aprovado |
| Piso e contato | 8.250 raios em grade de quatro studs sem lacunas. 233 bases de árvores, paredes, rochas, postes e limites verificadas contra os pisos | Aprovado na amostra |
| Praça, curvas e treino | Kael seguiu até o pátio e atacou o boneco. Ordem fora do pátio recusada mesmo a 33,48 studs | Aprovado |
| Casa oeste | A primeira passagem requereu reposição automática. Casa alinhada à via e colisão do rodapé removida. Desvio a pé repetido após reabertura | Corrigido e aprovado |
| Ponte | Travessia, parada, inversões e retorno. Néria, Toren e Zira também atravessaram individualmente e pararam em Idle | Aprovado |
| Formação | Três cópias temporárias em escolta de uma raiz de teste chegaram em X −5, 0 e 5, com mínimo de 5 studs entre vizinhas | Aprovado em simulação |
| Caminhos | PathfindingService encontrou oito rotas sem salto, com raio 2 e altura 6. Consultas de 67 a 166 ms incluindo espera pelo resultado | Aprovado |
| Subida e rotas | Kael alcançou o patamar Y = 8 pela via central e pela leste. Desceu pela oeste e retornou à vila | Aprovado |
| Obstáculos | Kael contornou as caixas e acertou o Saqueador. Atalho direto fora da trilha parou no tronco em (−23, −143). Percurso pela trilha livre | Aprovado nas rotas |
| Segurança | Hostis recusados na vila e na ponte. Em retirada, alvo cancelado, HP do Saqueador estável em 40 durante a observação e retorno à origem | Aprovado |
| Saqueadores e missão | Três vitórias, 60 de ouro, nível 2 com 25 XP e uma cópia de Eco de Toren | Aprovado |
| Colosso | Quatro golpes reduziram 245 para 193. Kael caiu, recuperou 105 HP no nível 2 e voltou a Idle em 12,53 s | Aprovado |
| Distância excessiva | Após deslocamento de 166,6 studs, uma entidade em Idle a 6,03 studs do avatar | Aprovado |
| Remoção e morte do avatar | Zero ao desequipar, uma ao reequipar. Morte retirou o acompanhante e renascimento restaurou Kael nível 2 com autoridade física do servidor | Aprovado |
| Inventário e Summon | Dez invocações, saldo zero, tentativa extra e repetição recusadas. Escolha duplicada, ID alheio e equipamento repetido rejeitados | Aprovado |
| Memória e economia | Recarga preservou equipe, nível, XP, invocação e missão. Cinco vitórias simuladas com despacho repetido deram 100 de ouro. Troca por um ticket e repetição recusada | Aprovado em memória |
| Subclasses | Doze passivas exercitadas em atores isolados, incluindo bônus, redução, cura, esquiva e limpeza. Sem atribuição aos iniciais | Aprovado na amostra |
| Nova sessão | Arquivo salvo e reaberto, três inimigos, Kael R2, casa, ponte, subida leste, combate, 25 XP e 20 de ouro. Limpeza e Edit confirmados | Aprovado |

Um ensaio de volumes carregou EnemyService em contexto separado do servidor e criou outra pasta Enemies temporária. A sessão foi encerrada. Repetidos os ensaios funcionais em sessão limpa com uma pasta e três inimigos. Output final sem erro de jogo observado. Consultas ao simulador produziram aviso de API temporária e o Studio registrou restauração da câmera.

## Desempenho observado

World possui 1.557 descendentes, 1.410 peças físicas ancoradas, 442 com colisão e zero MeshParts de cenário. Há 95 árvores. As malhas dos personagens continuam fora do cenário estático. Qualidade automática, janela 819 × 450, 30 quadros de aquecimento e 90 medidos por vista, Stats e Scene Analysis. A amostra inicial foi feita antes de equipar. As vistas do mapa incluem o cliente com Kael. O consumo é total do processo observado e os ensaios ocorreram em sessões diferentes.

| Vista | Quadro médio / p95 (ms) | Física média (ms) | Memória (MB) | Triângulos / chamadas |
|---|---|---:|---:|---|
| Arena anterior | 16,67 / 18,00 | 0,090 | 1.929 | 10.928 / 20 |
| Praça | 16,66 / 18,08 | 0,235 | 2.085 | 60.772 / 36 |
| Ponte | 16,68 / 17,91 | 0,251 | 2.086 | 46.017 / 41 |
| Mata | 16,67 / 17,87 | 0,499 | 2.087 | 7.476 / 12 |
| Panorama | 16,67 / 18,04 | 0,234 | 2.087 | 12.288 / 11 |
| Ruínas | 16,65 / 17,71 | 0,467 | 2.089 | 4.518 / 5 |

MicroProfiler com captura temporária em Play registrou 16,64 ms por intervalo em 59 intervalos. A composição varia por câmera, streaming e oclusão. Os valores incluem o restante da cena. Não houve medição isolada de GPU ou tempo exclusivo dos scripts. A entrada da floresta ficou legível na simulação de tela de iPhone 16 em retrato e paisagem. Simulação encerrada e configurações de qualidade conferidas.

Aparelhos físicos, múltiplos jogadores, produção, persistência real, portabilidade de malhas e streaming sob pressão continuam pendentes. Ver [pendências](KNOWN_ISSUES.md) e [proposta de regressão](../tests/README.md).

