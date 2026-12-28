# Revisão técnica 09B.3 R1

A [09B.3](CONSOLIDACAO_09B3.md) foi parcialmente aprovada. Esta revisão mantém a 09C.1 bloqueada até autorização. O ensaio com quatro clientes passou nesta configuração. A causa histórica da amostra de C4 continua sem evidência conclusiva.

## Quarto cliente

A rodada anterior guardava dois indicadores negativos, sem coordenadas simultâneas no servidor. As conexões daquela sessão foram aceitas entre 12:53:21,740 e 12:54:01,415 UTC. A ordem de conexão não identifica sozinha a linha de C4. O teste anterior também lia o inimigo pelo nome no instante da avaliação de distância, sem aguardar as duas condições em conjunto. Uma leitura negativa podia representar entidade ainda ausente, deslocamento incompleto ou atraso de replicação. Nenhum mecanismo específico ficou provado para a tentativa antiga.

Na R1, [servidor](../tests/LocalServer.server.luau) e [cliente](../tests/LocalPlayer.client.luau) usaram um jogador inicial e AddPlayers(1) após cada sinal de prontidão. O cliente verifica Loaded, perfil Ready, personagem e raiz. A câmera dos clientes aponta para o céu durante o ensaio para aliviar a renderização. A chegada exige proximidade e disponibilidade do Saqueador dentro da janela de observação. O servidor recebe as amostras e aplica uma barreira antes da seleção. Não foram alterados temporizadores, comandos ou velocidades do jogo.

| Cliente | Pronto desde início servidor (s) | Inicialização local (s) | Chegada (s) | Ping (ms) | Memória cliente / servidor (MB) | Distância na 1ª amostra (studs) | Na chegada (studs) | Estado cliente / servidor na luta | Ouro / XP / baixas |
|---|---:|---:|---:|---:|---|---:|---:|---|---|
| C1 | 19.586 | 6.994 | 3.956 | 2 | 431 / 365 | 37.0 | 19 | MovingToTarget / alvo ativo | 20 / 25 / 1 |
| C2 | 41.601 | 7.489 | 2.089 | 2 | 575 / 365 | 6.1 | 6 | MovingToTarget / alvo ativo | 20 / 25 / 1 |
| C3 | 65.9 | 7.336 | 2.053 | 2 | 395 / 364 | 22.1 | 19 | Idle / sem alvo | 0 / 0 / 0 |
| C4 | 93.45 | 6.816 | 1.935 | 2 | 1434 / 364 | 6.9 | 7 | Idle / sem alvo | 0 / 0 / 0 |

Coordenadas XYZ na chegada, arredondadas a 0,1 stud. A amostra do servidor foi obtida ao receber o evento. A leitura de distância posterior à barreira pode ser menor, sobretudo para C3.

| Cliente | Jogador cliente | Jogador servidor | Herói cliente | Herói servidor | Estado de chegada | Distância servidor na barreira |
|---|---|---|---|---|---|---:|
| C1 | -30.5,3.1,-172.8 | -30.5,3.1,-172.8 | -27.9,4.4,-154.0 | -27.9,4.4,-154.0 | Following | 18 |
| C2 | -28.6,3.1,-174.0 | -28.6,3.1,-174.0 | -24.9,2.6,-169.2 | -24.9,2.6,-169.2 | Idle | 6 |
| C3 | -26.6,3.1,-174.2 | -26.6,3.1,-174.2 | -25.0,2.6,-154.9 | -25.0,2.6,-154.9 | Following | 8 |
| C4 | -24.6,3.1,-174.0 | -24.6,3.1,-174.0 | -20.6,2.6,-168.4 | -20.6,2.6,-168.4 | Idle | 7 |

- Quatro processos de cliente locais do Studio. O servidor observou quatro jogadores e quatro acompanhantes. Clientes Loaded=true, todos com 3.044 descendentes e Saqueador visível na árvore da vila e na chegada. O indicador IsLoaded do servidor veio false, por isso a prontidão funcional foi medida pelos retornos, perfis, personagens e entidades. GetNetworkPing é uma amostra do motor, sem medir latência externa.
- C4 chegou em 1,935 s, com o acompanhante a 7 studs. C1 ainda estava a cerca de 37 studs na primeira amostra e recuperou até o critério em 3,956 s. Atraso de observação é uma hipótese plausível. Não houve evidência de remoção por streaming, perda de propriedade ou erro de lógica na repetição. Entrada escalonada e menor carga visual diferem da rodada histórica.
- 4/4 selecionaram e equiparam Kael, fizeram um Summon, recusaram replay, tinham descoberta própria, recusaram alvo a partir da vila, comando forjado e equipamento alheio. A rajada gerou 2, 1, 4 e 4 respostas limitadas. C1 e C2 selecionaram o mesmo Saqueador. C3 e C4 não receberam crédito. C1 reapareceu com uma entidade e descoberta mantida. Após a saída havia três entidades e zero órfãos.
- Tempo do servidor até o resultado de 148,385 s. O tempo total da chamada do Studio incluiu abertura e encerramento, aproximadamente 164 s. Os logs também indicaram espera superior a 5 s pela HeroUI de Player4 e mensagens em scripts internos do Studio. O teste automatizado usou o remoto normal. Não comprovou interação de interface nos quatro clientes.
- Antes do ensaio, 15,7 GiB de RAM instalada, cerca de 3,6 GiB livres e 3,7 GiB de disponibilidade de comprometimento. Em amostras a cada 2 s, mínimos de 0,40 GiB e 0,26 GiB respectivamente, em instantes diferentes. O limite de comprometimento variou de 23,19 a 31,47 GiB com paginação automática do sistema. Nenhuma configuração de memória foi alterada. Oito clientes não executados por falta de margem. Não extrapolar o resultado para produção.


## LOD e sombras

Mesmo computador, um cliente, viewport 821 × 452, qualidade Level10, FOV 65, câmera estática, 3.044 descendentes e 896 vegetais. Aguardar streaming e dois segundos iniciais, aquecer 2,5 s por caso, amostrar 120 quadros. P95 pelo 114º tempo ordenado. CPU/GPU de renderização e tempo de física médios de Stats, em ms. Memória total do processo observada pelo Studio em MB. Não misturar triângulos médios de Stats com contagens instantâneas de Scene Analysis. Os painéis apenas foram ocultados nas capturas visuais.

A compara Automatic, Performance nativo nas oito famílias e supressão de sombras só além de 180 studs. B compara Automatic e geometria de teste além de 180 studs. Auto2 é a restauração. O número de peças indica quantas foram alteradas naquele caso. A distância é um corte experimental por câmera fixa. Não há rotina de troca no jogo.

| Vista | Série e caso | Peças | Triângulos | Chamadas | CPU | GPU | P95 | MB | Física |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Praça | A · Auto | 0 | 903371 | 498 | 6.99 | 7.73 | 18.31 | 1784 | 0.12 |
| Praça | A · Performance | 896 | 903369 | 498 | 6.63 | 7.73 | 18.17 | 1797 | 0.11 |
| Praça | A · Sombras | 128 | 903357 | 498 | 6.87 | 7.62 | 17.78 | 1811 | 0.11 |
| Praça | A · Auto2 | 0 | 903356 | 498 | 6.51 | 7.72 | 17.86 | 1819 | 0.13 |
| Praça | B · Auto | 0 | 903363 | 498 | 6.86 | 7.64 | 18.14 | 1955 | 0.22 |
| Praça | B · Blender | 626 | 739735 | 503 | 6.24 | 7.7 | 18 | 1959 | 0.1 |
| Praça | B · Auto2 | 0 | 903363 | 498 | 6.66 | 7.8 | 17.88 | 1963 | 0.17 |
| Acampamento | A · Auto | 0 | 188585 | 220 | 5.98 | 4.17 | 18.08 | 1895 | 0.11 |
| Acampamento | A · Performance | 896 | 188575 | 221 | 5.16 | 4.65 | 18.09 | 1899 | 0.08 |
| Acampamento | A · Sombras | 90 | 188589 | 221 | 5.21 | 4.61 | 18.59 | 1902 | 0.13 |
| Acampamento | A · Auto2 | 0 | 188587 | 222 | 5.42 | 4.51 | 18.07 | 1904 | 0.16 |
| Acampamento | B · Auto | 0 | 188603 | 221 | 5.3 | 4.41 | 18.07 | 1984 | 0.15 |
| Acampamento | B · Blender | 298 | 180656 | 224 | 5.89 | 4.41 | 18.33 | 1988 | 0.11 |
| Acampamento | B · Auto2 | 0 | 188577 | 221 | 5.23 | 4.53 | 18.31 | 1993 | 0.11 |
| Mirante | A · Auto | 0 | 612237 | 505 | 5.51 | 4.69 | 17.99 | 1911 | 0.03 |
| Mirante | A · Performance | 896 | 612267 | 505 | 5.82 | 4.7 | 17.91 | 1916 | 0.09 |
| Mirante | A · Sombras | 75 | 612236 | 505 | 5.47 | 4.7 | 18.1 | 1921 | 0.06 |
| Mirante | A · Auto2 | 0 | 612240 | 505 | 5.66 | 4.59 | 17.71 | 1925 | 0.04 |
| Mirante | B · Auto | 0 | 612255 | 505 | 5.52 | 4.66 | 18.07 | 1968 | 0.08 |
| Mirante | B · Blender | 308 | 535384 | 512 | 5.44 | 4.6 | 17.86 | 1973 | 0.11 |
| Mirante | B · Auto2 | 0 | 612255 | 505 | 5.33 | 4.69 | 18.09 | 1977 | 0.09 |

No teste B, queda de 18,1% de triângulos na praça, 12,6% no mirante e 4,2% no acampamento. As chamadas aumentaram em 5, 7 e 3 respectivamente. Não houve ganho consistente de GPU, P95 ou memória entre os controles. As rodadas são curtas e a ordem pode afetar caches. O modo Performance também não apresentou redução material de triângulos nestas distâncias. Na série A da praça o corte de sombras passou de 1.254.283 para 1.229.675 triângulos na fotografia de Scene Analysis, sem benefício robusto nos quadros. Uma repetição da praça a partir dos oito trechos regenerados pela suíte confirmou 903.345 → 739.762 triângulos, 498 → 503 chamadas, GPU 8,91 → 8,66 ms e P95 18,06 → 17,72 ms. A variação entre rodadas não justifica trocar o mecanismo automático. Nenhum dos candidatos foi adotado.

### Geometria e leitura

O Blender MCP conferiu a cena e os dados da biblioteca e comparou a envoltória das cópias com as posições originais do Vale.glb em 144 direções por família após ajustar à dimensão de cada instância. O Blender 5.3 em processo isolado avaliou Decimate com razão 0,55. As cópias de ensaio usam vértices centrados, normais por triângulo, UV por canto, textura original e tamanho e transformação da MeshPart. No Play, o cliente criou os protótipos usando EditableMesh e aplicou apenas às malhas visuais elegíveis. Os proxies permaneceram intocados.

| Família | Original → experimental | Desvio máximo projetado em relação à maior dimensão |
|---|---:|---:|
| Birch | 992 → 544 | 1,70% |
| Fir | 992 → 544 | 1,27% |
| Linden | 992 → 544 | 0,55% |
| Elder | 1.432 → 786 | 1,33% |
| Grass | 96 → 52 | 0,27% |
| Verge | 1.296 → 712 | 0,21% |
| Bloom | 828 → 454 | 0,90% |
| Fern | 640 → 352 | 0,40% |

Nas capturas, o primeiro plano do acampamento preservou troncos, flores e capim. No mirante mudaram pequenas facetas das copas de fundo. Na praça permaneceu a leitura do eixo da fonte e das árvores próximas. O teste de projeção mede extremos e não revela todo vazio interno. A passagem dinâmica entre malhas não foi validada. Por isso nenhum corte visível, custo de troca ou oscilação foi introduzido no jogo. A reconstrução é procedural a partir dos 40 modelos originais e do modificador de teste.

### Reprodução local

1. Com o jogo em Edit, conferir Git e backup. Em Play solo antes da escolha, executar [Vegetation09B3R1](../tests/Vegetation09B3R1.luau) no cliente com view igual a Plaza, Lookout e Near, um caso de cada vez. A série A exige o mapa inteiro. O trecho devolve também os valores de Scene Analysis ao final de cada linha.
2. Para B, em terminal na raiz, usar Blender 5.3 em background. Escolher uma pasta temporária inexistente fora do repositório. O [gerador](../tests/Vegetation09B3R1.py) usa o [molde de reconstrução](../tests/VegetationMesh09B3R1.luau). Não executar o molde vazio.

```powershell
$destino = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString())
& 'C:/Program Files/Blender Foundation/Blender 5.3/blender.exe' --background --factory-startup --disable-autoexec 'assets/blender/world/Vale.blend' --python-exit-code 1 --python 'tests/Vegetation09B3R1.py' -- $destino
```

3. Em Play solo, executar os oito trechos gerados no cliente da mesma sessão. Conferir os oito retornos QALOD e repetir as três vistas. Encerrar Play sem salvar os objetos de ensaio. Se a API local estiver bloqueada, registrar o bloqueio sem ativar permissões. Os arquivos do projeto não precisam conter/exportar malhas de menor detalhe.

Referências técnicas consultadas via Context7 e Studio incluem [Streaming](https://create.roblox.com/docs/workspace/streaming), [RenderFidelity](https://create.roblox.com/docs/reference/engine/enums/RenderFidelity), [EditableMesh](https://create.roblox.com/docs/reference/engine/classes/EditableMesh) e [StudioTestService](https://create.roblox.com/docs/reference/engine/classes/StudioTestService).

## Streaming

- Controle no raio original 64/1.024, StreamingEnabled e Opportunistic. Nas quatro entradas, a amostra do cliente já continha 3.044 descendentes e o Saqueador ainda na vila. A repetição multiplayer não apresentou sinal de evicção na chegada.
- Estresse controlado em Play solo. Somente em Edit e depois do backup, substituir temporariamente StreamingTargetRadius de 1.024 por 128, mantendo mínimo de 64 e a política de descarregamento. Em Play equipar um herói, fechar inventário e executar [StreamOut09B3R1](../tests/StreamOut09B3R1.luau) no cliente. Encerrar Play e restaurar 1.024 antes de salvar mesmo em caso de erro. Não forçar pressão de memória.
- Em duas viagens rápidas com passagem pela ponte, DescendantRemoving registrou a saída de Piazza na floresta e DescendantAdded registrou a volta na vila, duas vezes cada. O cliente iniciou com 1.435 descendentes, chegou a 2.180 na floresta e a 2.372 nos retornos. Na primeira leitura rápida, 0,4 s após a mudança, o acompanhante ainda estava a 224 studs. Na amostra assentada estava a 6 e o Colosso tinha raiz e SelectEnemy disponíveis. Repetiu 6 studs no segundo ciclo e nos retornos.
- Na contraprova com o jogador em X 39, Y 11,14 e Z −303, o cliente tinha 2.151 descendentes e Piazza ausente. Servidor com 3.044 e Piazza presente. Ambos viam o Colosso e um acompanhante Idle a 7 studs. Após LoadCharacterAsync, cliente com 2.343, Piazza de volta e acompanhante a 6, servidor com 3.044 e mesma distância. O teste da coluna no raio reduzido registrou 12 de dano, 27,13 studs percorridos, 2,25 s e zero saltos.
- A remoção real na prova de estresse demonstra que referências podem ficar temporariamente ausentes. Não prova que esse mecanismo causou a ocorrência antiga de C4. O teste não mudou permanentemente o raio nem provocou falta de memória.

## Regressão após salvamento e reabertura

| Herói | Variante | Partida XYZ | Percurso em studs | Segundos | Dano | Saltos | Máximo do alvo à origem |
|---|---|---|---:|---:|---:|---:|---:|
| Kael | west | 7.1 / 10.6 / -333.6 | 26.03 | 2.15 | 12 | 0 | 16.92 |
| Néria | column | 6.9 / 10.6 / -330.2 | 21.59 | 2.60 | 7 | 0 | 19.32 |
| Toren | east | 77.6 / 10.6 / -309.2 | 19.07 | 2.12 | 6 | 0 | 15.51 |
| Zira | west | 7.2 / 10.6 / -334.4 | 29.00 | 1.77 | 8 | 0 | 13.81 |

- [WestApproach](../tests/WestApproach09B2R2.luau) executado em partidas distintas e pelo remoto normal. Nenhuma variante ultrapassou os 22 studs territoriais. World09B2R1 registrou 1.632 sondas, zero lacunas e zero desvios físicos. Resources09B3 retornou 52/52 nesta máquina.
- Profiles09B3 retornou OK com esquema v4, versões anteriores, inventário, XP, bloqueio, simultaneidade, recuperação de falhas simuladas, aquisição, missão, troca, replay e reconexão. Avisos de StorageError são esperados nos casos injetados. Passives09B3 completou as doze especializações e a limpeza em atores isolados.
- Streaming09B3 marcou as onze descobertas e dois retornos com piso e água animada. Em Summon, distância de 17 no fim da amostra. Dois percursos adicionais praça → Summon, emulação Galaxy, com primeira leitura a 0,9 s e as demais a cada segundo, deram 53/24/22/22/17/17/17/10/6 e 46/24/22/22/13/6/6/6/6 studs. A primeira chegada ultrapassou a janela de 4 s do instrumento, com recuperação observada. Não houve alteração de timeout ou de velocidade.
- No Galaxy S25 Ultra emulado, 685 × 338, toque em Selecionar, Confirmar, Equipar e Fechar. Uma vaga preenchida e aviso visível sem interseção com carteira. Emulação restaurada para default, 821 × 452. Não há resultado de celular físico.

## Integridade e ações pendentes

Base Git `0ff9b02` limpa na entrada. Backup externo em pasta irmã `LHT-Backup-09B3R1-1798476167876` com 48 arquivos conferidos. SHA-256 inicial e backup `05B5EFF9DE03D7D960E2DCFCF6E166E09CC5714FEE18BDDA19DB01E6FEB0BF6F`. SHA-256 final `2FCF57E42DCE7B010F9111065E26ED418514D3481CA3C7276E28B585483D98FD`. A diferença salva pelo Studio se restringe à câmera do editor. XML manteve os 44 códigos, 1.078 sólidos, 1.576 malhas ambientais, 170 juntas, fidelidade automática e modelos sem alterações. Nenhuma sonda foi incorporada.

- Carga de oito jogadores requer margem de memória. Outra máquina ou ambiente privado autorizado permitirá separar limitação local de rede e repetir condições mais pesadas. O diagnóstico histórico de C4 depende de amostras antigas inexistentes ou nova reprodução instrumentada.
- Seguir o [protocolo único](VALIDACAO_EXTERNA.md) para DataStore real, multiplayer privado, mobile físico, portabilidade e streaming entre dispositivos. Não foi criada experiência ou concedida permissão.
- A divergência histórica de hash da R1 de 09B.2 continua dependendo do histórico externo. Demais decisões e ressalvas anteriores no [inventário](CONSOLIDACAO_09B3.md) permanecem válidas onde não atualizadas aqui. A etapa seguinte continua bloqueada.
