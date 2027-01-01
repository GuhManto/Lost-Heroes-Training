# Homologação 09B.3 R3

**Parcial. A 09C.1 permanece bloqueada.** A [decisão artística](ART_GUIDE.md#kael--decisão-da-09b3-r3) mantém Kael R2 do Blender, rig R6 e sete movimentos. Nenhum estudo do Sandbox entrou na QA ou no principal.

## Ambiente

Única QA, universo 10796703459 e lugar 102104030378842. O Studio confirmou o par de IDs, a conta proprietária, a proteção QAEnvironment e StudioMode Memory. O Player entrou pela conta proprietária com o botão QA. Creator Hub exigiu login. Os dois indicadores de privacidade tinham sido conferidos na [R2](CONSOLIDACAO_09B3_R2.md) e não foram reconfirmados nesta rodada. Nenhuma alteração de permissões, publicação ou acesso ao banco encerrado.

## Regressão

| Ambiente | Resultado desta rodada |
|---|---|
| Player Windows, uma conta | Entrada, seleção de Kael, nível 1, 0/50 XP, vida 100, ataque 18, defesa 6, velocidade de ataque 1, movimento 14, alcance 5. Inventário mostrou 0/1 e 1/1. Vila visível. A automação não conseguiu confirmar deslocamento contínuo nem obter uma sequência visual das sete animações. |
| Studio QA, servidor | Profiles09B3 passou em v1–4, inventário, XP, bloqueio, gravação concorrente simulada, falha, nova tentativa, missão, economia, repetição e reconexão. Passives09B3 passou nas doze passivas. As mensagens InvalidData, Locked, StorageError e LostLock correspondem a falhas injetadas. |
| Studio QA, cliente | Choose repetido, Equip de ID inexistente, Target inválido e Grant retornaram AlreadyChosen, NotOwned, InvalidTarget e InvalidAction. Read confirmou mesma vaga, quantidade de heróis, ouro e tickets. Na verificação intermediária havia 140 de ouro, duas instâncias, Kael nível 3 com 50 XP e esquema 4. |
| Studio QA, recursos | Resources09B3 em Edit durante Play excedeu o prazo MCP de 300 s. No cliente, com World e ActiveHeroes, a pré-carga de MeshParts confirmou 52/52 nesta máquina. |
| Studio QA, poses | [Teste isolado](../tests/qa/KaelPose09B3R3.luau) em clone sem Parent. As sete chaves foram escolhidas corretamente. Entre o primeiro passo e o fim de 60 passos adicionais variaram cinco juntas em Idle e sete em cada um de Walk, Run, Attack, CombatIdle, HitReaction e Defeat. Entradas sintéticas. A renderização no Player de cada movimento segue pendente. |

## Memória e exploração no Studio da QA

[Série bruta](09B3_R3_memoria.csv) de Stats:GetTotalMemoryUsageMb, 121 amostras arredondadas, uma a cada 10 segundos. Play solo em Memory, um acompanhante, deslocamentos por PivotTo, raios 64/1024. Cliente Windows e Studio compartilharam a máquina durante parte do ensaio. Câmera e qualidade não foram fixadas. Não comparar diretamente com o instantâneo de 1.837 MB do Player da R2.

| Minuto | 0 | 5 | 10 | 15 | 20 |
|---|---:|---:|---:|---:|---:|
| MB | 2817 | 1232 | 1016 | 1042 | 1057 |
| Renascimentos desde o início da coleta | 0 | 2 | 5 | 7 | 10 |

Média 1.198 MB, P95 2.137 MB, pico 2.830 MB. Entre 600 e 1.200 s, média 1.052 MB, P95 1.080 MB, mínimo 1.016 MB e máximo 1.082 MB. A variação de 41 MB entre as pontas dessa metade merece comparação futura em condições iguais. A amostra não comprova ausência de vazamentos. Não houve interrupção do jogo.

A primeira pasta de resultados foi removida com o PlayerGui no primeiro renascimento. A tentativa de consultá-la gerou o erro SoakR3 no AssistantCommand. Reiniciada a coleta em LocalPlayer, com o primeiro percurso já em curso. A janela cobre nove renascimentos seguintes e mais um no reteste curto da [versão corrigida](../tests/qa/Soak09B3R3.luau). Houve vinte adições e vinte remoções de acompanhantes, onze entradas em Attacking observadas por amostragem, quedas de HP do Saqueador, 220 ouro no fim, nível 4, 50 XP e uma vaga preenchida. O reteste terminou em 60 s com 11 descobertas acumuladas, dano e entidade correta. O arquivo final foi exercitado em modo curto. A execução longa usou a versão inicial com observador independente.

Os onze atributos Visited ficaram verdadeiros. CurrentRegion identifica região, por isso a suíte corrigida usa Visited por ponto. Zero adições e remoções em World na janela. Evicção não demonstrada. Stop confirmado, QA em Edit, sem SamplesR3 ou SoakR3. Repetido Resources09B3 em Edit após Stop, 52/52 e nenhuma falha.

## Auditoria do Player

Log Windows da rodada de 01/01/2027, linhas 412–554 desde a primeira referência ao lugar. Antes da entrada houve timeouts HTTP/WebSocket e falha de consulta de espaço de cache. Durante a sessão houve um aviso Wrap-deformer sem ID às 13h51min03s UTC. As três sondagens de transporte indicaram zero falhas. No Studio foram encontrados 15 componentes WrapLayer ou WrapTarget no avatar, zero em ActiveHeroes e World. A origem do aviso não está demonstrada.

Na saída a partir de 14h07min59s UTC apareceram três erros de contexto do motor, dois de DataModel inválido para voz, desconexão SignalR por stop, mensagens de encerramento de superfície, gráficos e Lua, notificação DM 35 e um erro ClientMemStatus numérico sem diagnóstico. Nenhuma pilha Luau do jogo identificada nesse recorte. O console F9 não pôde ser confirmado visualmente. A auditoria externa permanece parcial. Nenhuma correção de gameplay justificada.

## Integridade

Principal e backups R2 e R3 conferidos com SHA-256 `2FCF57E42DCE7B010F9111065E26ED418514D3481CA3C7276E28B585483D98FD`. Sandbox preservado em `74DE84F9C7258D5D5F2AD56B0EB6676783E8D05450EFC2679C9409BA68A386C8`. Base Git 4075e40. Nenhuma alteração nos arquivos do jogo.

## Validações que permanecem na 09B.3

- Executar o [roteiro externo](VALIDACAO_EXTERNA.md) no Player com controle de movimento efetivo, gravação de cada pose e painel QA. Reconfirmar privacidade com acesso autenticado ao Creator Hub. Não compartilhar credenciais.
- Autorizar previamente 1, 3 e 7 contas extras para as respectivas cargas de 2, 4 e 8 jogadores, com dispositivos simultâneos. A barreira atual do Player aceita só o proprietário. Não conceder edição aos participantes.
- Concorrência real requer duas contas autorizadas em servidores publicados simultâneos com JobIds distintos, executor isolado e nova rodada sintética aprovada. Validar disputa, expiração, escrita obsoleta, encerramento durante escrita e limpeza. A regressão em memória não cobre esses casos.
- Outra máquina com cache frio e acesso ao kit original antes de reimportar. Android e iOS físicos com o proprietário em sessões separadas, 15 minutos por configuração conforme protocolo. Registrar streaming, temperatura, memória, P95 e controles. Não há medições desses dispositivos nesta rodada.
