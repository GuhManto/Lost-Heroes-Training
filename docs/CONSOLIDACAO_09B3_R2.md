# Homologação privada · 09B.3 R2

**Parcial. 09C.1 bloqueada.** [Procedimento, acessos e matriz de ensaios](VALIDACAO_EXTERNA.md). Base Git 63c9661. Uma única [QA](https://www.roblox.com/games/102104030378842), universo 10796703459 e lugar 102104030378842. Creator Hub mostrou Game access e Audience reach privados. Apenas proprietário habilitado no servidor publicado. Nenhuma publicação do principal ou envio avulso de assets.

## Persistência

| Caso | Evidência e alcance |
|---|---|
| Criação e gravação real | ProfileStore v4 sobre UpdateAsync da QA, via Studio. Escolha, equipamento, XP, Summon, missão e quatro vitórias sintéticas. Revisão 9 confirmada. |
| Reconexão e encerramento | Outra sessão Play leu os mesmos três IDs, equipe, missão, nível 2, 74 XP, 80 ouro e 9 tickets. Gameplay dos participantes ficou em memória. |
| Concorrência e expiração | Segunda abertura recusada. Uma chave separada sobreviveu ao encerramento com lease ativo. Indisponível com 128 s restantes, reaberta 5 s após vencer e liberada. |
| Recuperação e repetição | Falhas de transporte e confirmação injetadas deliberadamente sobre banco real. Retry sem segunda cobrança, token repetido negado, revisão pendente preservada e salva, duas entregas por vitória renderam um crédito por ciclo. Orçamento verificado antes das atualizações. Esgotamento só simulado. |
| Compatibilidade | v1, v2 e v3 migraram para v4 com equipe e XP. Registro 99 recusado e relido intacto. |
| Limpeza | Seis chaves Player_-901 a Player_-906 de LHT_QA09B3_R2_1798520672409 com metadado de rodada, removidas e relidas sem cache. Criação, atualização e exclusão MCP revogadas. Acesso do Studio às APIs desligado e recusa código 7 conferida. |
| Bloqueado | Faltou segundo participante autorizado em instância publicada distinta. Pendente provar competição simultânea, expiração e liberação entre servidores, rejeição da escrita obsoleta após troca de titular e recuperação após interrupção durante escrita. Não reabrir o banco antigo. |

## Player e regressão

- Validação final da publicação limpa. Uma tentativa ficou aguardando alocação por 15 repetições. Uma nova conexão entrou na vila sem o botão de percurso. O avatar renasceu com inventário preservado. Com Kael equipado antes de outro Respawn, o acompanhante desapareceu na morte e voltou ao lado do jogador com 100/100 HP. O painel marcou 52/52, 60 FPS, P95 de 18,6 ms e 1837 MB em uma janela curta. A demora de alocação não teve causa determinada.

- Recurso corrigido na QA e em [QALocal](../tests/qa/QALocal.client.luau). A consulta por strings reportava 2/52 mesmo com modelos visíveis. A pré-carga das MeshParts com callback por ID confirmou 52/52 no Studio e no Player desta máquina após equipar Kael. Vila, vegetação, ponte, iluminação, roupas, rosto e espada visíveis. Sem falha de recurso observada. A primeira visão da clareira ficou parcialmente encoberta por árvore. Não houve auditoria completa do console do Player ou das sete animações individualmente.
- Um jogador publicado. Seleção, inventário e equipamento funcionaram. Percurso assistido a pé entre vila, ponte e floresta, ida e volta. Água confirmada por mudança de CFrame na ponte. Ataque sem acompanhante recusado. Após equipar, Saqueador caiu de 76 para 59 HP e foi derrotado. +25 XP, +20 ouro, Kael com 52 HP retornou à vila e recuperou 100 HP. Movimento e repouso observados. Instrumento de percurso retirado, QA republicada e fonte da telemetria conferida após reabertura.
- Streaming 64/1024. Piazza no Player registrou zero remoções e uma adição. Sem ciclo de evicção confirmado. Leituras instantâneas na vila e ponte deram 60 FPS, P95 de 18,7 e 19,0 ms e 1334 e 1343 MB respectivamente. Sem conclusão sobre carga. Pendente completar onze pontos e deslocamentos rápidos no Player, cache frio em outra máquina, Android, iOS e 2/4/8 participantes. A R1 com quatro clientes locais e raio de teste reduzido tem escopo próprio.
- Studio da QA. 1.576 MeshParts, 1.632 sondagens sem falha. Onze descobertas, piso, água e retornos, renascimento com uma entidade. Profiles09B3 e doze passivas passaram. Kael e Toren na coluna, Néria a oeste e Zira a leste atingiram o Colosso com 12, 6, 7 e 8 de dano, sem saltos. Zira exigiu nova tentativa após aguardar recuperação.

## Invocação

[Doze casos](../tests/SummonRecovery09B3R2.luau) em Studio, todos chegaram e pararam. Segundos até menos de 14 studs na ordem do instrumento.

| Caso | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Tempo | 5,5 | 7,9 | 4,4 | 7,6 | 7,4 | 2,2 | 4,4 | 7,3 | 1,6 | 1,4 | 1,0 | 0,9 |
| Panel no raio | sim | sim | sim | sim | sim | não | não | sim | não | não | não | não |

O Panel do QuestBoard mede 13 × 3,2 × 0,58, centrado em (-34, 4,7, -12), dentro do volume aproximado da placa. Na repetição do caso 2 houve chegada em 5,4 s e repouso em 5,9 s. Outra captura de WalkToPoint mostrou o destino direto mantido de 0,5 até perto de 4 s. Kael deslizou de (-32,-11) a (-39,-9) em XZ, entrou em Recovering e seguiu pontos intermediários. O seguidor considera deslocamento horizontal de 0,65 stud como progresso, inclusive lateral, e pede caminho após 0,45 s de estagnação. A leitura é compatível com desvio tardio. Não demonstra que toda demora venha da placa, que haja colisor indevido ou que o intervalo de reposicionamento tenha disparado. Não houve falha de chegada. Mantidos geometria, tempos, velocidades e balanceamento.

## Integridade e histórico

Principal inicial, final e backup LHT-Backup-09B3R2-1798520672409 com SHA-256 `2FCF57E42DCE7B010F9111065E26ED418514D3481CA3C7276E28B585483D98FD`. Os 54 arquivos da cópia foram conferidos antes das edições documentais.

Encerrada a investigação da 09B.2 R1 como irrecuperável nas fontes disponíveis. Git, backups, recuperação local e histórico remoto consultados. Últimas versões disponíveis no OneDrive anteriores à janela da R1, baixadas separadamente sem restauração.

- v15 · 0222974C76A9AADC5EDE94B9FBB064ADBA72A2B0975FB6F295B0E370A2CDC66E
- v16 · 6E480F9D16E3693EE84590DC87E885130A197FC150C3169C9449358CF86413D8
- R1 relatada · 0C485FCD0728750C5A3CCAC23C5343A0D594ABCF3B3FFDC490023CA7CEDC2E18
- Entrada R2 · FA6BFB2812E6874FEAC47FDFB62D6B577B6779C6E3A1724644AD1211DD31815A

Causa desconhecida. Reabrir apenas se surgir nova evidência.
