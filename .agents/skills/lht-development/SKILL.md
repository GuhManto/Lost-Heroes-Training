---
name: lht-development
description: "Use no Lost Heroes Training para implementar, corrigir ou revisar scripts Luau, contratos remotos, arquitetura, estado de sessão, persistência e migrações no Roblox Studio."
---

# Desenvolvimento em Luau

## Objetivo e uso
Preserve os contratos entre sistemas ao editar ou revisar código. Para uma revisão, entregue achados sem editar. A decisão explícita mais recente do responsável prevalece. Esta skill não libera etapas futuras.

## Procedimento
1. Confira a raiz Git, alterações locais e SHA-256 de `LostHeroesTraining.rbxlx`. Antes de mutações, preserve uma cópia externa verificada e identifique divergências entre disco e Studio. Não descarte trabalho em andamento.
2. No Roblox Studio MCP, use `list_roblox_studios`, confirme arquivo, instância e modo Edit. Consulte as skills pertinentes e boas práticas do Studio. Use Context7 para consultar documentação oficial de APIs e, se indisponível, recorra ao Creator Hub. Confirme operações disponíveis na sessão.
3. Localize o produtor, os consumidores e a fonte de verdade no XML e no Studio. Use o mapa abaixo como referência da Etapa 08 e confira o código atual. Prefira ModuleScripts com dependências explícitas, tipos Luau, `--!strict` quando compatível, configuração centralizada e inicialização sem ciclos.
4. Restrinja a mudança à camada necessária. Preserve IDs, caminhos, comportamento prévio e compatibilidade de perfis. Para alterações, execute os testes aplicáveis de `lht-testing`.

## Mapa de responsabilidades

- `ReplicatedStorage/Heroes` contém Catalog, SubclassCatalog, HeroStatsService e ProgressionConfig. Request é a entrada remota. ProgressChanged e AcquisitionChanged entregam atualizações privadas, inclusive a carteira pelo segundo evento.
- `ServerScriptService/Heroes` contém HeroServer para conexões, sessões e despacho. Profiles cria o perfil e aplica Choose, Equip e Unequip. Diferencie DefinitionId de Id da cópia. Team referencia IDs pertencentes ao Inventory.
- `Persistence` reúne DataConfig, ProfileSchema, ProfileStore, MemoryAdapter e DataStoreAdapter. Mantenha a validação de propriedade no servidor antes de toda mutação.
- `World` reúne HeroEntityService, HeroModelRegistry, HeroMovementService, HeroFormation e HeroWorldConfig. A equipe autorizada determina os acompanhantes. Use ServerStorage/HeroModels e EnemyModels como referências privadas. Não persista entidades físicas.
- `Combat` separa CombatService, TargetService, EnemyService, EnemyCatalog, CombatConfig, DamageService, PassiveService e CombatEffects. `Progression` calcula contribuição por vida em CombatContributionService e aplica XP em ExperienceService.
- `Acquisition` usa AcquisitionConfig, HeroAcquisitionService para concessões e SummonCatalog/SummonService para sorteio. `Economy` centraliza condições em EconomyConfig, saldos e troca em EconomyService e distribuição em RewardService.
- `StarterPlayer/StarterPlayerScripts` contém HeroController, HeroCards, CombatController, HeroGait, AcquisitionPanel e EconomyController. Apresente dados autorizados em StarterGui/HeroUI e na interface de execução. Ignore respostas antigas por revisão.

## Restrições e invariantes

- Obtenha o jogador do servidor. Valide sessão, ação permitida, aridade, tipo, limites, propriedade e contexto. Rejeite NaN, infinitos e frações indevidas. Confira o limite atual de oito pedidos por segundo. Nunca aceite custo, dano, resultado, progresso ou concessão arbitrária do cliente.
- Em Summon e Exchange, valide antes de debitar. Mantenha débito e entrega numa mutação sem suspensão. Consuma a chave específica da sessão antes de ceder execução. Em falha de confirmação, regrave o estado pendente sem sortear ou cobrar novamente.
- Em UpdateAsync, mantenha a transformação sem efeitos externos. Confira token e expiração do bloqueio. Em perda de propriedade, suspenda operações e retire entidades. Grave um snapshot consistente e avance savedRevision somente até a revisão confirmada. Preserve alterações concorrentes. Aguarde escrita em andamento antes de liberar a sessão.
- Na v4, Gold foi acrescentado ao perfil v3 e Tickets continua único. Migre por versão com cópia validada, repetível e sem perda de equipe, origem, progressão ou missão. Recuse dados desconhecidos ou inválidos sem sobrescrever.
- Consuma a contribuição uma vez por vida, XP por cópia qualificada e ouro por dono. Preserve QuestRewardId e o registro limitado da missão. Limpe conexões, caminhos, efeitos, alvos e referências ao remover, morrer, sair ou perder sessão.
- Não mude balanceamento, arquitetura, modalidade de sincronização ou persistência sem autorização. Não publique, faça commit ou push por iniciativa própria.

## Validação e entrega
Compare contratos e fluxos dependentes, inspecione Output e XML salvo, confira o SHA-256 final e o diff. Informe componentes, decisões, riscos, evidências de teste e estado do Git. Em leitura apenas, confirme que os arquivos permaneceram intactos.

## Regressão ambiental · 09B.2 R1
Ao alterar a aproximação de combate, diferencie a linha de visão de ataque do espaço de circulação junto ao solo. Limite sondagens e recálculos, descarte buscas assíncronas antigas e encerre a tentativa sem progresso. Valide a rota com movimento e dano reais, inclusive diante de troncos baixos.
