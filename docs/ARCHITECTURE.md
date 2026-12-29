# Arquitetura local

Na [QA privada](VALIDACAO_EXTERNA.md), QAEnvironment verifica universo, lugar, proprietário e jogador antes de HeroServer abrir sessão. Gameplay usa MemoryAdapter. DataStoreAdapter está bloqueado e DataConfig não contém bancos reais. Catalog e configurações de aquisição, economia e Summon restringem o conteúdo experimental ao par de IDs da QA. QALocal só mede no cliente proprietário. O executor de persistência é externo ao lugar. Essa separação não altera o arquivo principal ou o esquema v4.

Na [09B.3](CONSOLIDACAO_09B3.md) os 44 componentes foram preservados. HeroCards usa o cartão compacto ao confirmar em pouca altura. ExplorationController considera a faixa de combate, a carteira e os avisos de progressão. A [suíte local](../tests/CONSOLIDACAO.md) cria o canal QAReport exclusivamente em servidor de ensaio. Nenhum remoto de teste integra o arquivo salvo.

Inventário conferido em [LostHeroesTraining.rbxlx](../LostHeroesTraining.rbxlx) na 09B.1. Há 44 componentes de código. HeroServer e ExplorationServer são Scripts. HeroController, HeroGait, CombatController, WaterPresentation e ExplorationController são LocalScripts. Os outros 37 são ModuleScripts.

## Exploração · 09B.1

ReplicatedStorage.RegionCatalog indexa regiões, pontos e encontros. Cada região declara limites, tipo, descrição, conexões e apresentação. Requirements aceita Progression, Quest, Story, Boss e Special para uso futuro. Nenhum requisito está ativo. Para adicionar um ponto, declare um ID único, nome, região, posição e raio em studs na lista Points da região.

ServerScriptService.ExplorationServer percorre os jogadores a cada 0,15 s mais o tempo de processamento. Usa a raiz do avatar vivo e testa apenas pontos ainda inéditos da região atual por distância ao quadrado. Mantém uma tabela por jogador até PlayerRemoving. Atributos CurrentRegion e Visited_<ID> em PlayerGui sinalizam mudanças ao proprietário. Nenhum remoto novo. Fora dos volumes ou sem avatar vivo a região fica ausente.

StarterPlayerScripts.ExplorationController cria um aviso em HeroUI. Aguarda 0,32 s de estabilidade, suprime a mesma região por seis segundos e descarta avisos regionais obsoletos na fila. A descoberta independe desse intervalo. O servidor continua verificando as posições reais via TargetService.inside e RegionCatalog.contains a cada autorização. CombatConfig.Encounters referencia o índice do catálogo e mantém os consumidores de formação, perseguição e renascimento.

## Encontros repetidos · proposta sem implementação

Na 09B.2 apenas RegionCatalog recebeu duas entradas de Points. EnemyService ainda usa spawnAt[enemy.kind] e Config.Encounters[kind]. Para repetir um tipo, atribuir um EncounterId estável a cada ponto e indexar por ele a origem, o volume e os prazos de reposição. Manter kind como chave de EnemyCatalog e do modelo. Preservar o EnemyId exclusivo de cada vida para alvos, contribuições e recompensas. TargetService deve obter o encontro da entidade do servidor. Antes de migrar, testar duas mortes simultâneas do mesmo tipo, reposições independentes e perseguição sem troca de território.

## Mundo

O mapa na 09B.2 reúne 1.576 MeshParts visuais ancoradas do [kit Vale](../assets/blender/world/README.md) e 888 sólidos, incluindo os 47 proxies novos. O mapa é estático. StarterPlayerScripts/WaterPresentation cria LocalWater apenas no cliente em Play, com atualização centralizada de até 24 Hz e descarte por distância. Os efeitos não participam da física, consultas ou combate.

HeroFormation.safePivot aceita apoios EscortFloor e SpawnLocation. Valida a região da floresta definida em RegionCatalog via CombatConfig, quatro amostras de borda, normal, linha livre e volume ocupado, excluindo o próprio apoio da caixa. HeroMovementService separa o intervalo de tentativa de recuperação distante do intervalo de desatolamento. TargetService mantém todos os critérios de autorização de combate.

StarterGui/HeroUI hospeda a interface. ServerStorage contém HeroModels e EnemyModels. Workspace mantém SpawnLocation e Terrain. O [cenário estático](WORLD_09A.md) fica em World, com Regions, RiverCrossing e Perimeter. ActiveHeroes e Enemies continuam coleções de execução diretamente no Workspace. O avatar permanece independente do acompanhante.

## Componentes

### StarterPlayer/StarterPlayerScripts

- `HeroCards` — Cartões de escolha e inventário.
- `HeroController` — Coordenação da interface, perfil, equipe e notificações de XP.
- `HeroGait` — Registra e libera os modelos em ActiveHeroes e Enemies. Em PreSimulation, usa KaelPose para hero_001 com rig compatível em ActiveHeroes a menos de 100 studs da câmera. Mantém a marcha procedural de Néria, Toren, Zira e inimigos.
- `KaelPose` — Aplica sete movimentos locais em Motor6D.Transform. Lê velocidade, State, HP e LastStrike replicados. O contato começa na fase de 0,32 s de Attack, com sustentação de 65 ms. A antecipação usa a cadência base apenas para apresentação. O servidor continua decidindo alvos, dano, frequência e recompensas.
- `CombatController` — Entrada do jogador para seleção e cancelamento de alvo.
- `AcquisitionPanel` — Apresentação de invocação e missão.
- `EconomyController` — Apresentação de saldos e confirmação de troca.

### ReplicatedStorage/Heroes

- `Catalog` — Tipos, atributos base, definições, elegibilidade e capacidade de equipe.
- `ProgressionConfig` — Custos, crescimento, contribuição e teto.
- `HeroStatsService` — Cálculo de atributos derivados do nível.
- `SubclassCatalog` — Definições e parâmetros das especializações.

### ServerScriptService/Heroes

- `Profiles` — Criação do perfil e aplicação da escolha e da equipe.
- `HeroServer` — Entrada do servidor, sessões, remotos, integração com o mundo e encerramento.

### ServerScriptService/Heroes/Persistence

- `DataConfig` — Adaptador por ambiente, prazos e tentativas.
- `ProfileSchema` — Validação, cópia, migração e leitura do bloqueio.
- `DataStoreAdapter` — Acesso ao DataStore via UpdateAsync.
- `MemoryAdapter` — Simulação de armazenamento em memória.
- `ProfileStore` — Ciclo da sessão, mutações, revisões e gravação.

### ServerScriptService/Heroes/World

- `HeroWorldConfig` — Estados, grupos de colisão, formação e tempos de escolta.
- `HeroFormation` — Posições por vaga em relação ao dono.
- `HeroModelRegistry` — Resolução dos modelos pelos identificadores visuais.
- `HeroMovementService` — Deslocamento, caminhos e recuperação de bloqueios.
- `HeroEntityService` — Sincronização da equipe, criação, atualização e remoção dos acompanhantes.

### ServerScriptService/Heroes/Combat

- `CombatConfig` — Encounters associa o tipo a uma origem absoluta e um volume de treino ou floresta. Centraliza limites, intervalos e constantes de dano.
- `EnemyCatalog` — Parâmetros e recompensas dos inimigos.
- `DamageService` — Resolução de golpes, mitigação e perda efetiva.
- `TargetService` — Resolve a região pelo tipo privado do alvo. Exige avatar, herói e alvo no mesmo volume permitido na seleção e na revalidação por CombatService, mesmo quando o cliente mantém uma ordem antiga.
- `EnemyService` — Criação e ciclo de vida dos inimigos.
- `CombatService` — Coordenação de perseguição, ataques, retorno e recuperação.
- `CombatEffects` — Contexto dos efeitos, aliados, cura e sinais visuais.
- `PassiveService` — Condições, contadores e modificadores de passivas.

### ServerScriptService/Heroes/Progression

- `ExperienceService` — Validação e aplicação de XP e níveis.
- `CombatContributionService` — Registro de dano por vida, elegibilidade e liquidação por herói.

### ServerScriptService/Heroes/Acquisition

- `AcquisitionConfig` — Origens, política de cópias e missão de teste.
- `SummonCatalog` — Banner, disponibilidade, custo e pesos.
- `HeroAcquisitionService` — Concessão de instâncias e regras de inicial e missão.
- `SummonService` — Distribuição elegível, sorteio e consumo de tickets.

### ServerScriptService/Heroes/Economy

- `EconomyConfig` — Moedas, limites, fontes e oferta de troca.
- `EconomyService` — Validação de saldos, crédito, troca e visão da carteira.
- `RewardService` — Autorização e liquidação de vitória por proprietário.

## Contrato de rede

Além dos scripts, ReplicatedStorage/Heroes contém três canais. O cliente chama a RemoteFunction **Request**. HeroServer associa o jogador fornecido pelo Roblox à sessão, limita a oito chamadas por janela de um segundo, verifica disponibilidade, aridade e tipos e restringe IDs a 64 caracteres. Cada operação valida o domínio correspondente.

| Ação | Entrada após a ação | Destino |
|---|---|---|
| Read | nenhuma | Perfil, oferta de invocação e carteira |
| Choose | ID de definição | Starter único |
| Equip, Unequip | ID de instância | Propriedade, vaga e sincronização física |
| Target | ID de inimigo | Comando validado no mundo |
| Cancel | nenhuma | Cancelamento do alvo |
| Summon | ID do banner e token de sorteio | Aquisição no servidor |
| Exchange | token de troca | Operação de carteira |

Os RemoteEvents são enviados ao proprietário. **ProgressChanged** informa ID, nível, XP, ganho e nível anterior. **AcquisitionChanged** pode atualizar só carteira e ganho ou incluir perfil, oferta e ID sorteado. A interface recebe resultados. Não existe comando de concessão genérica.

## Da entrada à saída

1. HeroServer abre a sessão. ProfileStore carrega e valida o registro. Profiles fornece os padrões de um perfil novo. Uma definição do Catalog pode originar várias instâncias. Inventory indexa cada uma por Id com DefinitionId, Level, XP e Origin opcional. Team referencia IDs individuais.
2. Choose usa a concessão comum. Equip e Unequip validam o inventário sem suspender a execução durante a alteração. HeroEntityService reconcilia Team com o personagem disponível e restaura os equipados no renascimento. Destruir a representação física preserva a cópia.
3. HeroFormation calcula posições. HeroMovementService usa movimento pelo solo, busca de caminho sob demanda e recuperação por distância. A velocidade de escolta pode compensar a do avatar. A velocidade de combate vem dos atributos. O servidor controla a física dos heróis. HeroFollowers e HeroPlayers separam colisões.
4. Os passos configurados são 0,12 s para escolta e 0,05 s para combate. A seleção manual usa 42 studs, a perseguição 48 e o limite do inimigo 22. CombatService usa alvo, efeitos e passivas para resolver golpes. CombatContributionService acumula perdas reais e separa XP por cópia de uma vitória por dono. RewardService confere perfil e ciclo, consome a autorização interna e aplica ouro e missão. Veja as [fórmulas](GAME_DESIGN.md).
5. O sorteio verifica token, saldo, pesos e elegibilidade. Débito e nova instância integram a mesma alteração lógica. A troca tem token próprio. A revisão e a confirmação de gravação controlam a divulgação de resultados pendentes. A missão registra ciclos e a instância recebida para impedir repetição.
6. A saída encerra o vínculo com as entidades e fecha a sessão. BindToClose limita a espera a 26 s e avisa sobre gravações sem confirmação.

## Persistência v4

ProfileSchema valida SchemaVersion, UserId, StarterId, Inventory, Team, Tickets, Gold, RaiderKills e QuestRewardId. Migra v1 e v2 com padrões para tickets e missão. Preserva os dados de aquisição da v3. Inicializa ouro em zero nas versões anteriores. Rejeita estruturas incompatíveis ou campos desconhecidos para evitar perda silenciosa.

ProfileStore usa Token e ExpiresAt com concessão de 180 s. A transformação em UpdateAsync impede tomar bloqueio alheio válido e exige propriedade e prazo vigentes ao gravar. O salvamento automático é de 60 s, com gravações urgentes e novas tentativas. O indicador busy evita gravações concorrentes. Uma cópia captura a revisão. Apenas confirmação avança savedRevision, preservando alterações posteriores em revision. Falhas de sessão impedem continuar usando o perfil como válido.

DataConfig seleciona MemoryAdapter no Studio local. A implementação de DataStoreAdapter não comprova funcionamento em produção. Consulte [validação pendente](KNOWN_ISSUES.md).
