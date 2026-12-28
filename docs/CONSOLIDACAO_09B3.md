# Consolidação técnica · 09B.3

Revisão parcialmente aprovada. Consulte a [R1](CONSOLIDACAO_09B3_R1.md) para o novo teste de quatro clientes, a prova de descarregamento e as comparações de LOD. O [protocolo externo unificado](VALIDACAO_EXTERNA.md) atualiza as instruções de validação externa abaixo.

Revisão local sobre `efd8b3a` (R1 e R2 no mesmo commit). Esta entrega mantém a 09C.1 bloqueada até revisão humana. Veja o [procedimento reproduzível](../tests/CONSOLIDACAO.md), a [lista histórica](KNOWN_ISSUES.md) e o [mundo](WORLD_09A.md). Este inventário atualiza os estados anteriores. Não há autorização de distribuição.

## Inventário por causa e critério de encerramento

P1 indica risco de dados, distribuição ou estabilidade. P2 cobre qualidade e validação local. P3 cobre rastreabilidade e processo. Os números K remetem à tabela de KNOWN_ISSUES. Os estados têm escopo restrito à evidência de cada linha.

| Área e prioridade | Natureza, causa e impacto | Estado | Dependência, ação e critério de encerramento |
|---|---|---|---|
| 00 e 08.5B–C · P3 · K14 | Seleção implícita das skills depende do contexto de cada sessão | Resolvido e validado | As seis foram descobertas e consultadas sem invocação nominal nesta tarefa. Isso comprova este caso, sem garantir todas as combinações |
| 01–03 · P1 | Inventário, identificação, equipamento e sessão em memória sujeitos a repetição de pedidos | Resolvido e validado | Reentrada simulada conservou IDs, equipe, XP e saldo. Clientes separados recusaram equipamento alheio. Ver testes abaixo |
| 02 · P1 · K1 | Validação real depende de permissões e universo separado. Há risco de perda do progresso ainda sem confirmação se o servidor esgotar as tentativas | Bloqueado por dependência específica | Responsável autorizar o protocolo isolado abaixo. Exigir novo servidor, exclusão mútua e evidência de fechamento |
| 03–08 · P1 · K2,17 | Carga real, muitos agentes, latência e disputa de recursos não são representadas por Play solo | Bloqueado por dependência específica | Repetir 4 e 8 em máquina com folga de RAM e memória de comprometimento. Medir distâncias e estado no servidor e em cada cliente, sem perdas. Depois usar ambiente autorizado para rede real e carga prolongada |
| 04–08 · P2 | Participação, XP, habilidades passivas e economia expostas a regressões de crédito ou duplicação | Resolvido e validado | Contribuintes e espectadores separados no ensaio local. Doze passivas isoladas, missão, troca e replay cobertos. Combinações futuras exigem novos casos |
| 01–09B · P2 | Defeitos de apresentação em janela baixa e estreita. Confirmação cortada e aviso sobre carteira ou ajuda de combate | Resolvido e validado | Cartão compacto e posicionamento conforme barras. Conferidos nos dois formatos emulados. Ver matriz mobile |
| 01–09B · P1 · K3 | Toque físico, aquecimento, memória e fluidez de aparelho não são mensuráveis pelo emulador | Bloqueado por dependência específica | Autorizar acesso a build privada e executar o protocolo físico. Registrar sessões sem travamento e validar os controles |
| 08.5A–D · P2 · K4–5 | FBX/GLB sem atlas e cor por vértice apresentaram perda de cor no Prisma | Resolvido e validado | Reaplicação por nome no Prisma e atlas incorporados para Vale e Kael. Limite da solução aos fluxos validados |
| 08.5A–D · P2 · K5–6 | Fidelidade de transparência, emissão, PBR, rebote de 24 studs e saída por salto do Prisma experimental continuam sem prova completa | Bloqueado por dependência específica | Usar o Sandbox experimental e variantes de material e altura identificadas no guia antes de reutilizar como plataforma. Comparar colisão separada, apoio, salto e cor lado a lado |
| 08.5D–09A · P1 · K7–8,19 | Referências locais e aviso histórico do atlas de Kael. Cache do mesmo PC não comprova distribuição | Resolvido, aguardando teste externo | 52 referências locais conferidas. Repetir em máquina limpa, com outra conta autorizada, e validar em cliente de teste antes de distribuir |
| 08.5D · P2 · K8 | Motor6D local não exercita importação direta, skinning ou permissões de animações publicadas | Bloqueado por dependência específica | Validar em cópia de trabalho autorizada com rig de teste e permissão específica de publicação se esse fluxo for adotado. Conferir sete movimentos e sincronização sob latência |
| 08.5D.2 e 09B.2 · P3 · K15 | Divergência histórica de hashes do Prisma e da R1. Falta o exemplar correspondente, com causa desconhecida | Bloqueado por dependência específica | Consultar histórico do OneDrive e cópias offline. Só encerrar com hash exato ou evidência de esgotamento das fontes externas |
| 09A–B · P2 · K16,21 | Colisão de juntas, alcance territorial e desvio da rampa já corrigidos. O custo de 210 juntas incluía trechos de seção igual | Resolvido e validado | União sem alteração da ocupação à precisão conferida. Preservar Foundation, limites, telhados e cristais. Repetir a varredura após mudanças de escala |
| 09A–B · P2 · K16,21 | Amostragem não cobre cada quina, acessório, câmara em adereços sem consulta ou recuperação sob latência. Fotos originais de R1 ausentes | Bloqueado por dependência específica | Obter imagens ou coordenadas e tamanhos de avatar, reproduzir sob atraso controlado. Exigir passagem e recuperação em cada ponto denunciado antes de alterar colisores |
| 09A–B · P2 · K19–20 | Custo da praça e distâncias sem comparativo uniforme | Resolvido e validado | Amostras fixas e isolamento por família abaixo. O orçamento por dispositivo depende do ensaio físico |
| 09B.1–2 · P1 · K17 | Streaming habilitado. Pressão real de memória e um cliente com leitura tardia ainda exigem diagnóstico | Bloqueado por dependência específica | Reproduzir com telemetria de chegada servidor/cliente, observar efetivo descarregamento seguido de retorno e conferir referências, piso e acompanhante. Não reduzir raios por suposição |
| 09B.1 · P2 | Visitas são amostrais. Um salto que atravesse todo o ponto entre amostras pode não registrar. Avisos regionais exigem estabilidade | Decisão de design futura | Definir se travessia sem permanência conta e se visitas persistem antes de vincular recompensas |
| 05–08 · P2 · K9–12 | Balanceamento, subclasses oficiais, elegibilidade de cura e bônus, número de vagas e formação futura | Decisão de design futura | Aprovar metas e regras antes de ampliar o catálogo ou a equipe. Revalidar passivas, carga e passagem com a capacidade aprovada |
| 08.5–09B · P2 · K13,16,18,21 | Aparências individuais, roteiro, interface definitiva, nome Patrulha da arena, revisão de galhos, fachadas, trilhas e comportamento do rio | Decisão de design futura | Revisão artística e de design pelo responsável. 09A.1 R1 já aceita. Manter piso atual, água animada e protótipos até decisão |
| 09C e seguintes · P2 | Encontros múltiplos, dungeons, missões narrativas, sistemas e regiões posteriores são escopo planejado | Decisão de design futura | Exigem autorização própria. Nenhuma implementação nesta consolidação |

## Mundo, streaming e desempenho

Otimização restrita a Hull_Ridge_Seam em World.Perimeter.Collision. Unir apenas blocos estáticos contíguos ou sobrepostos de mesma seção transversal, material e rotação, no mesmo eixo e com iguais propriedades de interação. Preservados proxies compostos, Default, CanQuery ligado, CanTouch desligado e malhas visuais sem participação física. As 210 juntas passaram a 170. O mapa passou de 1.118 a 1.078 sólidos (−3,58%). A comparação de seções X, intervalos Z e alturas do XML com precisão de 0,0001 stud encontrou a mesma cobertura. As 50 combinações de limites em Y mostram por que simplificar todo o contorno com um único bloco perderia precisão.

- World09B2R1 antes, após união e nas reaberturas. 1.632 sondas por execução, zero lacunas, zero desvios nas propriedades e 1.576 visuais. As demais famílias de colisão mantiveram suas propriedades. A varredura não é exaustiva.
- Play com Kael equipado após a união. Oeste com 27,10 studs percorridos, 2,07 s, 12 de dano, nenhum salto e afastamento máximo do inimigo de 16,51 studs. Na versão final reaberta, a variante column percorreu 21,83 studs em 1,62 s, com 12 de dano, zero saltos e afastamento máximo de 10,01 studs. Desequipar removeu a entidade, reequipar gerou uma e a repetição retornou AlreadyEquipped. Sem mudança nos temporizadores, linha de visão ou código de navegação.
- StreamingEnabled preservado, mínimo 64 e alvo 1.024. Treze amostras no cliente, piso presente e região correta em todas. Distância final arredondada em studs nas visitas à praça 12, invocação 14, treino 7, ponte 6, entrada 12, Saqueador 12, santuário 1, mirante 12, ruínas 13, Colosso 8, reserva 12, ponte 6 e praça 11. As onze visitas foram marcadas. Houve deslocamento da água. Após renascer, vila, uma entidade e visita à reserva mantida. Os 3.044 descendentes permaneceram carregados nessa sessão. Teleportes de ensaio verificam chegadas rápidas, sem demonstrar evicção.

### Medidas locais

Play solo, janela de 821 × 452, Level10, FOV 65, mesmos pontos e 120 quadros após espera e contagem estabilizada. A e B correspondem à referência inicial e à primeira reabertura após a consolidação física, antes dos ajustes de painéis. C é a repetição na versão final reaberta. CPU e GPU são tempos de renderização de Stats, física é PhysicsStepTime. Tempos em ms, memória total em MB. Scene Analysis fornece uma fotografia separada, sujeita a passagens extras.

| Vista | Quadro mediano | P95 | CPU | GPU | Física | Chamadas | Triângulos | Memória | Scene Analysis chamadas / triângulos |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Praça A | 16.67 | 18.23 | 9 | 6.43 | 0.19 | 498 | 903803 | 1958 | 593 / 1255087 |
| Praça B | 16.68 | 17.74 | 8.82 | 8.64 | 0.15 | 498 | 903377 | 2415 | 595 / 1259502 |
| Santuário A | 16.65 | 18.13 | 6.49 | 2.86 | 0.18 | 62 | 68658 | 1959 | 75 / 104634 |
| Santuário B | 16.52 | 18.27 | 5.01 | 2.72 | 0.11 | 62 | 68658 | 2421 | 62 / 68658 |
| Mirante A | 16.59 | 17.74 | 6.52 | 4.4 | 0.05 | 508 | 612326 | 1955 | 508 / 612336 |
| Mirante B | 16.73 | 17.76 | 5.35 | 5.62 | 0.06 | 505 | 612243 | 2424 | 505 / 612236 |
| Acampamento A | 16.71 | 18.44 | 7.75 | 4.41 | 0.25 | 222 | 188660 | 1952 | 236 / 238489 |
| Acampamento B | 16.69 | 18.17 | 5.43 | 4.95 | 0.07 | 220 | 188573 | 2426 | 234 / 238381 |
| Praça C | 16.71 | 18.26 | 7.17 | 5.38 | 0.21 | 498 | 903366 | 2532 | 595 / 1254251 |
| Santuário C | 16.69 | 18.33 | 5.15 | 2.7 | 0.18 | 62 | 68658 | 2529 | 62 / 68658 |
| Mirante C | 16.62 | 17.91 | 5.82 | 4.68 | 0.14 | 505 | 612238 | 2520 | 505 / 612252 |
| Acampamento C | 16.54 | 18.58 | 5.6 | 4.23 | 0.07 | 220 | 188575 | 2521 | 220 / 188602 |

A memória aumentou entre sessões e o custo de GPU variou, inclusive para cima na praça. Nenhum ganho global de quadros ou de memória foi demonstrado. A redução comprovada é de objetos físicos. Repetir em processos frios e em aparelho com pressão monitorada antes de inferir vazamento ou ganho.

No cliente descartável, retirando temporariamente famílias inteiras da árvore local e restaurando-as, o controle da praça deu 498 chamadas, 903.355 triângulos e GPU 8,82 ms. Sem 896 vegetais, 474 / 431.405 / 6,65 ms. Sem 66 peças de piso, 491 / 878.560 / 8,54 ms. Sem 401 pedras e paredões, 492 / 775.304 / 7,87 ms. Controle final 498 / 903.358 / 8,82 ms. Modificar somente transparência contaminou o agrupamento e foi descartado como isolamento. Em rodada separada, sem projeção de sombra das malhas, Scene Analysis caiu de 593 / 1.254.251 para 532 / 932.294, GPU de 8,65 para 7,96 ms. Não remover sombras, folhagem ou pavimentação com base nessas diferenças. A vegetação distante é a primeira candidata a ensaio de LOD com comparação de silhueta. Mantidos RenderFidelity Automatic, o atlas comum e instâncias das 40 malhas do kit.

Água em Play, cópia temporária das funções de apresentação com objetos próprios e 120 atualizações por efeito. Mediana/P95 de CPU do trecho em ms de 0,340/0,502 para o rio (56 peças) e 0,132/0,197 para a fonte (16). A janela exclui o custo gráfico e a criação inicial. O jogo mantém atualização local a 24 Hz e cortes por distância.

## Execução funcional

### Multiplayer e segurança

StudioTestService, Base de dados Memory, um servidor e processos locais de cliente. Os testes dirigem o avatar, invocam o remoto normal e observam o servidor. Identidades do teste de persistência em memória não entram nesta contagem.

| Caso | Evidência | Resultado |
|---|---|---|
| Inicialização | Na primeira rodada a lista foi coletada com zero clientes antes da conexão. Na primeira tentativa com quatro, o instrumento leu Raider prematuramente em clientes distantes | Ensaios descartados. Aguardar entradas e informar o ID da vida pelo servidor de teste resolveu a dependência do instrumento |
| Dois clientes, primeira rodada válida | Dois IDs independentes, duas visitas próprias, um falso na leitura de proximidade a 1,2 s. Ambos atacaram e receberam os créditos | Parcial para tempo de chegada. Nova amostragem até 5 s |
| Dois clientes, arquivo final reaberto | 2/2 prontos. Distâncias servidor do jogador ao ponto de chegada de 1 e 2 studs, acompanhante ao dono de 11 e 6. Ambos viram o Saqueador, seguiram, selecionaram, ganharam 25 XP, 20 de ouro e uma baixa cada | Aprovado no cenário local |
| Quatro clientes reais após a união | 4/4 prontos, 4 entidades, 4 perfis com inventário próprio, equipamento, um sorteio, recusa de replay, descoberta própria sem a do vizinho e alvo remoto recusado na vila. 4/4 recusaram equipamento do vizinho e concessão forjada | Aprovado nesses casos |
| Chegada simultânea dos quatro | C1–C3 viram o Saqueador e acompanhante a menos de 20 studs. C4 falhou nos dois indicadores na amostra. Sem posição de servidor naquela rodada | Parcial. A suíte final registra as posições no servidor e espera uma barreira antes do ataque. Repetida com dois. A causa de C4 permanece indeterminada |
| Contribuição em quatro clientes | C1 e C2 selecionaram o mesmo alvo e receberam individualmente 25 XP, 20 ouro e uma baixa. C3 e C4 receberam 0/0/0 | Aprovado para crédito e exclusão dos dois não participantes |
| Segurança e ciclo de vida | Na repetição final cada cliente teve 5 leituras limitadas após a consulta de saldo e rajada de 12. Em dois e quatro, o primeiro jogador renasceu com uma entidade e descoberta preservada, saiu sem órfãos e sobraram 1 e 3 entidades, respectivamente | Aprovado. A seleção a partir da vila cobriu recusa combinada por território/distância |
| Oito ou mais | Com quatro, a amostra Windows registrou 0,5 GiB livres de 15,7 físicos e 1,1 GiB de disponibilidade de comprometimento. O limite documentado da API local consultada é oito | Não executado. Evitar exaustão. Repetir com memória suficiente e usar infraestrutura autorizada para escala maior |

### Persistência, progressão e economia

[Profiles09B3](../tests/Profiles09B3.luau) aprovado no servidor Studio com bancos privativos descartáveis. Cada linha reúne asserções executadas.

| Caso | Evidência observada |
|---|---|
| Criação e migração | Perfil v4, dez tickets e saldo zero. Cópias v1, v2, v3 e v4 preservaram equipe e nível. Usuário divergente e registro futuro v99 recusados, original preservado |
| Inventário e XP | Escolha repetida e equipamento inexistente recusados. +100 XP evoluiu a cópia equipada e o novo sorteio nasceu com zero XP |
| Exclusão e revisões | Segunda sessão bloqueada. Salvamento concorrente recusado. XP ganho durante escrita permaneceu em revisão posterior. Token substituído e lease expirado impediram uso e escrita |
| Falhas simuladas | Resposta perdida após gravação levou a duas chamadas e só um débito. Falha total manteve revisão pendente. Tick posterior confirmou. Abertura com erro esgotou tentativas e produziu LoadFailed |
| Missão e moeda | Cinco vidas sintéticas do Saqueador com dispatch duplicado deram 100 de ouro, três baixas registradas e um herói de missão. Crédito direto sem ordem privada recusado. Uma troca e replay recusado |
| Sorteio e encerramento | Banner inválido, token antigo e 11ª tentativa sem saldo recusados. Dez sorteios e inicial geraram onze instâncias. Reinício de sessão preservou saldo e IDs. Confirmação perdida ao liberar bloqueio foi reconciliada. BindToClose do servidor local foi observado, sem evidência de durabilidade externa |

[Passives09B3](../tests/Passives09B3.luau) executou efeitos reais em atores de teste. Aprovadas as doze verificações e a limpeza ao encerrar. Atirador 125, Assassino 130 e Executor 135 sobre base 100, com Executor em 100 no limiar. Couraçado recebeu 80, Regenerador recuperou 3 e Retaliador devolveu 20. Curandeiro recuperou 10 no quarto golpe, Amplificador levou aliado a 115 sem autobônus e Debilitador reduziu defesa a 80 até expirar. Frenético limitou a seis e expirou, Evasivo evitou o quinto golpe e Perseguidor alternou 10 e 13,5. A prova usa especializações isoladas sem atribuí-las aos iniciais.

### Mobile emulado

| Janela do Studio | Operações e evidência | Praça Level04 → Level10 |
|---|---|---|
| Galaxy S25 Ultra, 685 × 338, paisagem | Entrada Touch observada. Escolha, confirmação, equipamento, invocação com rolagem assistida, 10 → 9 tickets. Toque no Saqueador selecionou e rendeu 20 de ouro. Botões de confirmação voltaram a caber sem rolar após ajuste | GPU 5,50 → 6,85 ms, P95 18,06 → 17,95 ms, 441 → 506 chamadas |
| iPhone 6 Plus, 413 × 735, retrato | Seleção, confirmação, equipamento e invocação pelo controle visível. Saldo 10 → 9. O aviso inicialmente cobriu a instrução de ataque | GPU 4,25 → 5,63 ms, P95 18,45 → 18,33 ms, 278 → 317 chamadas |

Após o ajuste final, repetidas escolha, confirmação, equipamento e passagem da vila à ponte nas duas proporções. Capturas e limites dos controles mostraram separação entre aviso, carteira e faixa de combate. Listas longas e a missão continuam roláveis. Não foi comprovado gesto de arraste em aparelho. As medições são do computador em Play. O tamanho acima é o viewport lógico observado.

## Recursos e reconstrução

Git acompanha os dois editáveis, exportações, atlas, poses, manifestos e instruções. A leitura no Blender 5.3 encontrou zero bibliotecas vinculadas e imagens empacotadas em ambos. Vale.blend contém 40 malhas. Kael_R2.blend contém dez e guarda a referência histórica Kael_Atlas_R1 empacotada. Ao mover o projeto, não depender do caminho absoluto antigo. O FBX tem cabeçalho binário válido. Esta verificação não fez nova importação do FBX. Vale.glb soma 47.096 triângulos nas 40 malhas únicas, não no mapa instanciado. Os dois GLB de Kael possuem 5.460 cada. Motion contém sete animações e o JSON contém as sete poses utilizadas com KaelPose e HeroGait. Em cada GLB o atlas embutido coincidiu pixel a pixel em RGB com o PNG versionado. Vale utiliza 128 × 192, Kael 512 × 512.

Em duas reaberturas locais, ContentProvider pré-carregou 52/52 referências das MeshParts (40+10 malhas e dois atlas). O ensaio inicial com URLs soltas confirmou apenas os dois atlas. Usar as instâncias preserva o tipo de recurso. A resposta por URL isolada não comprova indisponibilidade da malha.

### Provas externas que requerem o responsável

1. **Portabilidade**. Transferir uma cópia integral com os mesmos hashes para outro computador sem cache anterior, por canal autorizado. Abrir localmente com outra conta autorizada, executar Resources09B3 em Edit, registrar IDs e Output, conferir vila, mata, água e Kael com espada, olhos e cabelo em Play. Se falhar, conservar o XML original, testar a importação local em cópia de trabalho com envio à nuvem desativado e comparar nomes, pivôs e escala pelos [manifestos do Vale](../assets/blender/world/README.md) e [instruções de Kael](../assets/animations/heroes/kael/README.md). Reaplicar os PNG versionados, preservar colisores e soldas. Só após aprovação de envio permanente, obter IDs do proprietário correto, atualizar a cópia e testar com cache frio antes de integrar.
2. **Persistência**. Solicitar autorização específica para um universo privado de teste separado, publicação restrita e acesso a API do Studio somente nele. Outro lugar do mesmo universo não isola dados. Usar local isolado sem jogadores reais, com entrada normal de HeroServer desativada na cópia e um executor de servidor descartável. Conferir GameId em lista explícita e abortar fora dela. Instanciar DataStoreAdapter.new com nome exclusivo por rodada, por exemplo LHT_QA09B3_ seguido de identificador curto, e injetar em ProfileStore.new com IDs sintéticos negativos de Studio. Não usar LiveStore, dados, identificadores ou chaves de jogadores reais. O arquivo principal permanece em Memory.

   Abrir perfil, escolher, equipar, alterar XP, salvar e confirmar revisão. Disputar a mesma chave em dois processos, comprovar recusa, fechar o primeiro e recarregar no segundo. Ensaiar expiração do bloqueio, erro antes da gravação e após confirmação por adaptador intermediário, autosave e fechamento com gravação em curso. Conferir carimbo CommitId e ID da equipe, versão, tickets, missão, ouro e XP em processo novo. Testar chaves v1–4 e futura isoladas. Registrar orçamentos StandardRead e StandardWrite e tempo de UpdateAsync sem saturar a API. O código atual verifica ambos, faz até três tentativas, espera 1 e 2 s, renova em 60 s, lease de 180 s, nova tentativa em 15 s e prazo de fechamento de 26 s. Remover apenas chaves descartáveis da rodada conforme autorização, desligar a permissão e guardar o relatório sem dados pessoais.
3. **Celular físico**. Após autorização para distribuir uma versão privada sem dados reais, testar em Android de entrada e iOS, modos baixo e alto, nas orientações disponíveis. Em cada dispositivo registrar modelo, sistema, resolução, qualidade, memória e condição térmica. Rodar 15 minutos com partida fria, reconexão, praça, ponte, floresta, retorno e renascimento. Tocar e arrastar listas, confirmar, equipar, invocar, selecionar e cancelar inimigo junto aos limites da interface. Conferir recortes, mensagens, controles simultâneos e estabilidade. Repetir com dois jogadores e comparar P95 inicial e final, consumo e falhas de carregamento.

## Integridade e histórico

- Cópia externa anterior à edição na pasta irmã `LHT-Backup-09B3-1798461906094`. 39 arquivos versionados conferidos contra o diretório de trabalho original. Na comparação com blobs de HEAD considerar a conversão CRLF/LF de cinco arquivos de texto. A comparação do backup com os originais locais foi binária.
- SHA-256 inicial e backup de LostHeroesTraining.rbxlx `25447C8B6034B9B56F900D97CA8D6518A06FC3261B2B996E8F95E51834129B6F`.
- SHA-256 final após salvar, fechar e reabrir `05B5EFF9DE03D7D960E2DCFCF6E166E09CC5714FEE18BDDA19DB01E6FEB0BF6F`. O XML conserva 44 fontes. Apenas HeroCards e ExplorationController mudaram. A comparação de propriedades fora das juntas também apontou Camera do editor. Nenhuma nova instância ou alteração de recurso visual. Objetos de teste removidos. A conversão automática de finais de linha do Git pode alterar o hash bruto em outro checkout. Usar o arquivo em disco para conferir esta medição.
- R1 final relatada `0C485FCD0728750C5A3CCAC23C5343A0D594ABCF3B3FFDC490023CA7CEDC2E18`. Backup anterior à R2 reconferido `FA6BFB2812E6874FEAC47FDFB62D6B577B6779C6E3A1724644AD1211DD31815A`. A investigação anterior incluiu cópias locais, objetos Git, recuperações do Studio e evidências disponíveis. A conferência complementar de branches, tags, stash e reflog não revelou uma revisão intermediária. O histórico local do Windows não apresentou uma fonte configurada nos caminhos consultados. O histórico remoto do OneDrive e outros dispositivos não foram acessados. Baixar a versão candidata do intervalo entre os dois salvamentos para outra pasta, sem restaurar por cima, calcular Get-FileHash com SHA256 e comparar XML apenas após correspondência. A origem da diferença segue desconhecida. Não há prova de perda definitiva.

Fontes locais de revisão incluem os documentos permanentes, histórico, instrumentos de mundo, relatórios disponíveis das etapas 04–08 e Prisma, scripts extraídos do XML, Blender, Studio e documentação técnica consultada via Context7 sobre testes locais. Esses resultados não autorizam a 09C.1.
