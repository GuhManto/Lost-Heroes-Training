# Fundação do mundo 3D · 09A

Na [09B.3](CONSOLIDACAO_09B3.md) a união de juntas contíguas de mesma seção reduziu os sólidos de 1.118 para 1.078. Permanecem 1.576 malhas visuais. As contagens abaixo registram versões anteriores. Em reconstruções confira a cobertura do perímetro, a rampa Foundation e os onze pontos antes de substituir proxies.

O responsável aprovou a 09A completa para desenvolvimento local, incluindo o [kit Vale](../assets/blender/world/README.md), a R1 e o encerramento técnico. A 09B.2 está em revisão. A 09C permanece bloqueada.

## Estabilização da aproximação · 09B.2 R2

A posição de perseguição do inimigo agora fica dentro do limite de origem, com reserva de um passo de movimento. A autorização territorial permanece no servidor. Os [resultados de campo](../tests/WORLD_09B2R2.md) registram as falhas da R1 e o reteste, incluindo o alvo cercado. A ocorrência indicada como aberta na seção histórica da R1 foi tratada nesta revisão. Não houve alteração do layout ou das colisões.

## Correções de campo · 09B.2 R1

O layout e a direção artística continuam aprovados. O anexo desta revisão continha apenas texto. A vista do portão foi recuperada da sessão aberta. As posições críticas foram reconstruídas pelos obstáculos da clareira.

### Colisão e acabamento

- O avatar podia ocupar o centro da Vein grande em (−87, 11, −310). O [manifesto](../assets/exports/world/Vale.collision.json) anterior tratava todas como decorativas. As cinco cópias grandes e acessíveis receberam 20 cilindros ajustados aos feixes do GLB. Duas hastes vizinhas compartilham um volume. Permanecem livres os dois adornos altos e as duas lascas do santuário.
- Os núcleos arredondados das Ridge deixavam 274 amostras sem proteção suficiente entre 1.632 verificações horizontais a dois studs do piso. Uma primeira vedação contínua ainda deixava o avatar penetrar na rocha em X = 145,5 e Z = −156. Foram ajustados 210 volumes internos curtos em 80 trechos, a partir das interseções dos triângulos transformados em duas alturas. No reteste o avatar parou em X ≈ 139,8. A verificação final passou nos 1.632 pontos, incluindo a rampa. Amostras não equivalem a todas as direções de entrada.
- A auditoria das 40 famílias verificou flags de 1.576 MeshParts e dos proxies. A associação por proximidade e orientação é uma triagem. Rochas miúdas do rio podem estar próximas de proxies vizinhos. Conferidos 14 troncos grandes, 14 tocos, 16 colunas, 13 cercas com 39 sólidos e os conjuntos das sete casas. Vegetação baixa e lenha decorativa ficam livres. Não houve alteração dos modelos.
- No portão, dois pisos se cruzavam em Y = 8,088 e os três acessos tinham cores e bordas diferentes. Foram separados os três níveis visuais, igualado o tom local, ajustadas quatro faixas Verge e reposicionado um tufo. GateApron é uma superfície circular Ground sem contato ou consulta. Nos 58 segmentos Trail não restaram pares sobrepostos de mesma altura na triagem por eixos projetados. A sombra do portão permanece. Não foi necessário outro módulo Blender.

### Aproximação do Colosso

A linha entre raízes passava acima da madeira. O comando direto persistia enquanto não havia pontos disponíveis e um waypoint Jump podia solicitar salto em várias atualizações. No ensaio anterior houve retenção sem dano em dois troncos e um salto no leste. Não se reproduziu uma sequência ilimitada.

HeroMovementService agora testa o corredor inferior com Spherecast e procura um desvio de dois segmentos livres com piso de escolta. A busca de combate desativa saltos e aguarda o caminho quando o trajeto está bloqueado. HeroWorldConfig concentra o intervalo de sondagem (0,18 s), o limite entre buscas (1,2 s), a tolerância de curva (1,25 stud), os 3,5 s sem progresso e o limite de 8 s em desvio. CombatService encerra a ordem do dono após falha. Permanecem as verificações originais de alcance, visibilidade, território, dano e recuperação. A aproximação é compartilhada entre combatentes.

Após salvar e reabrir, foram observados os seguintes percursos com Kael em Play, medidos até a primeira redução de HP em amostras de aproximadamente 0,32 s.

| Origem aproximada do herói | Tempos em segundos | Saltos observados | Dano por tentativa |
|---|---|---:|---:|
| Leste (77, 10,6, −309) | 1,7 / 2,0 / 2,0 / 2,0 / 1,7 | 0 | 12 |
| Oeste (7,2, 10,6, −334,4) | 2,0 / 2,0 / 2,0 / 2,0 / 2,0 | 0 | 12 |

Em duas partidas leste Kael também foi derrotado no intervalo do dano. Houve nova confirmação com Kael em ataque aos 2 s. Duas ordens NoFighter e partidas fora da origem não contam como repetições. Uma variante perto de (6,9, 10,6, −331,7) voltou a Idle sem dano. Duas repetições com posicionamento controlado nesse ponto acertaram em 2,7 s. Caso intermitente em aberto. No tronco norte houve dano em 2 s. Néria, Toren e Zira acertaram pelos dois lados com 7, 6 e 8 de dano respectivamente, sem saltos observados. O ensaio com barreira fechada temporária terminou em Idle sem dano. A barreira foi removida.

Em Play, o avatar caminhou contra a Vein de frente, pelo lado e em diagonal, saltou, caiu perto da borda, contornou o tronco, alcançou o portão e pressionou as bordas leste, oeste, norte e sul. A retirada para a ponte limpou o alvo. A recuperação trouxe o herói de volta ao avatar. Ver [procedimento](../tests/README.md).

### Custo local

World passou de 2.853 para 3.084 descendentes e de 888 para 1.118 sólidos. Foram adicionados 230 sólidos invisíveis e um piso visual. Nenhuma malha ou textura nova. Após reabrir, 120 Heartbeats deram mediana de 16,88 ms, p95 de 18,03 ms e PhysicsStepTime médio de 0,156 ms. Cliente em 819 × 450, 90 quadros, mediana de 16,65 ms e p95 de 17,82 ms. Ensaio pontual na borda da vila com um cliente, sem linha de base idêntica ou contagem direta de ComputeAsync.

## Conteúdo de exploração · 09B.2

A 09B.1 foi aprovada para desenvolvimento local com ressalvas. A [planta](WORLD_09A.svg) indica dois desvios na Floresta dos Ecos e o acampamento. Não há expansão do terreno. Os nove pontos da primeira versão permanecem registrados.

| Marca | Referência em studs (X, Y, Z) | Acesso e composição |
|---|---|---|
| S · ForgottenShrine | (112, 3, −194), raio 9 | Santuário Esquecido. Da curva leste, siga as pedras entre a árvore e os rochedos. Degraus, colunas desiguais e cristal iluminado compõem o altar. |
| M · EchoLookout | (−21, 11, −279), raio 5 | Mirante dos Ecos. Suba pela rampa central, vire para oeste no caminho das ruínas e olhe para sul. Banco, pedras e cerca delimitam a vista para a vila no patamar Y = 8. |
| A · RaiderGlade/Encampment | Fogo em (−56, 0, −180) | Ao sul da trilha oeste. Barris, caixa, toras, toco, abrigo de cercas e fogueira decorativa junto às caixas existentes. Sem descoberta adicional. |

Os grupos ficam em Workspace.World.Regions.EchoForest.Landmarks. O Colosso mantém o anel de pilares e a clareira livre. A vista do mirante fica junto ao caminho de ligação, fora do raio de descoberta do Colosso. Não há barraca nova, narrativa, saque ou inimigo adicional.

### Construção e custo

Foram reutilizadas 17 peças do [manifesto](../assets/exports/world/Vale.json), com o atlas Vale. São 16 Shale, cinco de cada Grass, Fern, Fence e Pebbles, quatro de cada Log e Bloom, três de cada Vein, Verge e Relic, dois Cask e uma de cada Caps, Case, Steps, Stump, Linden e Seat. Total adicional de 24.696 triângulos de geometria somada por cópia, sem considerar visibilidade. Nenhum arquivo artístico novo. Fogo e duas luzes locais usam recursos nativos.

As malhas permanecem sem colisão ou consulta. Os proxies seguem o pivô, escala e rotação da cópia de referência. Folhagem, pequenas pedras e gravetos da fogueira ficam livres. O pedestal sustenta o cristal. World passou de 2.736 para 2.853 descendentes, 1.515 para 1.576 MeshParts e 841 para 888 sólidos. A diferença inclui seis pastas e três efeitos.

Play no Studio em 819 × 450, FOV 65°, qualidade automática e streaming ativo, 1,4 s de espera e 90 quadros por vista. SceneAnalysisService inclui passes de renderização. Os valores seguem a ordem antes → depois.

| Vista e câmera | Triângulos | Chamadas | Mediana ms | p95 ms |
|---|---:|---:|---:|---:|
| Leste (86,12,−196) | 77.112 → 68.082 | 65 → 35 | 16,62 → 16,60 | 18,13 → 18,32 |
| Alto (−35,17,−300) | 710.476 → 657.778 | 433 → 400 | 16,62 → 16,70 | 18,02 → 17,66 |
| Acampamento (−28,10,−188) | 486.032 → 223.140 | 258 → 215 | 16,66 → 16,63 | 17,94 → 17,89 |

Os pontos de mira foram (123,4,−199), (−29,10,−269) e (−54,2,−172). A câmera do alto tem uma árvore em primeiro plano. Oclusão, carregamento e qualidade automática limitam a comparação. As contagens menores não comprovam otimização.

### Testes locais desta revisão

- Avatar e Kael percorreram a passagem leste, os degraus com o avatar e a rampa central até o mirante. Reentrada nos dois destinos sem aviso repetido. Os 11 atributos de visita foram observados em uma sessão, com reposicionamento entre trechos.
- Néria, Toren e Zira recuperaram a formação nos três locais após afastamento e caminhada curta, a 6–7 studs em medidas inteiras. Um herói equipado por vez.
- Pathfinding com raio 2, altura 6 e saltos desativados passou na trilha leste (8 pontos), subida central (23), contorno do acampamento (16), rochas do santuário (11), ruínas até o mirante (15) e descida contornando a cerca (18).
- Saqueador derrotado com 25 XP e 20 de ouro. Colosso de 245 para 221 HP. Alvo cancelado na retirada, retorno a pé pela ponte e seleção recusada da vila. As 56 peças de LocalWater mudaram de CFrame em 0,6 s. Perfil v4 em memória.
- Após reabertura em Edit, 47 novos sólidos ancorados e consultáveis, sem toque. Raios verticais confirmaram parede antiga, tronco, rocha, escada, cerca, banco, barril, rampa e solo livre nos dois nascimentos. A inspeção não cobre todos os extremos de cada peça.

## Exploração sobre o layout existente · 09B.1

| Região provisória | Tipo | Pontos e raios em studs |
|---|---|---|
| SurvivorVillage · Vila dos Sobreviventes | Segura | Praça central 19, ponto de invocação 12, pátio de treinamento 21 |
| RiverCrossing · Travessia do Rio | Trânsito seguro | Ponte 11 |
| EchoForest · Floresta dos Ecos | Exploração | Entrada da floresta 9, clareira do Saqueador 21, ruínas 24, clareira do Colosso 29, portão fechado 13 |

RegionCatalog conserva os volumes originais de combate. Nas faces compartilhadas a vila prevalece em Z = −90 e a floresta em Z = −122. Os pontos usam distância 3D dentro da região. A travessia cobre também o leito do rio, sem alteração física.

### Evidência local

Em Play, ida e volta a pé pela ponte, nove visitas, renascimento com histórico, área sem região e saltos entre clareiras. Doze trocas rápidas na fronteira geraram um aviso. Quatro retornos à praça com acompanhantes diferentes não repetiram a descoberta. As 54 amostras dos volumes de encontro passaram. O boneco perdeu 18 HP e saiu da seleção fora do pátio. O Colosso caiu de 245 para 221 HP. O Saqueador concedeu 25 XP e 20 de ouro e reapareceu com outro ID. A alteração local de CurrentRegion não autorizou um ataque fora do pátio.

Após reabrir, novo Play em Galaxy S25 Ultra simulado, área de câmera 685 × 338 em paisagem. Histórico reiniciado, avisos visíveis e perfil v4 em memória. Simulação de duas identidades isoladas com sinal de saída verificou a remoção sucessiva das entradas. Sem dois clientes simultâneos.

No servidor do Studio, cinco lotes de 100 mil posições em X = 0, Y = 3 e Z de 0 a −449, incluindo todos os testes de raio da região sem pular visitados. Médias de 1,10 / 1,31 / 1,12 / 0,98 / 0,79 µs por posição. Mediana de 1,10 µs. Exclui busca do avatar, atributos, rede e interface.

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

## Desempenho histórico da 09A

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

## Resultados da 09A.1

A planta da 09A continua válida. A vila de 180 × 180, floresta de 300 × 300, ponte de 24 × 32 e extensão de 512 studs mantêm o traçado original. A montagem está no arquivo local. Nenhuma mudança de código. O XML preserva os 40 componentes de código, ServerStorage, ReplicatedStorage e StarterGui, além do tipo, nome, tamanho e transformação dos 442 colisores. As 95 árvores com tronco físico receberam novas copas e troncos. Outras 80 árvores visuais compõem as cristas. O [manifesto e os orçamentos](../assets/blender/world/README.md) detalham as famílias.

| World | 09A | 09A.1 |
|---|---:|---:|
| Descendentes | 1557 | 2236 |
| BaseParts | 1410 | 2089 |
| BaseParts sem MeshParts | 1410 | 574 |
| MeshParts | 0 | 1515 |
| Colisores | 442 | 442 |
| Peças soltas | 0 | 0 |

### Verificação local

| Ensaio | Resultado | Evidência e alcance |
|---|---|---|
| Importação | Aprovado localmente | Piloto de cinco peças no Sandbox e 40 peças no principal. Upload desmarcado nas duas operações. Atlas presente após reabrir. Nenhuma malha do kit com toque, colisão ou consulta |
| Integridade do piso | Aprovado na amostra | 8.250 raios sem furos, 233 bases verificadas sem afastamento. O teste não cobre todo encontro entre malha e colisor |
| Perfil, aquisição e inventário | Aprovado | Perfil v4, Kael R2, dez invocações, saldo zero e cópias dos quatro heróis. Recusas para escolha repetida, equipar duas vezes, instância alheia, token usado e saldo insuficiente |
| Vila | Aprovado nas rotas | Spawn próximo de Z 41, circulação na praça, passagem por treino, invocação e missões. Banca conferida visualmente, sem interação comercial nova |
| Obstáculo | Aprovado | Kael em Recovering contornou a casa até Z 39 e parou próximo a X −47 e Z 31 |
| Travessia e retorno | Aprovado | Kael chegou à floresta e voltou à vila. Néria, Toren e Zira fizeram percursos individuais de ida, mudança de direção e volta |
| Rotas alternativas | Aprovado por trechos | Subida a oeste até as ruínas e descida a leste entre vegetação e rochas. Reposicionamentos entre ensaios |
| Navegação | Aprovado | Oito caminhos com sucesso. Casa 181 ms, ponte 99 ms, volta 67 ms, subida 99 ms, oeste 83 ms, leste 117 ms, reserva 84 ms, vila 99 ms. Uma tentativa por rota |
| Formação | Aprovado em simulação | Três Kael temporários chegaram a X −5, 0 e 5, espaçamento mínimo de 5 studs. Uma vaga permanente |
| Boneco | Aprovado | Seleção, aproximação, Attacking e HP de 100 para 46 |
| Saqueador | Aprovado | Três vitórias legítimas, 20 de ouro e 25 XP por vitória. Nível 2, 25 XP, 60 de ouro e Eco de Toren |
| Colosso | Aprovado na arena com colunas | Kael reduziu HP de 245 para 193, foi derrotado, recuperou 105 e voltou a Idle em 12,13 s. Zira também atacou. Sem encontro adicional em BrokenCourt |
| Cancelamento | Aprovado no trajeto | Ao recuar até a ponte, Kael ficou Idle e o Saqueador voltou à origem com 40 HP estáveis. Nova tentativa recusada por distância. A recusa isolada não distingue território de distância |
| Recuperação por afastamento | Parcial | Recuperação observada. Após reposicionar Zira à arena, uma tentativa precoce recebeu NoFighter. Depois de reequipar, o ataque foi aceito. Não isolada a causa do intervalo |
| Desequipamento | Aprovado | Após corrigir a sonda que procurava Kael com Zira equipada e passar só o ID para Equip, equipe e pasta ativa ficaram vazias ao desequipar Zira |
| Persistência e economia | Aprovado em memória | MemoryAdapter recarregou equipe, nível 2, XP 25, tickets, herói invocado e missão. Cinco ciclos de vitória com despacho repetido somaram 100 de ouro. Troca aceita uma vez e repetição recusada |
| Subclasses e passivas | Parcial | Exercício isolado das 12 entradas e limpeza de efeitos. Não cobre todas as combinações em combate |
| Streaming | Parcial | Habilitado. Cliente observou 2.236 descendentes de World na mata. Sem pressão de memória induzida |
| Arte | Pendente | Revisão humana das silhuetas, bordas, placas, sombras, densidade e repetição de módulos |
| Produção | Não executado | Celular físico, carga multiplayer, outro computador, DataStore real e publicação |

### Desempenho comparativo da 09A.1

Valores antes → depois, em sessões locais distintas. Mesmas seis câmeras, cliente 819 × 450, 30 quadros de aquecimento e 90 de amostra. Média e p95 do intervalo entre quadros, PhysicsStepTime médio, memória total observada pelo Stats e composição da cena pelo Scene Analysis. O panorama é uma vista oblíqua. Estes números incluem personagens e demais objetos da cena.

| Vista | Média ms | p95 ms | Física ms | Memória MB | Triângulos | Chamadas |
|---|---|---|---|---|---|---|
| Praça | 16,68 → 16,68 | 17,77 → 17,72 | 0,161 → 0,697 | 2013 → 2511 | 33340 → 773421 | 22 → 132 |
| Ponte | 16,66 → 16,66 | 18,03 → 18,12 | 0,089 → 0,413 | 2014 → 2513 | 12856 → 458088 | 9 → 37 |
| Mata | 16,68 → 16,66 | 18,30 → 17,98 | 0,256 → 0,283 | 1808 → 2514 | 7476 → 259370 | 18 → 38 |
| Panorama | 16,66 → 16,64 | 17,93 → 17,90 | 0,373 → 0,373 | 1808 → 2515 | 12288 → 416910 | 17 → 35 |
| Ruínas | 16,68 → 16,67 | 17,83 → 17,90 | 0,302 → 0,330 | 1809 → 2516 | 4518 → 189198 | 11 → 27 |
| Colosso | 16,85 → 16,67 | 18,15 → 17,86 | 0,383 → 0,252 | 1809 → 2516 | 3830 → 116680 | 13 → 30 |

O intervalo médio próximo de 16,7 ms pode ocultar perda de margem de GPU. O aumento de memória observado entre sessões não isola o custo das malhas. Priorizar nova medição na praça, testar simplificação das bordas de trilha e vegetação distante e validar aparelhos móveis antes de aceitar o custo. A 09B continua bloqueada.

## R1 · Colisões, água e recuperação

A direção geral da 09A.1 foi aprovada. A R1 está em revisão técnica. O [manifesto físico](../assets/exports/world/Vale.collision.json) cobre todas as 40 bases. As imagens do pedido não estavam acessíveis. A inspeção utilizou o Blender, o XML e vistas locais no Studio.

### Causas e mudanças

As 1.515 malhas eram decorativas e os 442 sólidos ainda correspondiam ao blockout. Faltavam apoios de assentos, escadas e coberturas. Cunhas simétricas divergiam das quatro cumeeiras. Postes e acessórios adicionais atravessáveis não tinham representação física. As pedras usavam caixas e o corpo de cada árvore usava um único bloco. A revisão retirou 419 sólidos antigos e criou 817 peças de colisão ancoradas e invisíveis. As consultas físicas continuam habilitadas. Nenhuma duplicata exata de tamanho e transformação entre os novos apoios. Os 23 sólidos mantidos incluem o rio, o terreno, a plataforma e as laterais da ponte. O piso da ponte subiu 0,073 stud até a superfície das tábuas.

As juntas radiais entre pedras são geométricas. O fundo foi ajustado de 47 para 48,6 studs. Não foi comprovado que todos os pontos escuros fossem Z-fighting. Permanecem aproximações nas formas das pedras, telhas, copas, vãos e ornamentos. Nenhuma nova exportação foi necessária.

### Ensaios em Play

| Ensaio | Resultado e alcance |
|---|---|
| Aproximações frontal, lateral e diagonal | 12 alvos × 3 direções antes e depois. Bloqueio observado em paredes, tronco, luminária, caixa, rocha, coluna e fonte. O avatar pode subir nas bases e no assento. Algumas diagonais de cerca e muro permitiram desvio. Resultado parcial para as extremidades |
| Barril | O primeiro percurso começou junto à caixa. Novo teste no centro real do barril do mercado parou a 1,9 stud nos três sentidos |
| Apoio após queda | Y do centro do avatar antes → depois. Banco 3,14 → 4,95. Degrau 11,14 → 12,76. Telhado 18,60 → 19,88. Chaminé 20,14 → 22,38. Banca 6,44 → 13,00. Rocha 19,08 → 17,26. Ponte 3,22 → 3,29 |
| Salto | No banco, Y de 4,95 a 11,96 e retorno a 4,95 |
| Rio | Y de 1,79 nas duas versões. Caminhada efetiva de Z −101 a −110,6 sobre Glass. Sem natação |
| Recuperação | Dois deslocamentos separados por 1,35 s reproduziram NoFighter. A unidade ainda estava perto de Z −181 para o alvo em −315. Após separar os intervalos de recuperação, chegou a Z −297, entrou em Idle e atacou sem reequipar. As regras de seleção foram preservadas |
| Posição livre | Nove consultas de recuperação com raycast e caixa. Oito livres e uma com a caixa envolvente da própria rampa. A rotina exclui o apoio validado e amostra quatro bordas |
| Quatro heróis | Kael, Néria, Toren e Zira contornaram a casa, atravessaram a ponte, subiram e desceram a rampa e pararam. Perto dos bancos ainda seguiam na primeira leitura. Zira ficou em Idle após mais 1,4 s. Cobertura parcial de combinações individuais de pedras, árvores e combate |
| Formação | Três Kael temporários atravessaram e pararam em X −5, 0 e 5 com mínimo de 5 studs. Capacidade real preservada |
| Caminhos | Oito sucessos em cada versão. Tempos em ms antes → depois. Casa 165 → 27, ponte 99 → 118, retorno 84 → 83, rampa 117 → 133, oeste 84 → 67, leste 82 → 99, reserva 117 → 100, vila 100 → 100. Amostra única. A rampa passou de 17 a 77 pontos, requer revisão |
| Aquisição | Dez invocações, quatro definições disponíveis, tickets esgotados. Token antigo e saldo insuficiente recusados |
| Combate e missão | Na vila, alvo remoto recusado por distância. Kael derrotou três Saqueadores. Ouro 20, 40 e 60. Nível 2 e XP 25. Recompensa registrada só na terceira vitória. Não houve teste isolado de todos os limites territoriais |
| Memória | Perfil v4 recarregado com equipe, convocado, recompensa, nível 2 e XP 25. Repetições de troca, equipamento e invocação recusadas. DataStore real não executado |
| Passivas | Simulação das 12 entradas com limpeza. A sonda precisou receber Humanoid e nextHit. Não houve mudança no código das passivas |
| Água | Gravações locais em Play após reabertura. Um reflexo avançou cerca de 3,75 studs em 0,88 s. Gotas mudaram posição no arco. Inspeção visual próxima, distante e na ponte. Espuma discreta, sem garantia de cobertura de todas as pedras |

### Custo da revisão

World passou de 2.236 para 2.735 descendentes, 2.089 para 2.467 BaseParts e 442 para 840 sólidos. Foram mantidas as 1.515 MeshParts e as fontes artísticas. Removidos 20 reflexos estáticos e desativadas sombras de 379 pequenos grupos de vegetação. Não se comprovou ganho líquido de desempenho. RenderFidelity permaneceu Automatic, com streaming habilitado. O cliente cria até 56 reflexos e espumas e 16 elementos de fonte, com descarte por distância. Microensaio de cem atualizações após aquecimento, com as duas rotinas executadas localmente, mediu 0,674 ms para o rio e 0,207 ms para a fonte por atualização, sem isolar renderização.

Mesmas posições de câmera, 819 × 450, qualidade automática, 30 quadros de aquecimento e 90 de amostra em sessões distintas. As colunas com seta indicam antes e depois da R1. Qualidade automática pode variar internamente. Não atribuir diferenças de cena inteira à água ou aos sólidos.

| Local | Chamadas | Triângulos da cena | Média ms | p95 R1 ms |
|---|---|---|---|---|
| Praça | 242 → 417 | 910266 → 1229942 | 16,66 → 16,67 | 17,68 |
| Rio | 106 → 381 | 243898 → 1179782 | 16,67 → 16,67 | 18,26 |
| Mata | 76 → 155 | 259370 → 311102 | 16,65 → 16,66 | 18,03 |
| Ponte | 89 → 347 | 458088 → 963484 | 16,66 → 16,67 | 18,52 |
| Ruínas | 27 → 135 | 189198 → 230442 | 16,66 → 16,66 | 17,80 |
| Colosso | 30 → 89 | 116680 → 144700 | 16,67 → 16,67 | 18,05 |
| Panorama | 35 → 256 | 416910 → 837332 | 16,67 → 16,67 | 18,04 |

Na praça, p95 de 17,94 → 17,68 ms, física de 0,228 → 0,246 ms e memória total de 1.758 → 2.433 MB. No rio, p95 de 17,94 → 18,26 ms, física de 0,231 → 0,275 ms e memória de 1.759 → 2.434 MB. Os demais pares de memória, física e p95 original não ficaram disponíveis após a interrupção. Permanecem pendentes GPU, celular físico, multiplayer sob carga, portabilidade e aprovação técnica. A 09B está bloqueada.

## Encerramento técnico da 09A

O responsável aprovou a aparência geral e o resultado visual da 09A.1 R1. Os números anteriores são históricos. A única correção permanente no jogo foi restaurar Workspace.World.Regions.EchoForest.Ground.Foundation sob Rise. Total atual de 2.736 descendentes, 2.468 BaseParts, 841 sólidos e 1.515 MeshParts em World. Nenhuma mudança de scripts, atributos de jogo ou assets.

### Proteção territorial em Play

- TargetService.inside passou em 54 verificações. Três tipos de alvo, seis faces do volume e pontos interno, exato e externo a 0,05 stud. A face exata pertence à região. O servidor valida proprietário, unidade e inimigo antes de resolver os ataques.
- Com Saqueador temporariamente em Z −135, a ponte recusou seleção a 18 e 29 studs, dentro do alcance de 42. Na floresta, a cinco studs, aceitou. Na retirada para Z −116, o alvo foi limpo. Em três leituras o HP de Kael permaneceu 76 e o inimigo permaneceu com 42. Houve retorno a Idle. A vila também recusou. O ensaio temporário saiu antes de salvar. Na reabertura, Saqueador em Z −188.
- O boneco recusou o jogador em Z −5, aceitou em −19 e deixou de ser alvo ao sair. HP do acompanhante em 100. O Colosso compartilha a região dos hostis e teve as faces verificadas. O ensaio de retirada com origem deslocada usou o Saqueador. Sem simulação de concorrência multiplayer.

### Colisão e navegação

Os ensaios físicos da R1 foram complementados com 256 raios dirigidos às extremidades de sete casas, oito travessas de cerca e parede das ruínas. Os testes usaram dois eixos, duas extremidades e ângulos de 0°, 30°, 55° e 75°, a 0,08 stud da borda interna. Todos atingiram os respectivos sólidos. O teste mede a continuidade do volume físico amostrado. Desvios por fora das pontas não justificaram ampliar a colisão.

Com agente de raio 2, altura 6, salto desligado e espaçamento 4, a rota central de Z −224 a −282 desviava até X 136. Resultado com e sem a base sob a cunha, em sequência, de 77 → 17 → 77 pontos. O apoio restaurado mede 300 × 12 × 32 em (0, −6, −258), ancorado, invisível, sem sombra ou toque. Após salvar e reabrir, 17 pontos duas vezes no centro e 16 em cada lateral. Em Play o avatar chegou a Z −286,77 e Kael a −281,83 em Idle no alto.

### Praça em qualidade fixa

Antes da correção subterrânea, RenderSettings.QualityLevel em Level10 e viewport 819 × 450, câmera de (0,10,58) para (0,5,0), FOV 65. Três séries de 30 quadros de aquecimento mais 90 medidos, com restauração da opção automática. A medição de cena inclui tudo na vista. A memória é total do processo.

| Série | Média ms | p95 ms | Física ms | MB | Triângulos | Chamadas |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 16,66 | 18,51 | 0,181 | 1618 | 875426 | 362 |
| 2 | 16,68 | 18,36 | 0,290 | 1615 | 875426 | 364 |
| 3 | 16,67 | 18,32 | 0,282 | 1597 | 875426 | 364 |

Os testes de qualidade automática não permitem inferir ganho desta amostra. Os visuais já compartilham atlas e usam fidelidade automática. A vegetação baixa já tem sombras reduzidas. Não houve ganho adicional comprovado que justificasse trocar malhas, mesclar o mundo ou alterar a água. Ver [pendências de otimização](KNOWN_ISSUES.md). Nenhum bloqueio técnico local identificado para planejar a 09B. A execução exige autorização.

