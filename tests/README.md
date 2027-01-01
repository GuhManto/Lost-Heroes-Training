# Testes

## QA privada · 09B.3 R3

Siga o [protocolo](../docs/VALIDACAO_EXTERNA.md). Os dois instrumentos abaixo são comandos de cliente para Play solo da QA em Memory com Kael R2 equipado pelo proprietário. Mantenha-os fora do DataModel salvo. Não execute no Player.

- [KaelPose09B3R3](qa/KaelPose09B3R3.luau) testa seleção de sete poses e variação de Transform nas juntas de uma cópia sem Parent, com velocidade, HP, estado e contato sintéticos. Exige pelo menos uma junta alterada por caso e valores finitos. No Player, registre vídeo separado de cada animação.
- [Soak09B3R3](qa/Soak09B3R3.luau) faz dez ciclos de dois minutos. Comece com perfil novo. O retorno inicial indica apenas início. Consulte `game.Players.LocalPlayer.SoakR3:GetAttributes()` no cliente após 1.200 segundos. O relatório sobrevive ao respawn. Stop descarta a pasta. Não execute outros ensaios de movimento em paralelo.

Exija endState igual a finished e dez entradas cycle com 11 descobertas acumuladas, queda de HP do Saqueador e uma entidade da instância correta. A descoberta é cumulativa. Para cada active e rest, leia segundos, MB, contagem de entidades, remoções e adições em World. Compare descansos equivalentes. As amostras mb0 a mb119 têm espaçamento nominal de dez segundos. Uma adição isolada não comprova evicção. Confira a mesma instância nos dois lados e o piso na chegada.

Para conferir somente a sobrevivência da coleta, use quick igual a true na cópia em execução. Verifique cycle1 e rest1 após 60 segundos. Esse modo não comprova estabilidade. Registre também as rejeições em repouso com perfil já escolhido. Espere AlreadyChosen em Choose repetido, NotOwned em Equip com ID inexistente, InvalidTarget em Target inválido e InvalidAction em Grant. Compare Read antes e depois, inclusive equipe, inventário, ouro e tickets.

A [revisão 09B.3 R1](../docs/CONSOLIDACAO_09B3_R1.md) acrescenta as rotinas de streaming e LOD. Para multiplayer, use o [comando com entrada escalonada](CONSOLIDACAO.md). Não instale instrumentos na execução normal.

Comece pela [suíte de consolidação 09B.3](CONSOLIDACAO.md). Os arquivos de teste ficam fora do DataModel salvo.

## Aproximação oeste · 09B.2 R2

1. Em Play local com um único jogador e um herói equipado, execute [WestApproach09B2R2.luau](WestApproach09B2R2.luau) no cliente. Escolha uma das três entradas em cases. A ordem usa o remoto de seleção normal. Confira a partida real do herói, a passagem pela madeira e a redução de HP. O observador cliente pode perder picos entre mensagens de rede.
2. Para a regressão determinística no servidor de teste, posicione Kael antes da seleção em XZ (7,2, −334,4), jogador em (12, −338) com yaw −90° e Colosso em (40, −315). Simule uma busca recente com 0,8 s e depois 1,1 s restantes em unit.nextPath. Varie também Kael em (6,9, −331,7), Colosso em (30, −318) e 0,6 s restantes. Esses estados são condições iniciais temporárias. Não alterar a configuração dos intervalos ou o alcance.
3. Registre a cada passo o afastamento da raiz do Colosso da origem e o motivo de Combat.cancel. O limite de 22 studs continua obrigatório mesmo enquanto o herói desvia. Exija dano, trajetória real e zero saltos na aproximação. Separe a primeira busca de novos cálculos. Um golpe simultâneo que derrota o herói conta como impacto, não como sobrevivência.
4. Como controles, repita o tronco leste, o alvo cercado da R1 e a retirada do jogador para a ponte. Nunca salve a instrumentação no arquivo do jogo. Consulte os [resultados e condições](WORLD_09B2R2.md).

## Regressão da 09B.2 R1

1. Em Edit execute manualmente [World09B2R1.luau](World09B2R1.luau) pelo Studio MCP. Espere 1.632 amostras, gaps e bad vazios, 1.576 visuais e 20 Hull_Vein_Shard. O teste é somente de leitura.
2. Em Play local com memória, caminhe até a Vein em XZ (−87,5, −310,4) desde (−87,5, −301), (−78, −310,4) e (−81, −304). Salte na última aproximação. Confira a posição lateral da raiz. Pressione o portão desde (−25, −374). Nas bordas tente sair com e sem salto em Z −156, −176 e −336, em X 29 ao norte e X 20 ao sul. Confira a volta do acompanhante.
3. Equipe Kael e aguarde Idle e Colosso em casa. Oriente o avatar em (74, 11,4, −314) com yaw 0° ou (12, 11,4, −338) com yaw −90°. Antes da seleção, confirme o herói atrás da madeira em XZ (77,6, −309,2) ou (7,2, −334,4). Observe também (6,9, −331,7) e a coluna adjacente. Repita cada lado cinco vezes. Registre posição a cada 0,32 s, estados Jumping, HP inicial e final, impacto e cancelamento. Aguarde recuperação entre tentativas. Teste os outros três individualmente.
4. No servidor somente durante Play, isole o Colosso com quatro paredes temporárias ancoradas, 18 studs de altura a oito studs da origem. Selecione de fora, confirme ausência de impacto, cancelamento e Idle. Remova a barreira. Retire o dono até a ponte com alvo ativo e confirme a limpeza. Encerre Play e confira o arquivo reaberto sem instrumentos.

Reserve esta pasta para cenários reproduzíveis e instrumentos permanentes revisados. Use tmp/ para descartáveis locais. Não versione capturas temporárias, credenciais ou perfis reais.

## Proposta de regressão do mundo

Os [ensaios da 09A](../docs/WORLD_09A.md) podem ser convertidos nos casos abaixo. A proposta não instala um executor nem cria serviços em Play.

1. **Estrutura em Edit** — ler XML e árvore. Verificar uma entrada por tipo, posição no volume correto, altura sobre piso, folga de perseguição e ausência de pasta de execução salva.
2. **Circuito de navegação** — consultar caminhos sem saltos para raio 2 e altura 6, depois atravessar a pé com o herói. Amostrar posição e estado. Registrar travamento, salto de posição, colisão, duração, parada e inversão. Incluir a casa oeste e as três subidas.
3. **Fronteiras** — testar centro, borda e exterior dos volumes. Enviar Target pelo remoto real, inclusive perto do treino pelo lado externo. Recuar em combate até a ponte. Exigir cancelamento, HP estável e retorno do hostil. Usar o serviço já inicializado no servidor de jogo. Um require isolado do serviço de inimigos em outra VM pode repetir a inicialização.
4. **Ciclo e recompensas** — em MemoryAdapter, escolher, equipar, invocar, derrotar três Saqueadores e conferir XP, ouro, tickets, missão e recarga. Repetir liquidação por vida, testar bloqueio de sessão, derrota, morte do avatar, saída e limpeza. Conferir passivas em atores isolados.
5. **Carga** — salvar câmeras e trajetos. Comparar quadros, memória, física, navegação e Scene Analysis com o mesmo perfil de qualidade. Repetir em dois clientes reais e aparelhos físicos quando disponíveis. Três acompanhantes temporários não reproduzem três jogadores.

Siga [lht-testing](../.agents/skills/lht-testing/SKILL.md). Registre ambiente, versão, preparação, passos, resultado esperado, observado e evidências. Distinga simulação em MemoryAdapter de DataStore real. Classifique cada cenário como aprovado, parcialmente aprovado, reprovado, bloqueado ou não executado. Consulte as [pendências](../docs/KNOWN_ISSUES.md).
