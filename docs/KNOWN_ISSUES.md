# Pendências conhecidas

## Estado vigente · 09B.3 R3

Consulte os [ensaios e limites da R3](CONSOLIDACAO_09B3_R3.md). O Player registrou um aviso de Wrap-deformer sem identificar a malha. Verificar em cache frio com outro avatar autorizado antes de atribuir a origem. Manter em aberto evidência visual das sete animações, percurso externo, evicção, disputa real entre servidores, 2/4/8 jogadores, outro computador e Android/iOS físicos. A 09C.1 permanece bloqueada.

## Histórico · 09B.3 R2

Consulte a [matriz de evidências](CONSOLIDACAO_09B3_R2.md). A QA existe e está privada. Continuam obrigatórios concorrência real entre servidores publicados, multiplayer externo, celulares físicos, cache frio e evicção comprovada com parâmetros originais. A investigação do hash 09B.2 R1 foi encerrada nas fontes disponíveis, sem causa atribuída. As seções anteriores são históricas.

## Atualização · 09B.3 R1

A [rodada instrumentada](CONSOLIDACAO_09B3_R1.md) passou com quatro clientes de Studio em entrada escalonada. A ocorrência anterior de C4 não foi reproduzida e sua causa segue indeterminada. A disponibilidade do inimigo e a distância do acompanhante passaram a ser observadas juntas. Houve duas remoções e dois retornos reais da praça com raio de teste reduzido. O raio original foi restaurado. O LOD geométrico reduziu triângulos, com mais chamadas e sem melhora uniforme de tempo de quadro. Mantida a fidelidade automática.

Oito clientes locais exigem mais memória. O [protocolo externo único](VALIDACAO_EXTERNA.md) reúne as pendências de distribuição, persistência real, dispositivos, multiplayer privado e streaming. Os registros abaixo descrevem o histórico.

## Situação atual · 09B.3

O [inventário consolidado](CONSOLIDACAO_09B3.md) atualiza os registros históricos abaixo. Houve validação real com dois clientes locais. Quatro clientes concluíram a rodada com uma falha de observação na chegada à floresta. A medição gráfica foi repetida em quatro vistas. A versão atual tem 1.078 sólidos. A aprovação artística da 09A.1 R1 permanece válida. Os ensaios físicos, de cache frio e de armazenamento real dependem dos protocolos documentados.

## Colisões e aproximação · 09B.2 R1

- A 09B.2 R2 corrigiu o cancelamento reproduzido com o Colosso além de 22 studs. A tentativa histórica em (6,9, 10,6, −331,7) não tinha registro interno de causa. Os [novos ensaios](../tests/WORLD_09B2R2.md) cobrem o ponto e a espera residual de busca. Reavaliar desvios intermediários em batalhas simultâneas ou com outras geometrias.
- A auditoria geométrica não cobre toda a superfície das malhas nem todos os acessórios de avatar. Rever quinas do perímetro, cristais e pedras secundárias após mudanças de escala. O conjunto tem 230 sólidos adicionais. Medir física e buscas concorrentes sob carga e em celular.
- As imagens originais do relato não acompanharam o texto disponível. Os pontos testados constam no [relatório local](WORLD_09A.md).

## Conteúdo da floresta · 09B.2

- Repetir as três vistas com qualidade fixa e carregamento estabilizado, incluindo uma vista desobstruída do mirante. A [amostra de Play](WORLD_09A.md) não isola custo de GPU ou de streaming.
- Avaliar em celular físico e com vários acompanhantes simultâneos quando houver autorização para essa capacidade. Verificar em outra máquina a disponibilidade das referências locais do kit Vale.
- A navegação sem saltos foi testada em seis trajetos. Conferir folgas periféricas em futuras mudanças de escala ou formação. A proposta de encontros repetidos em [arquitetura](ARCHITECTURE.md) segue sem implementação.

## Exploração · 09B.1

- Validar saída e isolamento com dois clientes reais no mesmo servidor. A simulação usou duas instâncias e um sinal local. O segundo Play confirmou o reinício da sessão.
- Testar aparelhos físicos e carga simultânea. O ensaio geométrico em [WORLD_09A](WORLD_09A.md) exclui rede, renderização e processamento de avatares.
- Saltos inteiros entre duas amostras podem atravessar um ponto sem registrar visita. O aviso regional também exige estabilidade. Reavaliar se houver mudanças de velocidade ou recompensas futuras. A persistência das descobertas segue em aberto.

## Demais pendências

Prioridade sugerida para revisão. Alta indica risco para dados, distribuição ou validação de produção. Média afeta qualidade ou escopo. Baixa indica melhoria de fluxo. Uma validação ausente não demonstra defeito.

| Nº | Importância | Situação | Evidência ou decisão necessária |
|---|---|---|---|
| 1 | Alta | DataStore real não validado | Testar gravação, retorno e disputa de sessão em ambiente isolado autorizado |
| 2 | Alta | Carga de produção desconhecida | Medir carga crescente com jogadores, acompanhantes e inimigos |
| 3 | Alta | Mobile físico pendente | Medir toque, memória, quadros e estabilidade em aparelhos reais |
| 4 | Média | FBX e GLB original cinza nas duas experiências | A reaplicação nativa por nome funcionou. Conservar o mapeamento de cada modelo |
| 5 | Média | GLB com atlas reproduziu cores e mapas locais. Cores de vértice ficaram escuras | Verificar fidelidade PBR, transparência e emissão com amostras específicas antes de generalizar |
| 6 | Média | Apoio e saída variam com o colisor | A queda de 7 studs foi esclarecida. Avaliar rebote de 24 studs e saída após salto antes de usar como plataforma. Ver [ensaios](ART_GUIDE.md) |
| 7 | Alta | Persistência local verificada. Disponibilidade fora da máquina desconhecida | Verificar outra conta, máquina e ambiente de produção apenas quando autorizados |
| 8 | Média | [Kael R2](ART_GUIDE.md#kael-r2-no-projeto-principal) no projeto local | Reabertura, textura e sete movimentos Motor6D conferidos na mesma máquina. Validar disponibilidade de malhas e atlas em outro computador e em produção. Importação direta, animações publicadas, deformação por ossos, latência de rede, celulares físicos e carga multiplayer seguem sem validação. O ensaio de 20 cópias locais exclui IA, navegação e combate simultâneos |
| 9 | Média | Balanceamento provisório | Comparar progressão, recompensas e taxas com metas aprovadas |
| 10 | Média | Iniciais sem subclasses oficiais | Aprovar atribuições antes de alterar o catálogo |
| 11 | Média | Participação por cura e fortalecimento em aberto | Definir critérios e testar elegibilidade sem dano |
| 12 | Média | Equipe limitada a uma vaga | Aprovar capacidade futura e validar formação e custo |
| 13 | Média | Direção artística aprovada, desenhos individuais, composição final da interface e roteiro em aberto | Revisar cada desenho conforme o [guia artístico](ART_GUIDE.md), definir posições da interface após avaliar leitura em computador e mobile e submeter o roteiro ao responsável |
| 14 | Baixa | Seleção automática das skills em novas conversas não testada | Observar escolha em tarefas sem invocação explícita, separadamente da descoberta |
| 15 | Média | SHA-256 do PrismaDaMare.rbxlx experimental divergiu do manifesto da 08.5D.2 antes da retomada | XML legível, oito malhas presentes. Preservar as versões e comparar com a cópia histórica se disponível. O projeto principal e as fontes artísticas conferem |
| 16 | Média | [Arte 09A.1](WORLD_09A.md) em revisão | Estrutura da 09A aprovada. Rever encontros entre galhos, fachadas, bordas das trilhas e colisores simplificados. A câmera pode atravessar decoração sem consulta. O rio mantém piso sólido |
| 17 | Média | Visibilidade, streaming e ocupação compartilhada | Medições em Studio com um jogador e simulação de tela. Validar descarregamento sob pressão de memória, rede, múltiplos jogadores reais e aparelhos físicos antes de extrapolar |
| 18 | Baixa | Nomenclatura histórica | Patrulha da arena conserva o nome da missão de desenvolvimento. O Saqueador está na floresta. Rever textos quando o conteúdo for aprovado |
| 19 | Alta | Custo e portabilidade do kit Vale | A praça atingiu 773.421 triângulos na amostra do Studio e o total de memória observado subiu. Validar dispositivos modestos, perfil de GPU, instâncias distantes e outra máquina. Preservar GLB e atlas para recuperação. Importação local sem garantia de distribuição |
| 20 | Alta | Praça e vistas densas | Amostra fixa registrada em WORLD_09A. Na etapa 14, instrumentar GPU e medir celular físico, streaming e 841 sólidos em carga. Comparar isoladamente sombras distantes e agrupamento por material, preservando as silhuetas |
| 21 | Média | Aproximações e juntas | 256 raios atingiram as extremidades testadas. Rever apenas se houver reprodução de travessia, especialmente com outros tamanhos de avatar. Água caminhável por decisão pendente. Recuperação sob latência ainda sem validação |

## Observação de reabertura da R1

O aviso histórico da textura 136217185161786 afetou a referência compartilhada de Kael. Em duas sessões locais, ContentProvider passou de None a Success ao solicitar a textura explicitamente. O aviso não reapareceu no Output consultado após a reabertura. A causa original permanece indeterminada. Não foi necessário alterar o carregamento ou publicar o atlas. Testar cache frio em outra máquina antes da distribuição.

## Rampa resolvida no encerramento

A retirada do apoio inferior de Rise causava o desvio de 77 pontos. A restauração de Foundation reduziu o caminho central a 17 pontos. Preservar essa peça invisível nas otimizações. Conferir o caminho após regenerar a navegação.
